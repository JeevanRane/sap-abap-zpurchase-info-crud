# Technical Documentation – ZPO_PROGRAM

## 1. Introduction

This document describes the technical implementation of the SAP ABAP report `ZPO_PROGRAM`.

The report performs purchase information management operations using the custom database table `ZPURCHASE_INFO` and Open SQL statements.

## 2. Technical Architecture

The project consists of two main components:

**Database Table: ZPURCHASE_INFO**

Stores purchase order information, including purchase order number, item number, amount, currency, and vendor details.

**ABAP Report: ZPO_PROGRAM**

Provides the selection screen and performs database operations based on user input.

## 3. Program Processing Flow

The report follows this processing sequence:

1. Display the selection screen.
2. Accept a purchase order number.
3. Read the Update and Delete checkbox values.
4. Validate that both checkboxes are not selected simultaneously.
5. Retrieve the purchase order record using SELECT SINGLE.
6. Perform the requested update or delete operation.
7. Retrieve the available records from the database table.
8. Display the records using WRITE statements.

## 4. Data Declaration

The program uses the following ABAP data objects:

- `WA_PO`: Work area for an individual purchase information record.
- `IT_PO`: Internal table for storing purchase information records.
- `P_PO`: Selection parameter for the purchase order number.
- `P_UPD`: Checkbox for the update operation.
- `P_DEL`: Checkbox for the delete operation.

## 5. Database Operations

### SELECT SINGLE

Used to retrieve a specific purchase order record from `ZPURCHASE_INFO`.

### UPDATE

Used to increase the selected purchase order amount by 1,000.

### DELETE

Used to delete the selected purchase order record.

### SELECT

Used to retrieve the available purchase information records into an internal table.

## 6. Output Processing

The program uses:

- `LOOP AT` to process internal table records.
- `WRITE` statements to display purchase information.
- `SY-SUBRC` to check the result of database retrieval.

## 7. Validation

The program includes basic validation:

- Prevents simultaneous selection of Update and Delete.
- Checks whether the entered purchase order exists.
- Displays a message when the purchase order is not found.

## 8. Future Improvements

- Add detailed exception and error handling.
- Validate purchase order and item-level keys.
- Add transaction-safe database updates.
- Implement an ALV-based output.
- Improve input validation.
- Add comprehensive test cases.

## 9. Related Objects

- Custom Database Table: `ZPURCHASE_INFO`
- ABAP Report: `ZPO_PROGRAM`
- Development Environment: SAP GUI and ABAP Dictionary
