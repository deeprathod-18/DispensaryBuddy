# 🏥 Hospital Appointment & Prescription Analysis

## 📌 Project Overview

This project analyzes dispensary appointment data to uncover patterns in patient behavior, doctor workload, medicine usage, and revenue generation. It uses SQL for data modeling and querying, and Python for exploratory data analysis (EDA) and visualization.

The goal is to derive actionable insights such as peak appointment hours, no-show trends, and inventory requirements.

---

## 📊 Dataset

* Source: Kaggle – Medical Appointment No Shows Dataset
https://github.com/abhirup-ghosh/medical-appointment-no-shows

* Includes:

  * Patients data
  * Appointments data
  * Doctors data
  * Medicines data
  * Prescriptions data (generated)

---

## 🛠 Tech Stack

* **Database:** MySQL
* **Language:** Python
* **Libraries:** Pandas, Matplotlib
* **Tools:** Jupyter Notebook, VS Code, MySQL Workbench

---

## ⚙️ Steps Performed

### 1. Data Collection & Cleaning

* Imported dataset from Kaggle
* Cleaned missing and inconsistent values
* Structured data into CSV format

### 2. Database Design

* Created relational schema:

  * Patients
  * Doctors
  * Appointments
  * Medicines
  * Prescriptions
* Established foreign key relationships

### 3. Data Population

* Inserted realistic data into tables
* Simulated prescriptions with multiple medicines per appointment

### 4. Exploratory Data Analysis (EDA)

* Analyzed:

  * Peak appointment hours
  * Doctor workload
  * Most prescribed medicines
  * Revenue generation
  * No-show trends
* Visualized results using Python

---

## 📈 Key Insights

* 📌 Peak appointment hours occur during morning and early evening
* 📌 No-show rate indicates significant patient drop-off
* 📌 Certain medicines are consistently high in demand
* 📌 Some medicines are frequently low in stock, indicating supply gaps
* 📌 Doctor workload is unevenly distributed
* 📌 Revenue is driven by a small subset of frequently prescribed medicines

---

## 📌 Conclusion

This project demonstrates end-to-end data analysis workflow including data cleaning, relational modeling, SQL querying, and visualization to derive meaningful healthcare insights.
