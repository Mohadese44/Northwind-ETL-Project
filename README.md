# Mohi-SSIS-projects
SSIS ETL Project using SQL Server and Northwind
# SSIS Northwind ETL Project

## 📌 Project Overview

This project demonstrates ETL (Extract, Transform, Load) processes using SQL Server Integration Services (SSIS) and the Northwind sample database.

The main goal is to design and implement ETL workflows for loading Dimension and Fact tables into a Data Warehouse.

## 🛠️ Technologies Used

- Microsoft SQL Server 2022
- SQL Server Integration Services (SSIS)
- Visual Studio 2022
- SQL Server Data Tools (SSDT)
- T-SQL

## ⚙️ ETL Processes

### 1. Dimension Tables ETL

- Loading dimension tables into the Data Warehouse.
- Implementing Slowly Changing Dimensions (SCD).
- Managing historical changes in dimension attributes.
- Using Lookup transformations for data validation and key management.

### 2. Fact Tables ETL

**Full Load:**
- Initial loading of Fact tables from the source database.

**Incremental Load:**
- Implementing incremental data loading using SQL Server Change Tracking.
- Using `CHANGETABLE` to identify inserted, updated, and deleted records.
- Tracking synchronization versions to process only changed data.
- Reducing unnecessary data processing and improving ETL performance.

## 🗄️ Data Source

- Northwind Sample Database

## 🎯 Project Objectives

- Design and implement ETL workflows using SSIS.
- Understand Data Warehouse architecture.
- Work with Dimension and Fact tables.
- Implement Slowly Changing Dimensions (SCD).
- Implement incremental ETL using Change Tracking.
- Manage historical data changes.
- Apply practical Data Warehouse development concepts.

## 👩‍💻 Author

**Mohadeseh**
