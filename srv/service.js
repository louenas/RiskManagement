const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    const remoteService = await cds.connect.to('ZS_EPM_WF_PO_WRAPPER_SRV');

    const forwardRead = req => remoteService.run(req.query);
    const supplierFields = [
        'BusinessPartnerRole',
        'CityName',
        'Country',
        'Currency',
        'HouseNumber',
        'PostalCode',
        'StreetName'
    ];

    const syncSupplierDetails = async req => {
        if (!Object.prototype.hasOwnProperty.call(req.data, 'supplier_BusinessPartner')) return;

        const businessPartner = req.data.supplier_BusinessPartner;
        if (!businessPartner) {
            for (const field of supplierFields) req.data[field] = null;
            return;
        }

        const supplier = await remoteService.run(
            SELECT.one.from('S_Epm_Wf_Bp')
                .columns('BusinessPartner', ...supplierFields)
                .where({ BusinessPartner: businessPartner })
        );

        if (!supplier) req.reject(404, `Business partner "${businessPartner}" was not found.`);

        for (const field of supplierFields) req.data[field] = supplier[field] ?? null;
    };

    this.on('READ', 'S_Epm_Wf_Bp', forwardRead);
    this.on('READ', 'S_Epm_WF_Bp', forwardRead);
    this.before(['CREATE', 'UPDATE'], 'Risks', syncSupplierDetails);
});
