@ObjectModel: {
query: {
   implementedBy: 'ABAP:ZCL_SALES_REGISTER_NEW'
}
}

@UI.headerInfo: { typeName: 'Sales Register' ,
                  typeNamePlural: 'Sales Register' }


@EndUserText.label: 'Sales Register'
define custom entity ZCE_SALES_REGISTER_NEW
{

      @UI.facet                    : [{ id : 'Vbeln',
                purpose            : #STANDARD,
                type               : #IDENTIFICATION_REFERENCE,
                label              : 'Sales Register',
                position           : 10 },

                { id               : 'fkdat',
                purpose            : #STANDARD,
                type               : #IDENTIFICATION_REFERENCE,
                label              : 'Billing Date',
                position           : 20 },

                 { id              : 'bukrs',
                purpose            : #STANDARD,
                type               : #IDENTIFICATION_REFERENCE,
                label              : 'Company Code',
                position           : 30 }
                ]



      @UI.selectionField           : [{position: 10 }]
      @UI.lineItem                 : [{label: 'Billing Date', position: 10 ,importance: #HIGH }]
      @UI.identification           : [{ position: 10 }]
  key fkdat                        : datum;

      @UI.selectionField           : [{position: 20 }]
      @UI.lineItem                 : [{label: 'Company Code', position: 20 ,importance: #HIGH }]
      @UI.identification           : [{ position: 20 }]
  key bukrs                        : bukrs;

      @UI.selectionField           : [{position: 30 }]
      @UI.lineItem                 : [{label: 'Sold To Party', position: 30 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Sold To Party', position: 30 }]
      @Consumption.valueHelpDefinition: [{ entity: {  name: 'I_Customer' ,element: 'Customer' } }]
  key sold_to                      : kunnr;

      @UI.lineItem                 : [{label: 'Sold To Party Name', position: 40 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Sold To Party Name', position: 40 }]
  key sold_to_nm                   : abap.char(40);

      @UI.selectionField           : [{position: 50 }]
      @UI.lineItem                 : [{label: 'Plant', position: 50 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Plant', position: 50 }]
  key werks                        : werks_d;

      @UI.selectionField           : [{ position: 60 }]
      @UI.lineItem                 : [{label: 'Billing Doc', position: 60 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Billing Doc', position: 60 }]
      @Consumption.valueHelpDefinition: [{ entity: {  name: 'I_BillingDocument' ,element: 'BillingDocument' } }]
  key vbeln                        : vbeln;

      @UI.selectionField           : [{position: 70 }]
      @UI.lineItem                 : [{label: 'Billing Type', position: 70 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Billing Type', position: 70 }]
  key fkart                        : fkart;

      @UI.lineItem                 : [{label: 'Billing Item', position: 80 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Billing Item', position: 80 }]
  key posnr                        : posnr;

      @UI.lineItem                 : [{label: 'Delivery No', position: 90 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Delivery No', position: 90 }]
      vbeln_d                      : vbeln;

      @UI.lineItem                 : [{label: 'Delivery Item', position: 100 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Delivery Item', position: 100 }]
      posnr_d                      : posnr;

      @UI.lineItem                 : [{label: 'SO No', position: 110 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'SO No', position: 110 }]
      vbeln_s                      : vbeln;

      @UI.lineItem                 : [{label: 'SO Item', position: 120 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'SO Item', position: 120 }]
      posnr_s                      : posnr;

      @UI.lineItem                 : [{label: 'Ship To Party', position: 130 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Ship To Party', position: 130 }]
      shipto                       : kunnr;

      @UI.lineItem                 : [{label: 'Ship To Party Name', position: 140 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Ship To Party Name', position: 140 }]
      shiptonm                     : abap.char(40);

      @UI.lineItem                 : [{label: 'Bill To Party', position: 150 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Bill To Party', position: 150 }]
      billto                       : kunnr;

      @UI.lineItem                 : [{label: 'Bill To Party Name', position: 160 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Bill To Party Name', position: 160 }]
      billtonm                     : abap.char(40);

      @UI.lineItem                 : [{label: 'Payer', position: 170 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Payer', position: 170 }]
      payer                        : kunnr;

      @UI.lineItem                 : [{label: 'Payer Name', position: 180 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Payer Name', position: 180 }]
      payernm                      : abap.char(40);

      @UI.lineItem                 : [{label: 'GSTIN', position: 190 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'GSTIN', position: 190 }]
      gstin                        : stcd3;

      @UI.lineItem                 : [{label: 'Supplying Plant GSTIN', position: 195 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'GSTIN', position: 195 }]
      gstin1                       : stcd3;

      @UI.lineItem                 : [{label: 'Material Code', position: 200 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Material Code', position: 200 }]
      matnr                        : matnr;

      @UI.lineItem                 : [{label: 'Material Description', position: 210 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Material Description', position: 210 }]
      maktx                        : maktx;

      @UI.lineItem                 : [{label: 'Material Grp', position: 220 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Material Grp', position: 220 }]
      MATERIALGROUP                : abap.char(20);

      //      @UI.lineItem                 : [{label: 'HSN Code', position: 170 ,importance: #HIGH }]
      //      @UI.identification           : [{ label: 'HSN COde', position: 170 }]
      //      STEUC                        : abap.char(20);

      // @UI.hidden: true
      @UI.lineItem                 : [{label: 'UoM', position: 230 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'UoM', position: 230 }]
      uom                          : meins;

      @UI.lineItem                 : [{label: 'Billing Qty', position: 240 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Billing Qty', position: 240 }]
      @Semantics.quantity.unitOfMeasure : 'uom'
      fkimg                        : menge_d;

      @UI.lineItem                 : [{label: 'Currency', position: 250 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Currency', position: 250 }]
      // @UI.hidden: true
      currency                     : waers;

      @UI.lineItem                 : [{label: 'Exchange Rate', position: 260 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Exchange rate', position: 260 }]
      // @UI.hidden: true
      //  @Semantics.amount.currencyCode : 'currency'
      KURRF                        : abap.char(20);

      @UI.lineItem                 : [{label: 'Rate', position: 270 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Rate', position: 270 }]
      @Semantics.amount.currencyCode : 'currency'
      rate                         : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Net Value', position: 280 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Net Value', position: 280 }]
      @Semantics.amount.currencyCode : 'currency'
      netvalue                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Tax', position: 290 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Tax', position: 290 }]
      @Semantics.amount.currencyCode : 'currency'
      tax                          : abap.curr(10,2);

//      @UI.lineItem                 : [{label: 'Insurance  in Doc', position: 300 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Insurance', position: 300 }]
//      @Semantics.amount.currencyCode : 'currency'
//      insurance                    : abap.curr(10,2);

//      @UI.lineItem                 : [{label: 'Freight in doc', position: 310 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freight', position: 310 }]
//      @Semantics.amount.currencyCode : 'currency'
//      freight                      : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Total Value', position: 320 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Total Value', position: 320 }]
      @Semantics.amount.currencyCode : 'currency'
      totalvalue                   : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'CGST %', position: 330 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'CGST %', position: 330 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      cgstperc                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'CGST Value', position: 340 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'CGST Value', position: 340 }]
      @Semantics.amount.currencyCode : 'currency'
      cgstvalue                    : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'SGST %', position: 350 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'SGST %', position: 350 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      sgstperc                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'SGST Value', position: 360 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'SGST Value', position: 360 }]
      @Semantics.amount.currencyCode : 'currency'
      sgstvalue                    : abap.curr(10,2);


      @UI.lineItem                 : [{label: 'UGST %', position: 370 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'UGST %', position: 370 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      ugstperc                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'UGST Value', position: 380 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'UGST Value', position: 380 }]
      @Semantics.amount.currencyCode : 'currency'
      ugstvalue                    : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'IGST %', position: 390 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'IGST %', position: 390 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      igstperc                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'IGST Value', position: 400 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'IGST Value', position: 400 }]
      @Semantics.amount.currencyCode : 'currency'
      igstvalue                    : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'TCS Value', position: 410 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'TCS Value', position: 410 }]
      @Semantics.amount.currencyCode : 'currency'
      tcsvalue                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'RoundOff', position: 420 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'RoundOff', position: 420 }]
      @Semantics.amount.currencyCode : 'currency'
      roundoff                     : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Profit center', position: 430 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Profit center', position: 430 }]
      PROFITCENTER                 : abap.char(20);
      
      @UI.lineItem                 : [{label: 'Cocd Currency', position: 430 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Cocd Currency', position: 430 }]
      @UI.hidden                   : true
      companycodecurrency          : waers;  

      @UI.lineItem                 : [{label: 'Net Amount in INR', position: 440 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Net Amount in INR', position: 440 }]
      @Semantics.amount.currencyCode : 'companycodecurrency'
      amt_inr                      : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Tax in INR', position: 450 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Tax in INR', position: 450 }]
      @Semantics.amount.currencyCode : 'companycodecurrency'
      tax_inr                      : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Total Value in INR', position: 460 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Total Value in INR', position: 460 }]
      @Semantics.amount.currencyCode : 'companycodecurrency'
      tot_inr                      : abap.curr(10,2);
      //      @UI.lineItem                 : [{label: 'G/L Account', position: 450 ,importance: #HIGH }]
      //      @UI.identification           : [{ label: 'G/L Account', position: 450 }]
      //      glacct                       : abap.char(20);
      //
      //      @UI.lineItem                 : [{label: 'G/L Account name', position: 460 ,importance: #HIGH }]
      //      @UI.identification           : [{ label: 'G/L Account name', position: 460 }]
      //      glacct_nm                    : abap.char(20);

      @UI.lineItem                 : [{label: 'Sales organization', position: 470 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Sales org', position: 470 }]
      salesorganization            : abap.char(4);

      @UI.lineItem                 : [{label: 'Distribution channel', position: 480 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Distribution channel', position: 480 }]
      DISTRIBUTIONCHANNEL          : abap.char(4);

      @UI.lineItem                 : [{label: 'Division', position: 490 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Division', position: 490 }]
      DIVISION                     : abap.char(3);

      @UI.lineItem                 : [{label: 'Customer group', position: 500 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Customer group', position: 500 }]
      customergroup                : abap.char(10);

      @UI.lineItem                 : [{label: 'Destination country', position: 510 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Sales org', position: 510 }]
      country                      : abap.char(4);

      @UI.lineItem                 : [{label: 'Incoterms', position: 520 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Incoterms', position: 520 }]
      incotermsclassification      : abap.char(4);

      @UI.lineItem                 : [{label: 'Payment terms', position: 530 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Payment terms', position: 530 }]
      customerpaymentterms         : abap.char(10);

      @UI.lineItem                 : [{label: 'Plant Region', position: 540 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Plant Region', position: 540 }]
      pregion                      : abap.char(20);


      @UI.lineItem                 : [{ label: 'Customer search term', position: 770, importance: #HIGH }]
      @UI.identification           : [{ label: 'Customer search term', position: 770 }]
      sortfield                    : abap.char(50);


      @UI.lineItem                 : [{label: 'Credit Limit', position: 850 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Credit Limit', position: 850 }]
      @Semantics.amount.currencyCode : 'companycodecurrency'
      creditamt                    : abap.curr(10,2);

      @UI.lineItem                 : [{ label: 'Journal entry no', position: 860, importance: #HIGH }]
      @UI.identification           : [{ label: 'Journal entry no', position: 860 }]
      journalentry_no              : abap.char(20);

      @UI.lineItem                 : [{ label: 'Jounral entry date', position: 870, importance: #HIGH }]
      @UI.identification           : [{ label: 'Jounral entry date', position: 870 }]
      postingdate                  : abap.dats;

      @UI.lineItem                 : [{ label: 'Material by Customer', position: 880, importance: #HIGH }]
      @UI.identification           : [{ label: 'Material by Customer', position: 880 }]
      materialbycustomer           : abap.char(35);

      @UI.lineItem                 : [{ label: 'Customer PO Supplement', position: 890, importance: #HIGH }]
      @UI.identification           : [{ label: 'Customer PO Supplement', position: 890 }]
      CustomerPurchaseOrderSuplmnt : abap.char(35);

      @UI.lineItem                 : [{ label: 'Customer PO Date', position: 900, importance: #HIGH }]
      @UI.identification           : [{ label: 'Customer PO Date', position: 900 }]
      CustomerPurchaseOrderDate    : abap.dats;

      @UI.lineItem                 : [{ label: 'Group BP Name 1', position: 910, importance: #HIGH }]
      @UI.identification           : [{ label: 'Group BP Name 1', position: 910 }]
      groupbusinesspartnername1    : abap.char(40);

      @UI.lineItem                 : [{ label: 'Group BP Name 2', position: 920, importance: #HIGH }]
      @UI.identification           : [{ label: 'Group BP Name 2', position: 920 }]
      groupbusinesspartnername2    : abap.char(40);

//      @UI.lineItem                 : [{ label: 'Discount in Doc', position: 930, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Discount in Doc', position: 930 }]
//      @Semantics.amount.currencyCode : 'currency'
//      discount                     : abap.curr(16,2);

      @UI.lineItem                 : [{ label: 'Discount in INR', position: 940, importance: #HIGH }]
      @UI.identification           : [{ label: 'Discount in INR', position: 940 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      discount_per                 : abap.curr(10,2);

//      @UI.lineItem                 : [{ label: 'Free of Charge Amount', position: 950, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Free of Charge Amount', position: 950 }]
//      @Semantics.amount.currencyCode : 'currency'
//      freeofcharge                 : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Free of Charge Percentage', position: 960, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Free of Charge Percentage', position: 960 }]
//      @Semantics.amount.currencyCode : 'currency'
//      freeofcharge_per             : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Freight Discount Amount', position: 970, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freight Discount Amount', position: 970 }]
//      @Semantics.amount.currencyCode : 'currency'
//      freightdiscount              : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Freight Discount Percentage', position: 980, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freight Discount Percentage', position: 980 }]
//      @Semantics.amount.currencyCode : 'currency'
//      freightdiscount_per          : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Price Adjustment Amount', position: 990, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Price Adjustment Amount', position: 990 }]
//      @Semantics.amount.currencyCode : 'currency'
//      priceadjustment              : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Price Adjustment Percentage', position: 1000, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Price Adjustment Percentage', position: 1000 }]
//      @Semantics.amount.currencyCode : 'currency'
//      priceadjustment_per          : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Value Adjustment Amount', position: 1010, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Value Adjustment Amount', position: 1010 }]
//      @Semantics.amount.currencyCode : 'currency'
//      valueadjustment              : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Value Adjustment Percentage', position: 1020, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Value Adjustment Percentage', position: 1020 }]
//      @Semantics.amount.currencyCode : 'currency'
//      valueadjustment_per          : abap.curr(16,2);
//
//      @UI.lineItem                 : [{ label: 'Old product id', position: 1030, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Old product id', position: 1030 }]
//      productoldid                 : abap.char(20);

//      @UI.lineItem                 : [{label: 'cgst Stat', position: 1040 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'cgst Stat', position: 1040 }]
//      cgst_stat                    : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'sgst Stat', position: 1050 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'sgst Stat', position: 1050 }]
//      sgst_stat                    : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'ugst Stat', position: 1060 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'ugst Stat', position: 1060 }]
//      ugst_stat                    : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'igst Stat', position: 1070 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'igst Stat', position: 1070 }]
//      igst_stat                    : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'JTC Stat', position: 1080 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'JTC Stat', position: 1080 }]
//      jtc_stat                     : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'Roundoff Stat', position: 1090 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Roundoff Stat', position: 1090 }]
//      roundoff_stat                : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'Insurance Stat', position: 1100 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'igst Stat', position: 1100 }]
//      zins_stat                    : abap.char(1);
//
//      @UI.lineItem                 : [{label: 'Freight Stat', position: 1110 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freight Stat', position: 1110 }]
//      freight_stat                 : abap.char(1);

//      @UI.lineItem                 : [{label: 'Discount Stat', position: 1120 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Discount Stat', position: 1120 }]
//      discount_stat                : abap.char(1);

//      @UI.lineItem                 : [{label: 'Freeofcharge Stat', position: 1130 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freeofcharge Stat', position: 1130 }]
//      foc_stat                     : abap.char(1);

//      @UI.lineItem                 : [{label: 'Frt discount Stat', position: 1140 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Frt discount Stat', position: 1140 }]
//      frt_discount_stat            : abap.char(1);

//      @UI.lineItem                 : [{label: 'Price adjust Stat', position: 1150 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Price adjust Stat', position: 1150 }]
//      prc_adjust_stat              : abap.char(1);

//      @UI.lineItem                 : [{label: 'Val adjust Stat', position: 1160 ,importance: #HIGH }]
//      @UI.identification           : [{ label: 'Val adjust Stat', position: 1160 }]
//      val_adjust_stat              : abap.char(1);

      @UI.lineItem                 : [{ label: 'hsncode', position: 950, importance: #HIGH }]
      @UI.identification           : [{ label: 'hsncode', position: 950 }]
      //      HSNCODE                      : abap.char(50);
      consumptiontaxctrlcode       : abap.char(50);

      @UI.lineItem                 : [{ label: 'custom_hsn', position: 960, importance: #HIGH }]
      @UI.identification           : [{ label: 'custom_hsn', position: 960 }]
      custom_hsn                   : abap.char(50);

      @UI.lineItem                 : [{ label: 'CI hsn', position: 970, importance: #HIGH }]
      @UI.identification           : [{ label: 'CI hsn', position: 970 }]
      ci_hsn                       : abap.char(50);

      @UI.lineItem                 : [{ label: 'Marketing Person', position: 980, importance: #HIGH }]
      @UI.identification           : [{ label: 'Marketing Person', position: 980 }]
      mper                         : abap.char(50);

      @UI.lineItem                 : [{ label: 'Shipping Bill No.', position: 990, importance: #HIGH }]
      @UI.identification           : [{ label: 'Shipping Bill No.', position: 990 }]
      SHBILL                       : abap.char(50);

      @UI.lineItem                 : [{ label: 'Shipping Bill Date', position: 1000, importance: #HIGH }]
      @UI.identification           : [{ label: 'Shipping Bill Date.', position: 1000 }]
      SHBILLDT                     : abap.char(50);

      @UI.lineItem                 : [{ label: 'Port Code', position: 1010, importance: #HIGH }]
      @UI.identification           : [{ label: 'Port Code', position: 1010 }]
      PCODE                        : abap.char(50);

      @UI.lineItem                 : [{ label: 'Transporter Name', position: 1020, importance: #HIGH }]
      @UI.identification           : [{ label: 'Transporter Name', position: 1020 }]
      TNAME                        : abap.char(50);

      @UI.lineItem                 : [{ label: 'Vehicle No.', position: 1030, importance: #HIGH }]
      @UI.identification           : [{ label: 'Vehicle No.', position: 1030 }]
      VNO                          : abap.char(12);

      @UI.lineItem                 : [{ label: 'Bill to Party Address.', position: 1040, importance: #HIGH }]
      @UI.identification           : [{ label: 'Bill to Party Address.', position: 1040 }]
      BILLPADD                     : abap.char(70);

      @UI.lineItem                 : [{ label: 'Cust. Region.', position: 1050, importance: #HIGH }]
      @UI.identification           : [{ label: 'Cust. Region.', position: 1050 }]
      CUSTR                        : abap.char(50);

//      @UI.lineItem                 : [{ label: 'Freight', position: 1060, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Freight.', position: 1060 }]
//      frg                          : abap.char(50);


      @UI.lineItem                 : [{ label: 'Cust. Ref..', position: 1090, importance: #HIGH }]
      @UI.identification           : [{ label: 'Cust. Ref..', position: 1090 }]
      CUSTref                      : abap.char(50);

      @UI.lineItem                 : [{ label: 'Cust.Ref.Date.', position: 1100, importance: #HIGH }]
      @UI.identification           : [{ label: 'Cust.Ref.Date.', position: 1100 }]
      CUSTRdt                      : abap.dats;
//      abap.char(10);

      @UI.lineItem                 : [{ label: 'Note (Narration)', position: 1110, importance: #HIGH }]
      @UI.identification           : [{ label: 'Note (Narration).', position: 1110 }]
      note                         : abap.char(50);
      
//      @UI.lineItem                 : [{ label: 'Fright INR', position: 1330, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Fright INR', position: 1330 }]
////      @Semantics.amount.currencyCode : 'currency'
//      f1                           : abap.char(50);
      
      @UI.lineItem                 : [{label: 'Insurance INR', position: 1120 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Insurance INR', position: 1120 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      i1                    : abap.curr(10,2);
      
      
      @UI.lineItem                 : [{label: 'Insurance USD', position: 1130 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Insurance USD', position: 1130 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'
      i2                    : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Freight INR', position: 1140 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Freight INR', position: 1140 }]
//      @Semantics.amount.currencyCode : 'currency'
     @Semantics.amount.currencyCode : 'companycodecurrency' 
      FR1                    : abap.curr(10,2);
      
      @UI.lineItem                 : [{label: 'Freight USD', position: 1150 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Freight USD', position: 1150 }]
//      @Semantics.amount.currencyCode : 'currency'
      @Semantics.amount.currencyCode : 'companycodecurrency'
      FR2                    : abap.curr(10,2);
      
      @UI.lineItem                 : [{label: 'Commission INR', position: 1160 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Commission INR', position: 1160 }]
//      @Semantics.amount.currencyCode : 'currency'
      @Semantics.amount.currencyCode : 'companycodecurrency'
      C1                    : abap.curr(10,2);
      
      @UI.lineItem                 : [{label: 'Commission USD', position: 1170 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Commission USD', position: 1170 }]
//      @Semantics.amount.currencyCode : 'currency'
      @Semantics.amount.currencyCode : 'companycodecurrency'
      C2                    : abap.curr(10,2);

      @UI.lineItem                 : [{label: 'Material Division ', position: 1180 ,importance: #HIGH }]
      @UI.identification           : [{ label: 'Material Division ', position: 1180 }]
//      @Semantics.amount.currencyCode : 'currency'
      division1                    : abap.char(2);
      
      @UI.lineItem                 : [{ label: 'Discount in USD', position: 1190, importance: #HIGH }]
      @UI.identification           : [{ label: 'Discount in USD', position: 1190 }]
//      @Semantics.amount.currencyCode : 'currency'
       @Semantics.amount.currencyCode : 'companycodecurrency'  
      disinr                     : abap.curr(10,2);
//      "abap.curr(16,2);

//      @UI.lineItem                 : [{ label: 'Discount Per Doc INR', position: 940, importance: #HIGH }]
//      @UI.identification           : [{ label: 'Discount Per Doc INR', position: 940 }]
//      @Semantics.amount.currencyCode : 'currency'
//      disperinr                 : abap.curr(16,2);


}
