
*&---------------------------------------------------------------------*
*& Report ZPO_PROGRAM
*& Purchase Information - Update and Delete
*&---------------------------------------------------------------------*
REPORT zpo_program.

TABLES: zpurchase_info.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.
  PARAMETERS: p_po  TYPE zpurchase_info-purchase_order,
              p_upd AS CHECKBOX,
              p_del AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK b1.

DATA: wa_po TYPE zpurchase_info,
      it_po TYPE TABLE OF zpurchase_info.

START-OF-SELECTION.

  IF p_upd = 'X' AND p_del = 'X'.
    MESSAGE 'Select either Update or Delete, not both.' TYPE 'E'.
  ENDIF.

  IF p_po IS NOT INITIAL.

    SELECT SINGLE *
      INTO wa_po
      FROM zpurchase_info
      WHERE purchase_order = p_po.

    IF sy-subrc = 0.

      IF p_upd = 'X'.

        wa_po-amount = wa_po-amount + 1000.

        UPDATE zpurchase_info
          SET amount = wa_po-amount
          WHERE purchase_order = p_po.

        WRITE: / 'PO Updated Successfully'.

      ELSEIF p_del = 'X'.

        DELETE FROM zpurchase_info
          WHERE purchase_order = p_po.

        WRITE: / 'PO Deleted Successfully'.

      ELSE.
        WRITE: / 'Please select Update or Delete checkbox'.
      ENDIF.

    ELSE.
      WRITE: / 'Purchase Order not found'.
    ENDIF.

  ENDIF.

  SELECT *
    INTO TABLE it_po
    FROM zpurchase_info.

  LOOP AT it_po INTO wa_po.
    WRITE: / wa_po-purchase_order,
             wa_po-item_number,
             wa_po-amount,
             wa_po-currency,
             wa_po-vendore_name,
             wa_po-vendore_location,
             wa_po-vendore_active.
  ENDLOOP.
