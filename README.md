# Video Game Sales & Engagement Analysis (SQL + Python + Power BI)

1. Project Overview
This project analyzes video game sales and user engagement data to uncover patterns between player behavior and actual market performance. By combining multiple datasets and tools, the project provides insights into how engagement metrics (plays, Wishlist, backlog) relate to game sales across different regions.

---

2. Objective
To answer key business questions:
- Do highly engaged games generate higher sales?
- Which platforms and regions dominate the gaming market?
- How do user interest metrics translate into revenue?

---

3. Project Workflow
This project follows an end-to-end data pipeline:

a. Data Collection
   - `games.csv` (engagement data)
   - `vgsales.csv` (sales data)

b. Data Cleaning & Preprocessing (Python)
   - Handled missing values
   - Converted formats (K/M → numeric)
   - Extracted year from release date
   - Cleaned and standardized columns

c. Database Operations (SQL)
   - Created structured tables
   - Merged datasets
   - Performed joins and aggregations

d. Data Visualization (Power BI)
   - Built interactive dashboard
   - Created visual insights for analysis

---

4. Tools & Technologies
- Python (Pandas) – Data cleaning & preprocessing  
- SQL – Data transformation & merging  
- Power BI – Dashboard & visualization  

---

5. Dashboard Features
- Sales trends over time  
- Platform-wise performance  
- Region-wise sales distribution  
- Engagement vs Sales comparison  
- Wishlist, Plays, Backlogs vs Revenue analysis  

---

6. Key Insights
- High engagement (Wishlist/plays) does not always guarantee high sales  
- Some platforms consistently outperform others in revenue generation  
- Regional sales vary significantly, with certain regions dominating global sales  
- Games with moderate engagement sometimes outperform highly hyped games  

---

7. Business Insights
- Helps game developers understand what drives actual revenue  
- Useful for marketing teams to target high-performing regions  
- Assists in identifying overhyped vs truly successful games  
- Supports better decision-making for game launches  

---

8. How to Run the Project

# Python
```bash
pip install pandas
python video_game.py
