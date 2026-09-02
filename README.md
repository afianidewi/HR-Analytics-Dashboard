# HR Analytics Dashboard

## Business Understanding

**Problem:**
The company manages a large workforce with more than **22,000 employee records** covering employment activity from **2002 to 2020**. With employees distributed across different departments, job roles, locations, age groups, genders, and racial backgrounds, HR teams need a structured way to understand workforce composition and employee movement.

Without an integrated HR analytics dashboard, it can be difficult to identify workforce patterns such as departments with high employee turnover, changes in headcount over time, differences in workforce demographics, and employee tenure across departments. These insights are important for supporting workforce planning, employee retention, diversity monitoring, and talent acquisition decisions.

**Objective:**
To build an interactive HR Analytics Dashboard that provides a comprehensive view of workforce demographics, employee distribution, tenure, turnover, and historical headcount trends. The analysis aims to help HR stakeholders identify workforce patterns and areas that may require further attention, particularly in employee retention, workforce diversity, and recruitment planning.

**Specific Questions:**

* What is the gender composition of the company's workforce?
* What is the race and ethnicity distribution of employees?
* How are employees distributed across different age groups?
* How many employees work at headquarters compared with remote locations?
* What is the average length of employment for terminated employees?
* How does gender distribution vary across departments?
* How are job titles distributed across the organization?
* Which departments have the highest employee termination rates?
* How are employees geographically distributed across cities and states?
* How has the company's employee headcount changed over time based on hiring and termination records?
* How does employee tenure vary across departments?

---

## Data Used

**Dataset:** HR employee data containing more than **22,000 records**, covering employment activity from **2002 to 2020**.

**Data Cleaning & Analysis:** MySQL Workbench <br>
**Data Visualization:** Power BI

The dataset contains employee-related information including demographics, department, job title, work location, hire date, termination date, and geographic information. These variables were used to analyze workforce composition, tenure, turnover, and employee growth over time.

---

## Result Summary of the Project

### Employee Overview

The workforce shows relatively stable employee retention, with an **average employment length of approximately 8 years** among terminated employees and an **overall termination rate of 13.1%**.

While the overall termination level does not indicate excessive workforce instability, differences between departments suggest that employee retention should be evaluated at a more granular level.

### Gender Distribution

The workforce is relatively balanced between male and female employees:

* **Male:** approximately 10.8K employees
* **Female:** approximately 9.9K employees
* **Non-Conforming:** approximately 0.6K employees

Although the overall workforce shows a relatively balanced gender composition, department-level analysis reveals different patterns. Engineering has stronger male representation, while departments such as Human Resources and Training show higher female representation.

### Age Distribution

The largest proportion of employees falls within the **36–46 age group**, followed by employees aged **25–35**.

The **18–24** and **55–64** age groups have the lowest representation. This indicates that the company's workforce is concentrated primarily among early-to-mid and mid-career employees, while younger entry-level and late-career employees represent smaller portions of the workforce.

### Department Turnover

Termination rates vary significantly across departments.

The departments with the highest observed termination rates include:

* **Auditing — 20%**
* **Legal — 15.72%**

These departments may require further investigation to understand whether turnover is associated with job characteristics, workload, career progression, management factors, or other organizational conditions.

### Race and Ethnicity Distribution

The largest racial group within the workforce is **White employees at approximately 6.1K**, followed by:

* **Two or More Races:** approximately 3.5K
* **Black or African American:** approximately 3.4K
* **Asian:** approximately 3.4K

The workforce therefore includes employees from multiple racial and ethnic backgrounds, although representation varies across groups.

### Geographic Distribution

Employee distribution is concentrated in several locations, with **Ohio having the largest employee population**, followed by **Pennsylvania and Wisconsin**.

This pattern indicates that a significant portion of the company's workforce is concentrated around several major operational locations.

### Employee Growth Over Time

Historical employee data shows a **positive workforce growth trend since approximately 2005**, with employee headcount generally increasing through 2020.

The pattern indicates continued workforce expansion over the observation period, as hiring activity generally exceeded employee terminations.

---

## Key Takeaways

**What I learned from this project:**

* Used **MySQL** to clean and prepare more than 22,000 employee records for workforce analysis.
* Transformed raw employee data into HR-focused metrics such as employee count, termination rate, and average employment length.
* Analyzed workforce demographics across multiple dimensions including gender, race, age group, department, job title, and geographic location.
* Compared termination rates across departments to identify areas with relatively higher employee turnover.
* Analyzed historical hiring and termination data to understand changes in employee headcount over time.
* Evaluated employee tenure across departments to understand workforce stability and retention patterns.
* Built an interactive **Power BI dashboard** to consolidate multiple HR metrics and workforce dimensions into a single analytical view.
* Learned that company-level HR metrics alone may hide important department-level differences, making segmented analysis important for workforce decision-making.

---

## Process

1. **Business Understanding:** Defined the main HR areas to investigate, including workforce demographics, employee distribution, turnover, tenure, and historical headcount trends.

2. **Data Understanding & Inspection:** Reviewed the HR dataset structure and identified relevant variables such as employee demographics, department, job title, location, hire date, and termination date.

3. **Data Cleaning with MySQL:** Checked data quality, standardized relevant fields, handled date-related transformations, and prepared the dataset for analysis.

4. **Data Transformation & Feature Preparation:** Prepared analytical variables required for the dashboard, including employee age groups, employment length, employee status, and other workforce-related classifications.

5. **Exploratory Data Analysis:** Investigated workforce composition across gender, race, age, department, job title, and geographic location, while also examining employee termination and tenure patterns.

6. **HR Metric Analysis:** Calculated and compared key HR indicators such as employee count, average employment length, termination rate, department-level turnover, and historical employee growth.

7. **Visualization & Dashboard Development:** Built the dashboard in Power BI using KPI cards and multiple visualizations to make workforce patterns easier to explore and understand.

8. **Validation:** Cross-checked calculated metrics and dashboard results against the cleaned dataset to ensure consistency between SQL analysis and Power BI visualizations.

---

## Business Recommendations

Based on the HR Analytics Dashboard, the following areas could be considered for further HR review:

1. **Investigate departments with higher termination rates** — Auditing and Legal show higher termination rates than other departments. HR should investigate possible drivers such as workload, career progression, compensation, management practices, or employee engagement before determining appropriate retention initiatives.

2. **Monitor workforce age composition** — The relatively low representation of employees aged 18–24 suggests an opportunity to evaluate entry-level recruitment, internship, or graduate hiring programs if developing younger talent is part of the company's workforce strategy.

3. **Evaluate department-level gender representation** — Although overall gender distribution is relatively balanced, several departments show stronger representation from a particular gender. HR can monitor these differences when reviewing recruitment pipelines and internal mobility.

4. **Develop department-specific retention strategies** — Employee turnover should not be evaluated only at the company level. Departments with higher termination rates may require different retention approaches compared with departments that already demonstrate stable tenure.

5. **Use historical headcount trends for workforce planning** — Since employee headcount has generally increased over time, HR can use historical hiring and termination trends as supporting information when planning future recruitment capacity and workforce requirements.

6. **Continue monitoring workforce diversity** — Differences in representation across race, age, gender, department, and location can be tracked over time to support more informed workforce and diversity planning.

---

## Summary

<img width="764" height="426" alt="HR Dashboard" src="https://github.com/user-attachments/assets/032f1521-5e01-43e4-ace9-814006e0b5b5" />

The HR Analytics Dashboard transforms more than **22,000 employee records** into a structured view of workforce demographics, employee distribution, turnover, tenure, and historical headcount trends.

The analysis shows a relatively balanced overall gender distribution and stable employee tenure, while also highlighting several areas that may require further investigation, particularly the higher termination rates in **Auditing and Legal**, differences in demographic representation across departments, and relatively low representation among younger employees.

Rather than treating these findings as direct explanations of employee behavior, the dashboard is designed to help HR stakeholders identify patterns that can guide deeper investigation and support more informed decisions in **employee retention, talent acquisition, workforce planning, and diversity monitoring**.
