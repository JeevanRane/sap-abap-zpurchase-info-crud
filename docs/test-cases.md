# Test Cases – ZPO_PROGRAM

## 1. Introduction

This document describes the test scenarios for the SAP ABAP report `ZPO_PROGRAM`, which manages purchase information using the custom database table `ZPURCHASE_INFO`.

These test cases are planned for execution in an SAP development environment.

## 2. Test Scenarios

### Test Case 1 – Update Purchase Order

**Input:**
- Enter an existing purchase order number.
- Select the Update checkbox.

**Expected Result:**
- The selected purchase order amount should increase by 1,000.
- A successful update message should be displayed.

### Test Case 2 – Delete Purchase Order

**Input:**
- Enter an existing purchase order number.
- Select the Delete checkbox.

**Expected Result:**
- The selected purchase order record should be deleted.
- A successful deletion message should be displayed.

### Test Case 3 – Invalid Purchase Order

**Input:**
- Enter a purchase order number that does not exist.

**Expected Result:**
- The report should display a purchase order not found message.

### Test Case 4 – Both Checkboxes Selected

**Input:**
- Enter a purchase order number.
- Select both Update and Delete checkboxes.

**Expected Result:**
- The report should display a validation error.

### Test Case 5 – Neither Checkbox Selected

**Input:**
- Enter an existing purchase order number.
- Leave both checkboxes unselected.

**Expected Result:**
- The report should request the user to select an operation.

### Test Case 6 – Blank Purchase Order

**Input:**
- Leave the purchase order number blank.
- Execute the report.

**Expected Result:**
- No update or delete operation should be performed.

## 3. Execution Status

The above scenarios are documented test cases. Actual execution results and screenshots will be added after testing in the SAP system.

## 4. Additional Validation

The report should also be reviewed for:
- Purchase orders containing multiple items.
- Correct database update and deletion scope.
- Data consistency after database operations.
- Handling of database errors.
