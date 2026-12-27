# SAP ABAP – Purchase Information CRUD Report

## Project Overview

This project demonstrates the development of a custom SAP ABAP report for managing purchase information using a custom database table and Open SQL operations.

The application allows users to retrieve purchase information, update purchase order amounts, delete purchase order records, and display the available database records.

## Business Requirements

The main objectives of this project are:

- Create a custom database table named `ZPURCHASE_INFO`.
- Develop an ABAP report named `ZPO_PROGRAM`.
- Create a selection screen to enter a purchase order number.
- Provide Update and Delete checkboxes.
- Increase the selected purchase order amount by 1,000 when the Update option is selected.
- Delete the selected purchase order record when the Delete option is selected.
- Retrieve and display purchase information from the database table.

## Database Table Structure

The project uses a custom database table called `ZPURCHASE_INFO`.

The table contains the following fields:

- `MANDT` – Client
- `PURCHASE_ORDER` – Purchase Order Number
- `ITEM_NUMBER` – Item Number
- `AMOUNT` – Purchase Order Amount
- `CURRENCY` – Currency
- `VENDORE_NAME` – Vendor Name
- `VENDORE_LOCATION` – Vendor Location
- `VENDORE_ACTIVE` – Vendor Active Status

## Functionalities

### 1. Update Purchase Order

- Enter the purchase order number.
- Select the Update checkbox.
- Execute the report.
- The amount of the selected purchase order is increased by 1,000.

### 2. Delete Purchase Order

- Enter the purchase order number.
- Select the Delete checkbox.
- Execute the report.
- The selected purchase order record is deleted from the database.

### 3. Display Purchase Information

The report retrieves records from `ZPURCHASE_INFO` and displays the purchase information using ABAP WRITE statements.

## ABAP Concepts Used

- ABAP Dictionary and Custom Database Tables
- Selection Screens
- Parameters and Checkboxes
- Open SQL
- SELECT and SELECT SINGLE statements
- UPDATE and DELETE statements
- Internal Tables
- Work Areas
- LOOP AT
- SY-SUBRC

## Repository Structure

```text
sap-abap-zpurchase-info-crud/
│
├── README.md
│
└── src/
    └── reports/
        └── zpo_program.abap
```

## Project Progress

- [ ] ABAP report source code uploaded to GitHub.
- [ ] Database table documentation.
- [ ] Technical documentation.
- [ ] Test cases and execution screenshots.
- [ ] Code review and improvements.

## Learning Outcomes

Through this assignment, I gained practical experience in creating custom database tables, developing ABAP reports, performing database operations using Open SQL, and working with internal tables and selection screens.

## Disclaimer

This project is developed for learning and portfolio demonstration purposes. The source code should be reviewed and tested in an appropriate SAP environment before being used in a production system.
