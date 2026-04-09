# 🚀 PlatinumRx Data Analyst Assignment

![SQL](https://img.shields.io/badge/SQL-Advanced-blue) ![Python](https://img.shields.io/badge/Python-3.x-yellow) ![Excel](https://img.shields.io/badge/Excel-Data_Analysis-green)

A comprehensive and scalable solution to the PlatinumRx Data Analyst technical assessment. This repository showcases my proficiency in relational database queries, advanced spreadsheeting, and programmatic problem solving.

***

## 📋 Table of Contents
1. [Project Overview](#-project-overview)
2. [Folder Structure](#-folder-structure)
3. [Phase 1: SQL Analytics](#-phase-1-sql-analytics)
4. [Phase 2: Spreadsheet Mastery](#-phase-2-spreadsheet-mastery)
5. [Phase 3: Python Programming](#-phase-3-python-programming)

***

## 🎯 Project Overview
This project successfully satisfies the 3 core criteria set forth in the case study:
- **Relational Data Extraction:** Designing schemas and writing complex window aggregate queries.
- **Workflow Automation:** Resolving mismatched ticket and feedback timestamps using exact lookup matching.
- **Programmatic Logic:** Solving time conversion and raw string deduplication efficiently using native constraints.

***

## 📂 Folder Structure

```text
PlatinumRx_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql        # Valid standard ANSI SQL mocking DDL/DML for Hotel
│   ├── 02_Hotel_Queries.sql             # SQL Solutions for Part A
│   ├── 03_Clinic_Schema_Setup.sql       # Schema rules & DML for Clinic
│   └── 04_Clinic_Queries.sql            # SQL Solutions for Part B
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx             # Complete resolution metrics mapped via Excel methodologies
│
├── Python/
│   ├── 01_Time_Converter.py             # Flawless integer minute to 'Hrs Mins' formatting
│   ├── 02_Remove_Duplicates.py          # O(N) strict iteration approach for string deduplication
│   └── generate_excel.py                # Setup utility 
│
└── README.md                            # Documentation
```

***

## 📊 Phase 1: SQL Analytics
The SQL queries were crafted to be highly readable and performant. 
* **Database Agnostic:** Standard `DATETIME` formats were used ensuring the logic functions identically across Postgres, MySQL, and SQL Server.
* **Readable Pipelines:** Used **Common Table Expressions (CTEs)** extensively to establish structured step-by-step data transformations.
* **Window Functions:** Handled the "top 10", "most/least", and "nth highest" challenges seamlessly using `RANK()` and `DENSE_RANK()` over discrete partitions to isolate exact ranking targets without dropping tied values.

## 📈 Phase 2: Spreadsheet Mastery (`Ticket_Analysis.xlsx`)
* **Dynamic VLOOKUP Engineering:** When tasked with referencing `created_at` from a reverse-mapped key (`cms_id`) which sat to the right of the target column, I engineered a highly reliable `=INDEX(..., MATCH(...))` array string formula, demonstrating advanced spreadsheet architecture.
* **DateTime Constraints:** Filtered "same day" tickets by comparing integer equivalents of floating datetime representations (`=INT(start)=INT(end)`). Extracted "same hour" overlap seamlessly via logical constraints `=AND(INT(start)=INT(end), HOUR(start)=HOUR(end))`.

## 🐍 Phase 3: Python Programming
* **Zero Dependencies:** All logic guarantees optimal execution using native, built-in Python rules—no bloated library imports.
* **Safe Time Handling:** By applying simple modulo `%` and floor division `//`, the script accurately captures remainders, perfectly formatting strings like `1 hr 50 minutes` while dodging complex edge cases where minutes fall perfectly on chunks of 60.
* **Deduplication:** Processed array deduplication using a discrete `for` loop *as strictly requested*, preventing typical `set()` casting which completely scrambles the original string's chronological character order.

***

### 👤 Final Thoughts
Code formulated, tested, and optimized for execution. I am highly motivated by data architecture challenges and thrilled at the prospect to deliver this level of programmatic impact at **PlatinumRx**.
