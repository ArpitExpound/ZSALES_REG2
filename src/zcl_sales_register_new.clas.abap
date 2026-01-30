CLASS zcl_sales_register_new DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_sales_register_new IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    DATA : lv_refdoc TYPE i_accountingdocumentjournal-referencedocument.

    DATA: lt_response TYPE TABLE OF zce_salesregister_summary,
          ls_response TYPE zce_salesregister_summary.

    " Pagination parameters from request
    DATA(lv_top)    = io_request->get_paging( )->get_page_size( ).
    DATA(lv_skip)   = io_request->get_paging( )->get_offset( ).

    " Handle invalid pagination inputs
    IF lv_top < 0.
      lv_top = 1.
    ENDIF.

    " Filter and sort details
    DATA(lt_clause) = io_request->get_filter( )->get_as_sql_string( ).
    DATA(lt_fields) = io_request->get_requested_elements( ).
    DATA(lt_sort)   = io_request->get_sort_elements( ).

    TRY.
        DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
    ENDTRY.

    " Extract filter ranges
    DATA(lr_fkdat) = VALUE #( lt_filter_cond[ name = 'FKDAT' ]-range OPTIONAL ).
    DATA(lr_bukrs) = VALUE #( lt_filter_cond[ name = 'BUKRS' ]-range OPTIONAL ).
    DATA(lr_werks) = VALUE #( lt_filter_cond[ name = 'WERKS' ]-range OPTIONAL ).
    DATA(lr_fkart) = VALUE #( lt_filter_cond[ name = 'FKART' ]-range OPTIONAL ).
    DATA(lr_kunnr) = VALUE #( lt_filter_cond[ name = 'SOLD_TO' ]-range OPTIONAL ).
    DATA(lr_vbeln) = VALUE #( lt_filter_cond[ name = 'VBELN' ]-range OPTIONAL ).

    " ===============================
    "   MAIN DATA SELECTION SECTION
    " ===============================

    SELECT FROM i_billingdocument AS a
             JOIN i_billingdocumentitem AS b
               ON ( a~billingdocument = b~billingdocument )
      FIELDS a~billingdocument,
             b~billingdocumentitem
       WHERE a~billingdocumentdate IN @lr_fkdat
         AND a~companycode IN @lr_bukrs
         AND a~billingdocumenttype IN @lr_fkart
         AND a~soldtoparty IN @lr_kunnr
         AND a~billingdocument IN @lr_vbeln
         AND b~plant IN @lr_werks
      INTO TABLE @DATA(lt_data).

    SELECT FROM i_billingdocument AS a
             JOIN i_billingdocumentitembasic AS b
               ON ( a~billingdocument = b~billingdocument )
             JOIN i_billingdocumentbasic AS f
               ON ( a~billingdocument = f~billingdocument )
      LEFT OUTER JOIN i_customer AS a1
               ON ( a~soldtoparty = a1~customer )
      LEFT OUTER JOIN i_customer AS a11
               ON ( a~payerparty = a11~customer )
      LEFT OUTER JOIN i_salesdocumentpartner AS c
               ON b~salesdocument = c~salesdocument
              AND c~partnerfunction = 'WE'
      LEFT OUTER JOIN i_customer AS c1
               ON ( c~customer = c1~customer )
      LEFT OUTER JOIN i_billingdocumentpartner AS d
               ON a~billingdocument = d~billingdocument
              AND d~partnerfunction = 'RE'
      LEFT OUTER JOIN i_billingdocumentpartner AS bp
               ON a~billingdocument = bp~billingdocument
              AND bp~partnerfunction = 'ZP'
      LEFT OUTER JOIN i_customer AS d1
               ON ( d~customer = d1~customer )
      LEFT OUTER JOIN i_plant AS e
               ON e~plant = b~plant
      LEFT OUTER JOIN i_in_plantbusinessplacedetail AS f1
               ON f1~plant = e~plant
      LEFT OUTER JOIN i_in_businessplacetaxdetail AS g1
               ON g1~businessplace = f1~businessplace
      LEFT OUTER JOIN i_productplantbasic AS e1
               ON ( b~product = e1~product AND b~plant = e1~plant )
      LEFT OUTER JOIN i_billingdocumentitem AS t1
               ON t1~billingdocument = b~billingdocument
              AND t1~billingdocumentitem = b~billingdocumentitem
      LEFT OUTER JOIN zr_ewb_trans_dtls AS t2
               ON t2~billingdocument = b~billingdocument
      LEFT OUTER JOIN i_billingdocumentitem AS t4
               ON t4~billingdocument = b~billingdocument
              AND t4~billingdocumentitem = b~billingdocumentitem
      LEFT OUTER JOIN i_deliverydocumentitem AS dc1
               ON dc1~deliverydocument = b~referencesddocument
      LEFT OUTER JOIN i_salesdocument AS sd1
               ON sd1~salesdocument = dc1~referencesddocument
      LEFT OUTER JOIN i_businesspartner AS h
               ON h~businesspartner = bp~referencebusinesspartner
      LEFT OUTER JOIN i_product AS h1
            ON h1~product = b~product
       LEFT OUTER JOIN i_deliverydocument AS dc2
               ON dc2~deliverydocument = t1~referencesddocument
*       LEFT OUTER JOIN i_businesspartnercustomerdex AS bpc
*               ON bpc~businesspartner = bp~referencebusinesspartner
      FIELDS a~billingdocument,
             b~billingdocumentitem,
             a~billingdocumentdate,
             a~companycode,
             a~transactioncurrency,
             a~accountingexchangerate,
             a~soldtoparty,
             a1~customername AS sold_to_nm,
             a~billingdocumenttype,
             a~payerparty,
             a~salesorganization,
             a~distributionchannel,
             a~division,
             a~customergroup,
             a~country,
             a~incotermsclassification,
             a~customerpaymentterms,
             a~region,
             a~yy1_notesnarration_bdh AS note,
             a~yy1_portcode1_bdh AS pcode,
             a~yy1_shippingbilldate1_bdh AS shbilldt,
             a~yy1_shippingbillno_bdh AS shbill,
             a11~customername AS payernm,
             c~customer AS shipto,
             c1~customername AS shiptonm,
             d~customer AS billto,
             d1~customername AS billtonm,
             d1~taxnumber3 AS gstin,
             b~referencesddocument,
             b~referencesddocumentitem,
             b~salesdocument,
             b~salesdocumentitem,
             b~plant,
             b~product,
             b~materialgroup,
             b~billingdocumentitemtext,
             b~billingquantity,
             b~billingquantityunit,
             b~netamount,
             b~taxamount,
             b~profitcenter,
             t1~billtopartyregion,
             t1~plantregion,
             t1~referencesddocument AS ref,
             b~pricedetnexchangerate,
             g1~in_gstidentificationnumber AS gstin1,
             h~businesspartnername AS mper,
             e1~consumptiontaxctrlcode,
             t2~vehno,
             t2~transnm,
             t2~transid,
             sd1~purchaseorderbycustomer,
             sd1~customerpurchaseorderdate,
             h1~division AS div,
             bp~referencebusinesspartner
       WHERE a~billingdocumentdate IN @lr_fkdat
         AND a~companycode IN @lr_bukrs
         AND a~billingdocumenttype IN @lr_fkart
         AND a~soldtoparty IN @lr_kunnr
         AND a~billingdocument IN @lr_vbeln
         AND b~plant IN @lr_werks
         AND a~billingdocumenttype NE 'F8'
       ORDER BY a~billingdocument, b~billingdocumentitem
       INTO TABLE @DATA(lt_inv).


    IF lt_inv[] IS NOT INITIAL.
      SORT lt_inv BY billingdocument billingdocumentitem .
      DELETE ADJACENT DUPLICATES FROM lt_inv COMPARING billingdocument billingdocumentitem .
      SELECT FROM i_billingdocumentitemprcgelmnt
       FIELDS billingdocument, billingdocumentitem, conditiontype,
              conditionratevalue, conditioncurrency, conditionamount, conditionisforstatistics
          FOR ALL ENTRIES IN @lt_inv
          WHERE billingdocument = @lt_inv-billingdocument
          AND   billingdocumentitem = @lt_inv-billingdocumentitem
          INTO TABLE @DATA(lt_prcd).
      SORT lt_prcd BY billingdocument billingdocumentitem conditiontype.

    ENDIF.

    DATA : lv_ins TYPE dmbtr,
           lv_fre TYPE dmbtr,
           lv_dis TYPE dmbtr.

    SELECT *
    FROM zei_state
    INTO TABLE @DATA(it_state).

    LOOP AT lt_inv INTO DATA(ls_inv).

      ls_response-fkdat = ls_inv-billingdocumentdate.
      ls_response-bukrs = ls_inv-companycode.
      ls_response-sold_to = ls_inv-soldtoparty.
      ls_response-sold_to_nm = ls_inv-sold_to_nm.
      ls_response-werks = ls_inv-plant.
      ls_response-division1 = ls_inv-div.

      SELECT SINGLE
        customer, addressid, customername, taxnumber3, country,
        streetname, cityname, postalcode, region, telephonenumber1
        FROM i_customer
        WHERE customer = @ls_response-sold_to
        INTO @DATA(wa_kna1).

      SELECT SINGLE * FROM i_organizationaddress
      WITH PRIVILEGED ACCESS
      WHERE addressid = @wa_kna1-addressid
      INTO @DATA(gs_orgaddress).

*        lv_state_cd = VALUE #( it_state[ regio = gs_orgaddress-region ]-statecode OPTIONAL ).
      ls_response-custr =  gs_orgaddress-region.
*      SELECT SINGLE  addressid , PlantName FROM i_plant
*        WHERE plant = @ls_response-werks
*        INTO @DATA(lv_address_id).
*        IF sy-subrc = 0.
*          SELECT SINGLE * FROM i_organizationaddress
*          WITH PRIVILEGED ACCESS
*          WHERE addressid = @lv_address_id-AddressID
*        INTO @DATA(gs_orgaddress).
*        endif.
      CONCATENATE gs_orgaddress-streetprefixname1 gs_orgaddress-streetprefixname2 INTO ls_response-billpadd SEPARATED BY space.
*      ls_response-BILLPADD = gs_orgaddress-StreetPrefixName1."AddresseeFullName.

      ls_response-vbeln = ls_inv-billingdocument.
      ls_response-fkart = ls_inv-billingdocumenttype.
      ls_response-posnr = ls_inv-billingdocumentitem.
      ls_response-vbeln_d  = ls_inv-referencesddocument.
      ls_response-posnr_d  = ls_inv-referencesddocumentitem.
      ls_response-vbeln_s  = ls_inv-salesdocument.
      ls_response-posnr_s  = ls_inv-salesdocumentitem.
      ls_response-shipto   = ls_inv-shipto.
      ls_response-shiptonm = ls_inv-shiptonm.
      ls_response-billto   = ls_inv-billto.
      ls_response-billtonm = ls_inv-billtonm.
      ls_response-payer    = ls_inv-payerparty.
      ls_response-payernm  = ls_inv-payernm.
      ls_response-gstin    = ls_inv-gstin.
      ls_response-gstin1    = ls_inv-gstin1.
      ls_response-matnr    = ls_inv-product.
      ls_response-maktx    = ls_inv-billingdocumentitemtext.
*      ls_response-steuc    = ls_inv-consumptiontaxctrlcode.
      ls_response-uom      = ls_inv-billingquantityunit.
      ls_response-fkimg    = ls_inv-billingquantity.
      ls_response-currency = ls_inv-transactioncurrency.
      ls_response-kurrf    = ls_inv-accountingexchangerate.

*      if ls_response-currency = 'ZVAL'.
*      ls_response-netvalue = ls_inv-netamount.
*      ENDIF.

      ls_response-tax      = ls_inv-taxamount.
      ls_response-totalvalue = ls_inv-netamount + ls_inv-taxamount.
      ls_response-profitcenter = ls_inv-profitcenter .
      ls_response-salesorganization = ls_inv-salesorganization .
      ls_response-distributionchannel = ls_inv-distributionchannel .
      ls_response-division = ls_inv-division .
      ls_response-customergroup = ls_inv-customergroup.
      ls_response-country = ls_inv-country .
      ls_response-incotermsclassification = ls_inv-incotermsclassification.
      ls_response-customerpaymentterms = ls_inv-customerpaymentterms .


      ls_response-pregion = ls_inv-plantregion.
*      gs_orgaddress-region. "ls_inv-region .
*      ls_response-g
*      ls_response-sortfield = ls_inv-sortfield .
      ls_response-mper =   ls_inv-mper.
      ls_response-materialgroup         = ls_inv-materialgroup.
*      ls_response-materialbycustomer    = ls_inv-materialbycustomer.

      ls_response-note = ls_inv-note.
      ls_response-pcode = ls_inv-pcode.
      ls_response-shbilldt = ls_inv-shbilldt.
      ls_response-shbill = ls_inv-shbill.

      ls_response-shipto = ls_inv-shipto.
      ls_response-shiptonm = ls_inv-shiptonm.
      ls_response-billto = ls_inv-billto.
      ls_response-billtonm = ls_inv-billtonm.


      ls_response-vno = ls_inv-vehno.
      ls_response-tname = ls_inv-transnm.
      ls_response-consumptiontaxctrlcode = ls_inv-consumptiontaxctrlcode.
      ls_response-custref = ls_inv-purchaseorderbycustomer.
      ls_response-custrdt = ls_inv-customerpurchaseorderdate.
*
*      ls_response-productoldid          = ls_inv-productoldid.


      LOOP AT lt_prcd INTO DATA(ls_prcd)
        WHERE billingdocument = ls_inv-billingdocument
        AND   billingdocumentitem = ls_inv-billingdocumentitem.

        CASE ls_prcd-conditiontype.
*          WHEN 'PR00'.ZPR0
          WHEN 'ZVAL'.
            ls_response-netvalue = ls_response-netvalue + ls_prcd-conditionamount..
            ls_response-rate = ls_prcd-conditionratevalue.

          WHEN 'ZVAL' OR 'ZJOB' OR 'PPR0' OR 'Pr00'.
            ls_response-netvalue = ls_response-netvalue + ls_prcd-conditionamount..
            ls_response-rate = ls_prcd-conditionratevalue.
          WHEN 'JOCG'.
            ls_response-cgstvalue = ls_prcd-conditionamount.
            ls_response-cgstperc  = ls_prcd-conditionratevalue.
*            ls_response-cgst_stat = ls_prcd-conditionisforstatistics.
          WHEN 'JOSG'.
            ls_response-sgstvalue = ls_prcd-conditionamount.
            ls_response-sgstperc  = ls_prcd-conditionratevalue.

*            ls_response-sgst_stat = ls_prcd-conditionisforstatistics.
          WHEN 'JOUG'.
            ls_response-ugstvalue = ls_prcd-conditionamount.
            ls_response-ugstperc = ls_prcd-conditionratevalue.
*            ls_response-ugst_stat = ls_prcd-conditionisforstatistics.
          WHEN 'JOIG'.
            ls_response-igstvalue = ls_prcd-conditionamount.
            ls_response-igstperc = ls_prcd-conditionratevalue.
*            ls_response-igst_stat = ls_prcd-conditionisforstatistics.
          WHEN 'JTC1' OR 'JTC2'.
            ls_response-tcsvalue = ls_prcd-conditionamount.
*            ls_response-jtc_stat = ls_prcd-conditionisforstatistics.
          WHEN 'DIFF' OR 'ZROF'.
            ls_response-roundoff = ls_prcd-conditionamount.
*            ls_response-roundoff_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZINS'.
*            ls_response-insurance = ls_prcd-conditionamount.
            lv_ins = ls_prcd-conditionamount.
*            ls_response-zins_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZFRE'.
            lv_fre = ls_prcd-conditionamount.
*            ls_response-freight = ls_prcd-conditionamount.
*            ls_response-freight_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZDIS' .
            lv_dis = ls_prcd-conditionamount.
*            ls_response-discount = ls_prcd-conditionamount.
            ls_response-discount_per = ls_prcd-conditionratevalue.
*            ls_response-discount_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZFOC'.
*            ls_response-freeofcharge = ls_prcd-conditionamount.
*            ls_response-freeofcharge_per = ls_prcd-conditionratevalue.
*            ls_response-foc_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZFRD'.
*            ls_response-freightdiscount = ls_prcd-conditionamount.
*            ls_response-freightdiscount_per = ls_prcd-conditionratevalue.
*            ls_response-frt_discount_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZPRD'.
*            ls_response-priceadjustment = ls_prcd-conditionamount.
*            ls_response-priceadjustment_per = ls_prcd-conditionratevalue.
*            ls_response-prc_adjust_stat = ls_prcd-conditionisforstatistics.
          WHEN 'ZVLD'.
*            ls_response-valueadjustment = ls_prcd-conditionamount.
*            ls_response-valueadjustment_per = ls_prcd-conditionratevalue.
*            ls_response-val_adjust_stat = ls_prcd-conditionisforstatistics.
        ENDCASE.
        CLEAR ls_prcd.
      ENDLOOP.
*      ls_response-f1 = ls_response-freight * ls_response-kurrf.

      ls_response-netvalue = ls_response-netvalue + lv_dis + lv_ins + lv_fre.
*      IF ls_response-currency = 'INR'.
*        ls_response-i1 = ls_response-insurance * ls_response-kurrf.
*
*      ELSE.
*        CLEAR ls_response-i1.
*
*      ENDIF.
      ls_response-i1 = lv_ins * ls_response-kurrf.
      ls_response-discount_per = lv_dis * ls_response-kurrf.

      IF ls_response-currency = 'USD'.
        ls_response-i2 = lv_ins.
        ls_response-disinr = lv_dis.
      ENDIF.

*      IF ls_response-currency = 'USD'.
      ls_response-fr1 = lv_fre * ls_response-kurrf.
*      ENDIF.
      IF ls_response-currency = 'USD'.
        ls_response-fr2 = lv_fre.
*        ls_response-freight.
      ENDIF.

*      ls_response-c1 = ls_response-comm * ls_response-kurrf.
*      IF ls_response-currency = 'USD'.
*        ls_response-c2 = ls_response-comm.
*      ENDIF.


      ls_response-amt_inr = ls_response-kurrf * ls_response-netvalue.
      ls_response-tax_inr = ls_response-tax * ls_response-kurrf.
      ls_response-tot_inr = ls_response-totalvalue * ls_response-kurrf.

      IF ls_inv-billingdocumenttype = 'CBRE' OR ls_inv-billingdocumenttype = 'S1' OR ls_inv-billingdocumenttype = 'CR'.
        ls_response-fkimg = ls_response-fkimg * -1.
        ls_response-netvalue = ls_response-netvalue * -1.
        ls_response-tax = ls_response-tax * -1.
        ls_response-totalvalue = ls_response-totalvalue * -1.
        ls_response-cgstperc = ls_response-cgstperc * -1.
        ls_response-cgstvalue = ls_response-cgstvalue * -1.
        ls_response-sgstperc = ls_response-sgstperc * -1.
        ls_response-sgstvalue = ls_response-sgstvalue * -1.
        ls_response-ugstperc = ls_response-ugstperc * -1.
        ls_response-ugstvalue = ls_response-ugstvalue * -1.
        ls_response-igstperc = ls_response-igstperc * -1.
        ls_response-igstvalue = ls_response-igstvalue * -1.
        ls_response-tcsvalue = ls_response-tcsvalue * -1.
        ls_response-amt_inr = ls_response-amt_inr * -1.
        ls_response-tax_inr = ls_response-tax_inr * -1.
        ls_response-tot_inr = ls_response-tot_inr * -1.
        ls_response-creditamt = ls_response-creditamt * -1.
*        ls_response-roundoff_stat = ls_response-roundoff_stat * -1.
        ls_response-rate = ls_response-rate * -1.
        ls_response-i1 = ls_response-i1 * -1.
        ls_response-i2 = ls_response-i2 * -1.
        ls_response-fr1 = ls_response-fr1 * -1.
        ls_response-fr2 = ls_response-fr2 * -1.
        ls_response-c1 = ls_response-c1 * -1.
        ls_response-c2 = ls_response-c2 * -1.
        ls_response-discount_per = ls_response-discount_per * -1.
        ls_response-disinr = ls_response-disinr * -1.

      ENDIF.
      APPEND ls_response TO lt_response.
      CLEAR : ls_response,  lv_refdoc . "wa_glcct.
      CLEAR : lv_dis , lv_ins , lv_fre.

    ENDLOOP.
    SORT lt_response BY fkdat ASCENDING.
    DATA lv_total_count TYPE int8.
    lv_total_count = lines( lt_response ).

    DATA lt_paged TYPE TABLE OF zce_salesregister_summary.
    DATA lv_index TYPE i VALUE 0.

    LOOP AT lt_response INTO DATA(ls_row).
      lv_index = lv_index + 1.
      IF lv_index > lv_skip AND lv_index <= lv_skip + lv_top.
        APPEND ls_row TO lt_paged.
      ENDIF.
    ENDLOOP.

    io_response->set_total_number_of_records( lv_total_count ).
    io_response->set_data( lt_paged ).

* ENDIF.

  ENDMETHOD.
ENDCLASS.
