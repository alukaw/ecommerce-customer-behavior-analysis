# E-commerce Customer Behavior Analysis: Mobile App vs Website

> **Status:** work in progress

## Business question

An online clothing retailer is deciding where to invest: its **mobile app** or its **website**.
**Which channel is more strongly associated with customers' yearly spending?**

## Data

- **Source:** [Ecommerce Customer Data](https://www.kaggle.com/datasets/iabdulw/ecommerce-customer-data) on Kaggle, license CC0 1.0 (public domain)
- **Important:** this is a synthetic teaching dataset, not real company data
- **Size:** 500 customers, 7 columns

| Column | Description |
|---|---|
| Email | Customer email (fictional) |
| Address | Customer address (fictional) |
| Avatar | Avatar color in the customer profile |
| Time on App | Average time spent on the mobile app, minutes |
| Time on Website | Average time spent on the website, minutes |
| Length of Membership | How long the customer has been a member, years |
| Yearly Amount Spent | Amount spent per year, USD |

### Data quality notes (found during inspection)

- The first column header contains a hidden tab character (`"\tEmail"`)
- The file uses Windows line endings (CRLF)
- Numeric values are rounded to 2 decimal places
- Line breaks inside addresses were removed, so street and city are merged (e.g. `835 Frank TunnelWrightmouth, MI 82180-9605`)
- Unlike some other versions of this dataset, this one has no `Avg. Session Length` column

## Tools

- **PostgreSQL 18 (pgAdmin 4):** data loading, customer segmentation, average spend and ARPU by segment
- **Python 3.14 (pandas, NumPy, SciPy, Matplotlib):** data checks, descriptive statistics, correlation and significance tests
- **Power BI Desktop (Power Query, DAX):** data preparation and dashboard

## Project structure

```
├── data/
│   ├── raw/            # original Kaggle file, never edited
│   └── processed/      # cleaned data for Power BI
├── sql/                # PostgreSQL scripts (run order: see "How to reproduce")
├── notebooks/          # Jupyter notebook with the Python analysis
├── powerbi/            # Power BI dashboard (.pbix)
├── images/             # charts and dashboard screenshots
├── requirements.txt
└── README.md
```

## How to reproduce

```bash
git clone https://github.com/alukaw/ecommerce-customer-behavior-analysis.git
cd ecommerce-customer-behavior-analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Analysis

_TBD_

## Results

_TBD: will be filled in with numbers from the actual analysis._

## Dashboard

_TBD_

## Recommendation

_TBD_

## Limitations

- The data is synthetic, so findings illustrate the method rather than a real business
- _More TBD_

## Author

Alua: [github.com/alukaw](https://github.com/alukaw)