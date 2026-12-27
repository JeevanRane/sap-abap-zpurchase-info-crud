# ZPURCHASE_INFO – Database Table Documentation

## 1. Overview

`ZPURCHASE_INFO` is a custom database table created using the SAP ABAP Dictionary.

The table stores purchase order information, including item details, amount, currency, and vendor information.

## 2. Table Fields

- **MANDT:** Client field.
- **PURCHASE_ORDER:** Purchase order number.
- **ITEM_NUMBER:** Purchase order item number.
- **AMOUNT:** Purchase order amount.
- **CURRENCY:** Currency of the purchase order.
- **VENDORE_NAME:** Vendor name.
- **VENDORE_LOCATION:** Vendor location.
- **VENDORE_ACTIVE:** Vendor active status.

## 3. Purpose

The table is used by the ABAP report `ZPO_PROGRAM` to perform purchase information operations.

The report uses this table to:

- Retrieve purchase information.
- Update purchase order amounts.
- Delete purchase order records.
- Display stored purchase information.

## 4. Database Operations

The ABAP report uses Open SQL statements to interact with the database table.

- `SELECT SINGLE` – Retrieve a specific purchase order record.
- `SELECT` – Retrieve purchase information.
- `UPDATE` – Modify the purchase order amount.
- `DELETE` – Remove a purchase order record.

## 5. Related ABAP Object

- Database Table: `ZPURCHASE_INFO`
- Report Program: `ZPO_PROGRAM`

## 6. Notes

The exact data elements, field lengths, key definitions, and technical attributes should be verified in the SAP ABAP Dictionary using transaction SE11.
