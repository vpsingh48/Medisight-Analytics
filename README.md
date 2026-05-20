# MediSight Analytics 🏥

**End-to-end Healthcare Analytics Dashboard**

An end-to-end data analytics project built on a 55,000+ patient healthcare dataset, covering the complete analytics pipeline from raw data to interactive dashboard.

---

## 🛠️ Tools & Technologies
- **Excel** — Data exploration, Pivot Tables, calculated columns (Age Group, Length of Stay)
- **MySQL** — Data storage, SQL queries, data cleaning (Name standardization)
- **Python** — EDA, visualizations using Pandas, Matplotlib, Seaborn
- **Power BI** — Interactive dashboard with DAX measures and KPI cards

---

## 📊 Project Phases

### Phase 1 — Excel
- Loaded 55,000+ patient records
- Created calculated columns: Age Group, Length of Stay
- Built 4 Pivot Tables with charts
- Designed Excel Dashboard

### Phase 2 — MySQL
- Imported cleaned dataset into MySQL
- Wrote 10 SQL queries for business insights
- Cleaned Name column using CONCAT + SUBSTRING functions

### Phase 3 — Python
- Connected MySQL to Jupyter Notebook via SQLAlchemy
- Performed EDA — distributions, correlations, trends
- Built 5 visualizations: Countplot, Boxplot, Heatmap, Barplots

### Phase 4 — Power BI
- Built interactive dashboard with dark theme
- Created DAX measures: MoM Revenue, Growth Label, Top Condition, Top Doctor
- Added slicers for Year, Month, Gender filtering

---

## 📈 Key Insights
- Arthritis is the most common medical condition
- Minor age group has the highest average billing
- Emergency admissions have the longest length of stay
- Revenue shows consistent monthly trends across 2019-2024

---

## 📁 Files
| File | Description |
|------|-------------|
| `Medisight_Analytics.csv` | Cleaned dataset |
| `MediSight.sql` | SQL queries |
| `Medi_Sight.ipynb` | Python EDA notebook |
| `MediSight.pbix` | Power BI dashboard |

---

## 🔗 Author
**Vishwapratap Singh**  
B.Tech Computer Science | AKTU, Ghaziabad  
[GitHub](https://github.com/vpsingh48)
