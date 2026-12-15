# Sample Data

This folder contains the sample transaction dataset used in the AWS Serverless ETL Pipeline project.

## Dataset Details

- **File:** `sampleData.csv`
- **Records:** 100 transactions
- **Format:** CSV (Comma-Separated Values)
- **Data Type:** Synthetic transaction data
- **Date Range:** January 2025 – December 2026
- **Currency:** INR

## Columns

| Column | Description |
|---|---|
| TransactionID | Unique transaction identifier |
| TransactionDate | Date of the transaction |
| CustomerID | Customer identifier |
| ProductName | Name of the purchased product |
| Category | Product category |
| Quantity | Number of items purchased |
| UnitPrice | Price per item |
| TotalAmount | Total transaction amount |
| PaymentMethod | Payment method used |
| Region | Customer's region |

## Usage

The dataset is intended for demonstrating:

- Amazon S3 data storage.
- AWS Glue crawler and schema discovery.
- AWS Glue Data Catalog integration.
- Amazon Athena SQL queries and analysis.

**Note:** The dataset contains synthetic sample records and is intended for educational and demonstration purposes.