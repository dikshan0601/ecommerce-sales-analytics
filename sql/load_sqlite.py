"""Load the cleaned CSV into SQLite, then run every query in ecommerce_analysis.sql.
Run from the project root:  python sql/load_sqlite.py
"""
import sqlite3
import pandas as pd

con = sqlite3.connect('sql/ecommerce.db')
pd.read_csv('data/cleaned/ecommerce_orders.csv').to_sql('stg_orders', con, if_exists='replace', index=False)
script = open('sql/ecommerce_analysis.sql', encoding='utf-8').read()
model, queries = script.split('-- QUERIES')
con.executescript(model)
for block in queries.split(';'):
    if 'SELECT' in block:
        title = next((l for l in block.splitlines() if l.startswith('-- Q')), '')
        print('\n' + title)
        print(pd.read_sql(block, con).head(8).to_string(index=False))
con.commit()
con.close()
