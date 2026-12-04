# ReelTime Rentals: Store & Catalogue Performance Analysis

## Project Overview
This project analyses the ReelTime DVD Rental database to understand how rental demand is distributed across movies, ratings, actors, customers and store locations.
The analysis was designed to help management understand customer behaviour, evaluate movie popularity, examine inventory distribution and compare the performance of two rental stores.
The project involved querying a relational database using SQL and presenting analytical findings through Power BI visualisations.

## Project Objectives
- Examine customer rental behaviour and spending patterns.
- Identify the most frequently rented movies.
- Analyse rental activity across movie rating categories.
- Investigate actor appearances across the movie catalogue.
- Evaluate inventory distribution between Store 1 and Store 2.
- Compare reported store revenue.
- Provide data-driven recommendations for improving inventory management and customer retention.

## Tools & Technologies
- **PostgreSQL:** Relational database querying and analysis.
- **SQL:** Data extraction, filtering, aggregation and analytical queries.
- **Power BI:** Data visualisation.
- - **PowerPoint:** presentation of analytical findings.

## Data Validation
The database was examined across 15 tables.
Validation checks covered:
- Missing or NULL values.
- Duplicate records.
- Empty spaces.
The report recorded no missing values, duplicate records or empty spaces in the validation checks performed.

## Analytical Questions & Key Findings
The project addressed 17 analytical questions across customer behaviour, movie performance, actors, stores and inventory.

### Theme A: Customer Analysis

**1. Customers sharing the same address**
The analysis identified no customers sharing the same address.

**2. Customer with the highest total payments**
Eleanor Hunt (Customer ID 148) was identified as the highest-spending customer, with total payments of **$211.55**.

**3. Customers who have not rented any movies**
All 599 customers had participated in movie rentals.
- Customers with rental activity: 599
- Customers without rental activity: 0
- Customer participation rate: 100%

### Theme B: Movie Analysis

**4. Most rented movie**
Bucket Brotherhood (Film ID 103) was the most rented movie, recording **34 rentals**.

**5. Movies that have been rented**
The report recorded 958 movie titles associated with rental activity, representing **95.8%** of the 1,000-title catalogue.

**6. Movies that have never been rented**
The report identified 42 titles with zero inventory in both stores, representing **4.2%** of the catalogue.

**7. Each movie and the number of times rented**
The analysis examined rental frequency across the movie catalogue to identify high-demand and low-demand titles.

### Theme C: Movie Ratings

**8. Rental activity for PG-rated movies**
- Total PG-rated movies: 194
- PG-rated movies with rental activity: 183
- PG-rated movies without recorded rental activity: 11
- Rental activity coverage: 94.33%
Calculation:
183 / 194 × 100 = 94.33%

**9. Number of rentals under each rating**

| Movie Rating | Rental Count | Share of Reported Rentals |
|---|---:|---:|
| PG-13 | 3,585 | 22.35% |
| NC-17 | 3,293 | 20.52% |
| PG | 3,212 | 20.02% |
| R | 3,181 | 19.83% |
| G | 2,773 | 17.28% |
PG-13 movies recorded the highest rental activity, while G-rated movies recorded the lowest.

### Theme D: Actor Analysis

**10. Actors and the number of movies they appeared in**
The database contained 200 actors. The report's initial results identified Susan Davis with 54 movie appearances and Gina DeGeneres with 42.

**11. Actors who appeared in more than 20 films**
- Total actors analysed: 200
- Actors appearing in more than 20 films: 181
- Percentage: 90.5%
Calculation:
181 / 200 × 100 = 90.5%

### Theme E: Stores and Inventory

**12. Movies offered in Store 1 but not Store 2**
Store 1 had 196 movie titles that were not available in Store 2.

**13. Movies offered in either Store 1 or Store 2**
A total of 958 unique movie titles were identified across the two stores.

**14. Movies available in both stores**
A total of 563 movie titles were available in both stores, representing 56.3% of the 1,000-title catalogue.

**15. Most rented movie in Store 1**
Love Suicides was the most rented movie in Store 1, recording 20 rentals.

**16. Movies not offered in either store**
The analysis identified 42 titles with zero inventory across both stores, representing 4.2% of the catalogue.

**17. Reported performance of both stores**

| Store | Reported Revenue |
|---|---:|
| Store 1 | $30,252 |
| Store 2 | $31,059 |
The report described the stores as generating similar revenue.

## Key Business Recommendations
Based on the findings, the following recommendations were proposed:

**1. Customer Retention**
- Introduce loyalty programmes and reward schemes.
- Recognise high-value customers.
- Encourage repeat rentals through targeted promotions.

**2. Movie Rental Performance**
- Monitor frequently rented titles.
- Use rental patterns to guide inventory decisions.
- Investigate titles without rental records before making acquisition decisions.

**3. Inventory Management**
- Improve inventory monitoring across both stores.
- Consider transferring selected titles between locations based on demand.
- Monitor titles available in only one store.

**4. Movie Ratings and Customer Preferences**
- Consider rental preferences when planning promotions.
- Prioritise the availability of popular rating categories.
- Maintain a diverse movie collection.

**5. Actor Popularity**
- Consider actor-based movie recommendations.
- Use popular actors in promotional campaigns.
- Encourage customers to explore other movies featuring familiar actors.

**6. Store-Level Performance**
- Monitor rental performance at individual store locations.
- Use local rental patterns to guide promotional activities and inventory allocation.

## Project Deliverables
- SQL-based database analysis.
- Power BI dashboard and visualisations.
- Project report documenting findings and recommendations.

## Files
- `DVD RENTAL REPORT.pdf` – Detailed project report.
- `DVD RENTALS VISUAL.pbix` – Power BI dashboard.

## Conclusion
This project demonstrated how SQL, Power BI and power point can be applied to rental business data to investigate customer behavior, movie popularity, inventory distribution and store performance.
The analysis addressed 17 business questions and translated the findings into practical recommendations for customer retention, inventory optimisation and data-driven operational decisions.

---
**Project Category:** Business Data Analytics  
**Database:** DVD Rental Database  
**Tools:** PostgreSQL, SQL and Power BI, Powerpoint
**Project Status:** Completed  
**Author:** Yakubu Hillary

## Data Interpretation Notes
Some descriptions in the original report use different wording for the 42 titles with zero inventory and the 958 titles available across the stores. These figures are presented according to the report's stated results rather than treated as proof of customer demand for unavailable titles.
The report also contains distinct actor-ranking statements in its analytical section and summary. Both original results have therefore been retained without presenting one as a reconciled final ranking.
