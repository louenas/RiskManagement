namespace RiskManagement;

using { ZS_EPM_WF_PO_WRAPPER_SRV } from '../srv/external/ZS_EPM_WF_PO_WRAPPER_SRV.cds';

entity Risks
{
    key ID : UUID;
    title : String(100);
    prio : String(5);
    descr : String(100);
    impact : Integer;
    criticality : Integer;
    miti : Association to one Mitigations;
    supplier : Association to one ZS_EPM_WF_PO_WRAPPER_SRV.S_Epm_Wf_Bp;
    BusinessPartnerRole : String(3);
    CityName : String(40);
    Country : String(3);
    Currency : String(5);
    HouseNumber : String(10);
    PostalCode : String(10);
    StreetName : String(60);
}

entity Mitigations
{
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    description : String(100);
    owner : String(100);
    timeline : String(100);
    risks : Association to many Risks on risks.miti = $self;
}
