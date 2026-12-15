# AWS Serverless ETL Pipeline

A minor project demonstrating a serverless data workflow using **Amazon S3, AWS Glue, AWS IAM, and Amazon Athena**.

This project demonstrates how to store CSV data in Amazon S3, discover its schema using AWS Glue Crawlers, manage metadata through the AWS Glue Data Catalog, and analyze the data using SQL queries in Amazon Athena.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Project Objectives](#project-objectives)
- [Architecture](#architecture)
- [AWS Services Used](#aws-services-used)
- [Data Processing Workflow](#data-processing-workflow)
- [Project Structure](#project-structure)
- [AWS Configuration](#aws-configuration)
- [Implementation Screenshots](#implementation-screenshots)
- [SQL Queries](#sql-queries)
- [Sample Dataset](#sample-dataset)
- [Key Learnings](#key-learnings)
- [Future Improvements](#future-improvements)
- [Security Considerations](#security-considerations)
- [Project Information](#project-information)

---

## Project Overview

The AWS Serverless ETL Pipeline demonstrates how multiple AWS-managed services can work together to build a cloud-based data processing workflow.

The project uses Amazon S3 as the data storage layer, AWS Glue to discover and catalog the dataset, and Amazon Athena to execute SQL queries directly against the data stored in S3.

The workflow involves uploading a CSV dataset to S3, configuring IAM permissions, discovering the dataset schema using a Glue Crawler, registering metadata in the Glue Data Catalog, and querying the cataloged data using Athena.

### Implementation Status

The repository includes evidence of:

- IAM configuration.
- Amazon S3 data storage.
- Successful AWS Glue Crawler execution.
- Glue Data Catalog database and table.
- Successful Amazon Athena query execution.

**Note:** AWS Glue ETL Jobs are mentioned in the original project notes as the transformation component. However, a completed ETL job execution or job script was not included in the available project materials. Therefore, transformation is documented as a future implementation rather than a verified completed step.

---

## Project Objectives

- Understand serverless data processing using AWS.
- Store structured datasets in Amazon S3.
- Configure IAM roles and permissions for AWS services.
- Discover CSV schemas using AWS Glue Crawlers.
- Manage dataset metadata using AWS Glue Data Catalog.
- Execute SQL queries on S3 data using Amazon Athena.
- Understand how multiple AWS services integrate into a data workflow.

---

## Architecture

The following diagram illustrates the data processing architecture.

![AWS Serverless ETL Architecture](architecture/aws-architecture.png)

### Architecture Workflow

```text
                  Source CSV Dataset
                         |
                         v
                   Amazon S3
                   Input Bucket
                         |
                         v
                  AWS Glue Crawler
                         |
                         v
                 Glue Data Catalog
                  Database / Table
                         |
                         v
                   Amazon Athena
                    SQL Queries
                         |
                         v
                    Query Results
```

**AWS IAM** provides the required permissions for the services involved in the workflow.

---

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon S3 | Stores the source CSV dataset. |
| AWS IAM | Manages access permissions and service roles. |
| AWS Glue Crawler | Automatically discovers the dataset schema. |
| AWS Glue Data Catalog | Stores database, table, and schema metadata. |
| Amazon Athena | Executes SQL queries directly against data stored in S3. |
| AWS Glue ETL Jobs | Planned for data cleaning and transformation. |

---

## Data Processing Workflow

### Step 1: AWS IAM – Identity and Access Management

- Configure the required IAM role.
- Assign appropriate permissions to AWS services.
- Allow the services to access the required resources.

IAM helps manage secure access to AWS resources.

### Step 2: Amazon S3 – Data Storage

- Create an S3 bucket.
- Upload the source CSV dataset.
- Configure the bucket as the input data location.

**Bucket name:** `inputbuckker`

### Step 3: AWS Glue Crawler – Schema Discovery

- Create an AWS Glue Crawler.
- Configure Amazon S3 as the data source.
- Select the appropriate IAM role.
- Configure the target Glue database.
- Run the crawler.

**Crawler name:** `gluecrawler`

The crawler scans the dataset and automatically discovers its schema.

### Step 4: AWS Glue Data Catalog – Metadata Management

The Glue Crawler registers the discovered schema in the AWS Glue Data Catalog.

The catalog maintains:

- Database information.
- Table names.
- Column names.
- Data types.
- Dataset location.
- Storage format information.

### Step 5: Amazon Athena – SQL Analytics

Amazon Athena allows users to execute SQL queries against the cataloged dataset stored in Amazon S3.

Example operations include:

- Retrieving records.
- Filtering data.
- Counting records.
- Aggregating values.
- Grouping records.
- Analyzing datasets using SQL.

---

## Project Structure

```text
AWS-Serverless-ETL-Pipeline/
│
├── README.md
│
├── architecture/
│   └── aws-architecture.png
│
├── sample-data/
│   └── README.md
│
├── screenshots/
│   ├── 01-Identity-and-access-management.webp
│   ├── 02-amazon s3.webp
│   ├── 03-glue-database.webp
│   ├── 04-glue-crawler.webp
│   └── 05-athena-query.webp
│
└── sql/
    └── queries.sql
```

---

## AWS Configuration

The following AWS resource details are documented in the project materials.

| Configuration | Value |
|---|---|
| Cloud Provider | Amazon Web Services |
| AWS Region | Asia Pacific (Singapore) |
| Region Code | `ap-southeast-1` |
| S3 Bucket | `inputbuckker` |
| Glue Crawler | `gluecrawler` |
| Glue Database | `testdb` |
| Glue Table | `testtable` |
| Query Service | Amazon Athena |

**Database verification:** The Glue database screenshot shows `testdb`, while the crawler screenshot shows `ganeshgluedb`. Verify whether these are separate databases or whether the crawler was previously configured with a different database.

---

## Implementation Screenshots

The following screenshots provide visual evidence of the AWS configuration and execution.

### 1. AWS IAM – Identity and Access Management

**File:** `screenshots/01-Identity-and-access-management.webp`

Shows:

- IAM configuration.
- AWS identity and access management.
- Permissions and role-related setup.

### 2. Amazon S3 – Data Storage

**File:** `screenshots/02-amazon s3.webp`

Shows:

- Amazon S3 bucket.
- Input data storage configuration.
- Source dataset storage location.

### 3. AWS Glue Data Catalog

**File:** `screenshots/03-glue-database.webp`

Shows:

- Glue database information.
- Database name: `testdb`.
- Table name: `testtable`.

### 4. AWS Glue Crawler

**File:** `screenshots/04-glue-crawler.webp`

Shows:

- Crawler name: `gluecrawler`.
- Completed crawler execution.
- Configured Glue database information.

### 5. Amazon Athena – SQL Query Execution

**File:** `screenshots/05-athena-query.webp`

Shows:

- Athena query editor.
- Executed SQL query.
- Successful query execution.
- 144 returned results.

---

## SQL Queries

Amazon Athena supports SQL-based analysis of the cataloged dataset.

The following are example queries. Update the database, table, and column names according to your actual dataset.

### Retrieve All Records

```sql
SELECT *
FROM testdb.testtable;
```

### Retrieve the First 10 Records

```sql
SELECT *
FROM testdb.testtable
LIMIT 10;
```

### Count Total Records

```sql
SELECT COUNT(*) AS total_records
FROM testdb.testtable;
```

For additional queries, refer to:

`sql/queries.sql`

---

## Sample Dataset

The project uses a CSV dataset as its source input.

**Expected filename:** `sampleData.csv`

Recommended location:

```text
sample-data/
└── sampleData.csv
```

The original CSV dataset was not included in the initial project materials.

Add the dataset only after verifying that you have permission to publish it and that it contains no personal, confidential, or sensitive information.

---

## Key Learnings

Through this project, I explored the following AWS concepts:

- Cloud-based data storage using Amazon S3.
- Serverless data processing architecture.
- Identity and access management using AWS IAM.
- Automatic schema discovery using AWS Glue Crawlers.
- Metadata management using AWS Glue Data Catalog.
- SQL-based data analysis using Amazon Athena.
- Integration of multiple AWS services in a cloud-based workflow.

---

## Future Improvements

The following enhancements can extend the project:

1. **AWS Glue ETL Jobs:** Implement data cleaning, validation, and transformation.
2. **Parquet Conversion:** Convert raw CSV files into optimized Parquet format.
3. **Workflow Automation:** Automate crawler and ETL job execution.
4. **Data Quality Checks:** Implement validation for missing values and duplicate records.
5. **Data Visualization:** Integrate Amazon QuickSight to build interactive dashboards.
6. **Monitoring:** Configure Amazon CloudWatch to monitor pipeline execution.

These are proposed enhancements and are not represented as completed implementations.

---

## Security Considerations

Before publishing this project on GitHub:

- Review screenshots for AWS account IDs and sensitive resource information.
- Never upload AWS access keys or secret keys.
- Never commit private credentials or `.env` files.
- Use IAM roles with appropriate least-privilege permissions.
- Verify that the sample dataset contains no confidential information.
- Confirm that you have permission to publish all project materials.

---

## Project Information

| Detail | Information |
|---|---|
| Project Name | AWS Serverless ETL Pipeline |
| Project Type | Minor Project |
| Domain | Cloud Computing |
| Cloud Platform | Amazon Web Services |
| AWS Region | Asia Pacific (Singapore) |
| Primary Services | Amazon S3, AWS Glue, AWS IAM, Amazon Athena |
| Data Format | CSV |
| Query Language | SQL |

---

## Project Summary

This project demonstrates how AWS-managed services can be integrated to create a serverless data workflow.

It provides practical exposure to cloud storage, identity and access management, automated schema discovery, metadata management, and SQL-based data analysis using Amazon Athena.

The project helped develop a better understanding of how cloud services can simplify data storage, discovery, and querying without requiring traditional server infrastructure.