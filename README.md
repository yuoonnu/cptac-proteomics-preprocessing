# 🧬 CPTAC Multi-omics Data Preprocessing

This project builds a foundational data preprocessing pipeline to transform unstandardized, large-scale multi-omics data into a structured format optimized for Relational Database (RDB) integration and SQL-based biomarker discovery.

## 👤 Identity & Goals
- **Interest**: Computational Biology & Precision Medicine
- **Objective**: Bridging IT data architecture with biological domain knowledge to design an efficient multi-omics database. The ultimate goal is to facilitate the exploration of multi-omics data to discover meaningful biomarkers for targeted therapies.

## 🛠 Tech Stack
- **Language**: `R`
- **Core Skills**: RDB Logical Design, Data Normalization, Missing Value Imputation, Wide-to-Long Transformation, Multi-omics Data Handling

## 📂 Project Structure & Workflow

### 1. Data Acquisition 
* **Source**: Downloaded Breast Cancer clinical and proteomic quantification data from the CPTAC (Clinical Proteomic Tumor Analysis Consortium) via cBioPortal.
* **Target**: Focused on breast cancer, leveraging key clinical indicators (ER, PR, HER2, TNBC) essential for precision medicine and targeted therapy.

### 2. Clinical Data Normalization
* **Entity Separation**: Splitted a single, wide clinical dataset into two distinct tables (`Patient` and `Sample`) based on database normalization principles to eliminate data redundancy.
* **Primary Keys**: Assigned `PATIENT_ID` and `SAMPLE_ID` as unique identifiers.
* **Data Cleaning**: Imputed missing categorical variables with "Unknown" and numerical variables with the statistical mean to ensure data consistency.

### 3. Proteomic Data Transformation
* **Wide to Long Pivot**: Converted the wide-format protein expression matrix (where samples are columns) into a long-format.
* **Metadata Extraction**: Separated the protein expression values from the protein master information to optimize the database schema.

### 4. Database Schema Preparation (Output)
* Exported 4 highly structured, SQL-ready CSV files

## 💡 Key Experience
- **Bioinformatics Database Design**: Applied Relational Database concepts to complex biological data, defining clear entity-relationships between patients, samples, and protein expressions.
- **Agile Pipeline Management**: Structured a massive biomarker discovery project into manageable phases, successfully completing data normalization to pave the way for SQL Analysis & Machine Learning.

**Blog**: [밈뮴 블로그 링크](https://blog.naver.com/minng705/224236159194)
