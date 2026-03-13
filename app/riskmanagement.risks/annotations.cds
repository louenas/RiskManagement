using RiskManagementService as service from '../../srv/service';
annotate service.Risks with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'title',
                Value : title,
            },
            {
                $Type : 'UI.DataField',
                Label : 'prio',
                Value : prio,
            },
            {
                $Type : 'UI.DataField',
                Label : 'descr',
                Value : descr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'impact',
                Value : impact,
            },
            {
                $Type : 'UI.DataField',
                Label : 'criticality',
                Value : criticality,
            },
            {
                $Type : 'UI.DataField',
                Label : 'supplier_BusinessPartner',
                Value : supplier_BusinessPartner,
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.BusinessPartner,
                Label : 'BusinessPartner',
            },
            {
                $Type : 'UI.DataField',
                Value : BusinessPartnerRole,
                Label : 'BusinessPartnerRole',
            },
            {
                $Type : 'UI.DataField',
                Value : CityName,
                Label : 'CityName',
            },
            {
                $Type : 'UI.DataField',
                Value : Country,
                Label : 'Country',
            },
            {
                $Type : 'UI.DataField',
                Value : Currency,
                Label : 'Currency',
            },
            {
                $Type : 'UI.DataField',
                Value : HouseNumber,
                Label : 'HouseNumber',
            },
            {
                $Type : 'UI.DataField',
                Value : PostalCode,
                Label : 'PostalCode',
            },
            {
                $Type : 'UI.DataField',
                Value : StreetName,
                Label : 'StreetName',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'MitigationFacet',
            Label : 'Mitigation',
            Target : 'miti/@UI.FieldGroup#Details',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'title',
            Value : title,
        },
        {
            $Type : 'UI.DataField',
            Label : 'prio',
            Value : prio,
        },
        {
            $Type : 'UI.DataField',
            Label : 'descr',
            Value : descr,
        },
        {
            $Type : 'UI.DataField',
            Label : 'impact',
            Value : impact,
        },
        {
            $Type : 'UI.DataField',
            Label : 'criticality',
            Value : criticality,
        },
        {
            $Type : 'UI.DataField',
            Value : supplier_BusinessPartner,
            Label : 'supplier_BusinessPartner',
        },
    ],
);

annotate service.Risks with {
    miti @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Mitigations',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : miti_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'createdAt',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'createdBy',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'owner',
            },
        ],
    }
};

annotate service.Mitigations with @(
    UI.FieldGroup #Details : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : createdAt,
                Label : 'createdAt',
            },
            {
                $Type : 'UI.DataField',
                Value : createdBy,
                Label : 'createdBy',
            },
            {
                $Type : 'UI.DataField',
                Value : description,
                Label : 'description',
            },
            {
                $Type : 'UI.DataField',
                Value : owner,
                Label : 'owner',
            },
            {
                $Type : 'UI.DataField',
                Value : timeline,
                Label : 'timeline',
            },
        ],
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : createdAt,
            Label : 'createdAt',
        },
        {
            $Type : 'UI.DataField',
            Value : createdBy,
            Label : 'createdBy',
        },
        {
            $Type : 'UI.DataField',
            Value : description,
            Label : 'description',
        },
        {
            $Type : 'UI.DataField',
            Value : owner,
            Label : 'owner',
        },
        {
            $Type : 'UI.DataField',
            Value : timeline,
            Label : 'timeline',
        },
    ],
);

annotate service.Risks with {
    supplier @(
        Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'S_Epm_Wf_Bp',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : supplier_BusinessPartner,
                ValueListProperty : 'BusinessPartner',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'CompanyName',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : BusinessPartnerRole,
                ValueListProperty : 'BusinessPartnerRole',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : CityName,
                ValueListProperty : 'CityName',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : Country,
                ValueListProperty : 'Country',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : Currency,
                ValueListProperty : 'Currency',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : HouseNumber,
                ValueListProperty : 'HouseNumber',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : PostalCode,
                ValueListProperty : 'PostalCode',
            },
            {
                $Type : 'Common.ValueListParameterOut',
                LocalDataProperty : StreetName,
                ValueListProperty : 'StreetName',
            },
        ],
    },
        Common.ValueListWithFixedValues : true,
    )
};
