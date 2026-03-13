using { ZS_EPM_WF_PO_WRAPPER_SRV } from './external/ZS_EPM_WF_PO_WRAPPER_SRV.cds';

using { RiskManagement as my } from '../db/schema.cds';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity Risks as
        projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;

    @cds.redirection.target
    entity S_Epm_Wf_Bp as
        projection on ZS_EPM_WF_PO_WRAPPER_SRV.S_Epm_Wf_Bp
        {
            *
        }
        excluding
        {
            LegalForm,
            Country_Text,
            EmailAddress,
            FaxNumber,
            PhoneNumber,
            URL
        };

    // Compatibility alias for consumers using the older uppercase WF name.
    entity S_Epm_WF_Bp as
        projection on ZS_EPM_WF_PO_WRAPPER_SRV.S_Epm_Wf_Bp
        {
            *
        }
        excluding
        {
            LegalForm,
            Country_Text,
            EmailAddress,
            FaxNumber,
            PhoneNumber,
            URL
        };
}

annotate RiskManagementService with @requires :
[
    'authenticated-user'
];
