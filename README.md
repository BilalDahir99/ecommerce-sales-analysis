# E-commerce Sales Analysis (Olist, Brazil)

SQL and Python analysis of ~100k real orders from [Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), a Brazilian marketplace (2016–2018). The goal: find what drives revenue and customer satisfaction, and turn the findings into business recommendations.

> 🚧 Work in progress: SQL analysis, EDA and customer segmentation done; interactive dashboard next.

## Key finding: late deliveries destroy customer satisfaction

![Average review score by delivery timing](reports/figures/reviews_by_delivery_timing.png)

Orders that arrive on time or early score **4.2–4.3★**. Just **4–7 days late, the score falls to 2.3★ and 61% of reviews are bad** (1–2★). The very early orders gain almost nothing over the ones that arrive just on time, so customers judge against the promise, not the speed. The biggest satisfaction lever is **preventing delays of more than 3 days**.

## All findings

| Question | Finding |
|----------|---------|
| How fast is the business growing? | Orders **+140%** year over year (Jan–Aug 2017 vs 2018), but growth **flattened in 2018** at ~6–7k orders/month. |
| Do customers come back? | Only **2.1%** of 93k customers came back on a later day (3.0% if same-day split orders are counted), so retention is the main growth opportunity. |
| What does a typical order look like? | Median **R$87**; strongly right-skewed (mean R$137, max R$13,440). |
| Top categories by revenue | Top 10 of 73 categories = **63%** of revenue. Health & beauty (R$1.23M), watches & gifts (R$1.17M), bed/bath/table (R$1.02M). |
| How reliable is delivery? | Median 10 days; 8.1% late. São Paulo: 7 days, 5.9% late. North/northeast states: 18–21 days, up to 20% late. |
| Where are the customers? | São Paulo state makes up **38%** of revenue; shipping costs 14% of the item price in SP vs ~18–20% elsewhere. |
| How do customers pay? | Credit card 74% of payments; **67% of card payments use installments**. |
| When do customers buy? | Mostly 10:00–22:00 on weekdays, with the peak on Monday/Tuesday afternoons; weekends are quieter. |

![Monthly orders and revenue](reports/figures/monthly_orders_revenue.png)

Full analysis with code: [notebooks/01_eda.ipynb](notebooks/01_eda.ipynb)

## Customer segmentation: who to retain

![RFM segments](reports/figures/rfm_segments.png)

- **Retention is structurally low:** about 0.5% of each monthly cohort orders again in the next month, with no seasonal pattern ([cohort heatmap](reports/figures/cohort_retention.png)).
- **First impressions are linked to returning:** customers whose first order arrived late come back at **1.55% vs 2.13%** (chi-square p = 0.0008), and 5★ first orders return 36% more often than 1★. *Correlation, not proven causation (region is a confounder).*
- **RFM segmentation** (with recency and monetary quintiles, plus a repeat flag, because 97% of customers have one order) shows that **two segments of one-time big spenders hold ~59% of revenue**. Converting just 5% of the *New high-value* segment would grow the repeat-customer base by ~37%.

Full analysis and per-segment action plan: [notebooks/02_customer_segmentation.ipynb](notebooks/02_customer_segmentation.ipynb)

## Tech stack
Python · pandas · SQLite · SQL (CTEs, joins, window functions) · matplotlib · SciPy (statistical tests)

## How to run
```bash
python -m venv .venv
.venv\Scripts\activate          # Windows  (Linux/Mac: source .venv/bin/activate)
pip install -r requirements.txt

python src/download_data.py     # download dataset from Kaggle
python src/build_database.py    # load CSVs into data/olist.db
python src/run_queries.py       # run all SQL business questions
jupyter notebook notebooks/   # 01_eda, then 02_customer_segmentation
```

## Project structure
```
├── data/raw/          # CSV files (downloaded, not in git)
├── notebooks/         # Exploratory analysis
├── reports/figures/   # Charts
├── sql/               # Business questions answered in SQL
└── src/               # Download, database, query scripts + chart style
```

## Roadmap
- [x] Data download and SQLite database
- [x] SQL analysis: revenue, categories, delivery, retention, geography
- [x] EDA notebook with visualizations
- [x] Cohort / RFM customer segmentation
- [ ] Interactive dashboard (Streamlit)
- [ ] Business recommendations summary
