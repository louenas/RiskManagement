/* checksum : d1e5a52721e1ad40a6abde8e27370a4f */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service ZS_EPM_WF_PO_WRAPPER_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'CDS view for Business Partner in annotation based task UI'
  entity S_Epm_Wf_Bp {
    @sap.display.format : 'UpperCase'
    @sap.text : 'CompanyName'
    @sap.label : 'Business Partner ID'
    @sap.quickinfo : 'EPM: Business Partner ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bus. Part. Role'
    @sap.quickinfo : 'EPM: Business Partner Role'
    BusinessPartnerRole : String(3);
    @sap.label : 'Currency Code'
    @sap.quickinfo : 'EPM: Currency Code'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.label : 'Company'
    @sap.quickinfo : 'EPM: Company Name'
    CompanyName : String(80);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Legal Form'
    @sap.quickinfo : 'EPM: Legal Form of Business Partner'
    LegalForm : String(10);
    @sap.label : 'City'
    @sap.quickinfo : 'EPM: City'
    CityName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postal Code'
    @sap.quickinfo : 'EPM: Postal Code'
    PostalCode : String(10);
    @sap.label : 'Street'
    @sap.quickinfo : 'EPM: Street'
    StreetName : String(60);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Building'
    @sap.quickinfo : 'EPM: Building'
    HouseNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.text : 'Country_Text'
    @sap.label : 'Country'
    @sap.quickinfo : 'EPM: Country Code'
    Country : String(3);
    @sap.label : 'Country/Region Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Country_Text : String(50);
    @sap.label : 'Email'
    @sap.quickinfo : 'EPM: E-Mail Address'
    @sap.semantics : 'email'
    EmailAddress : String(255);
    @sap.label : 'Fax'
    @sap.quickinfo : 'EPM: Fax Number'
    @sap.semantics : 'tel'
    FaxNumber : String(30);
    @sap.label : 'Phone'
    @sap.quickinfo : 'EPM: Phone Number'
    @sap.semantics : 'tel'
    PhoneNumber : String(30);
    @sap.label : 'URI'
    @sap.quickinfo : 'EPM: Web Address'
    URL : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'CDS view for Purchase Order in annotation based task UI'
  entity S_Epm_Wf_Po {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchase Order ID'
    @sap.quickinfo : 'EPM: Purchase Order Number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key PurchaseOrder : String(10) not null;
    Title : String(31);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Supplier'
    @sap.quickinfo : 'EPM: Supplier ID'
    Supplier : String(10);
    @sap.label : 'Currency Code'
    @sap.quickinfo : 'EPM: Currency Code'
    @sap.semantics : 'currency-code'
    TransactionCurrency : String(5);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Gross Amount'
    @sap.quickinfo : 'EPM: Total Gross Amount'
    GrossAmountInTransacCurrency : Decimal(16, 3);
    @sap.label : 'Company'
    @sap.quickinfo : 'EPM: Company Name'
    CompanyName : String(80);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Net Amount'
    @sap.quickinfo : 'EPM: Total Net Amount'
    DataPoint01 : Decimal(16, 3);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Tax Amount'
    @sap.quickinfo : 'EPM: Total Tax Amount'
    TaxAmountInTransactionCurrency : Decimal(16, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lifecycle Status'
    @sap.quickinfo : 'EPM: Purchase Order Lifecycle Status'
    PurchaseOrderLifeCycleStatus : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Approval Status'
    @sap.quickinfo : 'EPM: Purchase Order Approval Status'
    PurchaseOrderApprovalStatus : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Confirmation Status'
    @sap.quickinfo : 'EPM: Purchase Order Confirmation Status'
    PurchaseOrderConfStatus : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ordering Status'
    @sap.quickinfo : 'EPM: Purchase Order Ordering Status'
    PurchaseOrderOrderingStatus : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Invoicing Status'
    @sap.quickinfo : 'EPM: Purchase Order Invoicing Status'
    PurchaseOrderInvoicingStatus : String(1);
    @sap.display.format : 'UpperCase'
    @sap.text : 'PurchaseOrderOverallStatus_Text'
    @sap.label : 'Overall Status'
    @sap.quickinfo : 'EPM: Purchase Order Overall Status'
    PurchaseOrderOverallStatus : String(1);
    @sap.label : 'Short Description'
    @sap.quickinfo : 'Short Text for Fixed Values'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchaseOrderOverallStatus_Text : String(60);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Created At'
    @sap.quickinfo : 'EPM: Created At'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDateTime : Timestamp;
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Changed At'
    @sap.quickinfo : 'EPM: Changed At'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LastChangedDateTime : Timestamp;
    to_BusinessPartner : Association to S_Epm_Wf_Bp {  };
    to_PoItem : Association to many S_Epm_Wf_Po_Item {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'CDS view for Purchase Order Item in annotation based task UI'
  entity S_Epm_Wf_Po_Item {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchase Order ID'
    @sap.quickinfo : 'EPM: Purchase Order Number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key PurchaseOrder : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Item Position'
    @sap.quickinfo : 'EPM: Purchase Order Item Position'
    key PurchaseOrderItem : String(10) not null;
    @sap.label : 'Product ID'
    @sap.quickinfo : 'EPM: Product ID'
    Product : String(10);
    @sap.label : 'Currency Code'
    @sap.quickinfo : 'EPM: Currency Code'
    @sap.semantics : 'currency-code'
    TransactionCurrency : String(5);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Gross Amount'
    @sap.quickinfo : 'EPM: Total Gross Amount'
    GrossAmountInTransacCurrency : Decimal(16, 3);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Net Amount'
    @sap.quickinfo : 'EPM: Total Net Amount'
    NetAmountInTransactionCurrency : Decimal(16, 3);
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Tax Amount'
    @sap.quickinfo : 'EPM: Total Tax Amount'
    TaxAmountInTransactionCurrency : Decimal(16, 3);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Delivery Date'
    @sap.quickinfo : 'EPM: Schedule Line Delivery Date'
    DeliveryDateTime : Timestamp;
    @sap.unit : 'QuantityUnit'
    @sap.label : 'Quantity'
    @sap.quickinfo : 'EPM: Quantity'
    Quantity : Decimal(13, 3);
    @sap.text : 'QuantityUnit_Text'
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'EPM: Quantity Unit'
    @sap.semantics : 'unit-of-measure'
    QuantityUnit : String(3);
    @sap.label : 'Meas. Unit Text'
    @sap.quickinfo : 'Unit of Measurement Text (Maximum 10 Characters)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    QuantityUnit_Text : String(10);
    to_LineItemProduct : Association to S_Epm_Wf_Po_Prd {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'CDS view for Product in annotation based task UI'
  entity S_Epm_Wf_Po_Prd {
    @sap.text : 'Product_Text'
    @sap.label : 'Product ID'
    @sap.quickinfo : 'EPM: Product ID'
    key Product : String(10) not null;
    @sap.label : 'Name'
    @sap.quickinfo : 'EPM: Product Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Product_Text : String(255);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Type Code'
    @sap.quickinfo : 'EPM: Product Type Code'
    ProductType : String(2);
    @sap.label : 'Category'
    @sap.quickinfo : 'EPM: Product Category'
    ProductCategory : String(40);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Created At'
    @sap.quickinfo : 'EPM: Created At'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDateTime : Timestamp;
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Changed At'
    @sap.quickinfo : 'EPM: Changed At'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LastChangedDateTime : Timestamp;
    @sap.unit : 'Currency'
    @sap.label : 'Price'
    @sap.quickinfo : 'EPM: Product Unit Price'
    Price : Decimal(16, 3);
    @sap.label : 'Currency Code'
    @sap.quickinfo : 'EPM: Currency Code'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Height'
    @sap.quickinfo : 'EPM: Height'
    Height : Decimal(13, 3);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Width'
    @sap.quickinfo : 'EPM: Width'
    Width : Decimal(13, 3);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Depth'
    @sap.quickinfo : 'EPM: Depth'
    Depth : Decimal(13, 3);
    @sap.label : 'Dimension Unit'
    @sap.quickinfo : 'EPM: Dimension Unit'
    @sap.semantics : 'unit-of-measure'
    DimensionUnit : String(3);
    @sap.label : 'Image'
    @sap.quickinfo : 'EPM: URI of Product Image'
    ProductPictureURL : String(255);
    @odata.Type : 'Edm.Byte'
    @sap.label : 'Tax Tariff Code'
    @sap.quickinfo : 'EPM: Product Tax Tariff Code'
    ProductValueAddedTax : Integer;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Supplier'
    @sap.quickinfo : 'EPM: Supplier ID'
    Supplier : String(10);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'EPM: Quantity Unit'
    @sap.semantics : 'unit-of-measure'
    ProductBaseUnit : String(3);
    @sap.unit : 'WeightUnit'
    @sap.label : 'Weight'
    @sap.quickinfo : 'EPM: Weight Measure'
    Weight : Decimal(13, 3);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'EPM: Weight Unit'
    @sap.semantics : 'unit-of-measure'
    WeightUnit : String(3);
  };
};

