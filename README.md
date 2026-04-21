# 🚀 Fraud Detection ETL Pipeline

## 📊 Project Overview
This project is an end-to-end ETL pipeline designed to detect fraudulent banking transactions using SQL Server and Informatica PowerCenter.

It applies business rules to classify transactions into risk levels and detect suspicious behavior.

---

## 🧠 Problem Statement
Financial institutions face increasing fraudulent transactions.  
This project builds a scalable ETL system to:
- Detect suspicious transactions
- Assign risk scores
- Classify transactions into risk levels (HIGH / MEDIUM / LOW)

---

## 🏗️ Architecture
Source Data → Staging Layer → ETL Processing (Informatica) → Fact Table → Analytics Layer

---

## ⚙️ Tech Stack
- SQL Server
- Informatica PowerCenter
- Data Warehousing Concepts
- ETL Pipeline Design

---

## 🔄 ETL Workflow

### 1. Source Layer
- Transaction data from CSV / Database

### 2. Staging Layer
- Raw data loaded without transformations

### 3. ETL Layer (Informatica)
- Data cleaning
- Business rule implementation
- Fraud detection logic

### 4. Target Layer
- fact_transaction table enriched with:
  - risk_score
  - is_suspicious
  - Risk_Level

---

## 📊 Business Rules

### risk_score
- High transaction amount → high risk score

### is_suspicious
- Flag abnormal or high-value transactions

### Risk_Level
- HIGH / MEDIUM / LOW classification based on risk_score

---

## 🧾 Sample Output

| TransactionAmount | risk_score | is_suspicious | Risk_Level |
|------------------|------------|---------------|------------|
| 15000            | 70         | 1             | HIGH       |
| 800              | 10         | 0             | LOW        |
| 5000             | 40         | 1             | MEDIUM     |

---

## 📁 Project Structure
