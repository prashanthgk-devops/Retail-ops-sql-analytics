# Retail-ops-sql-analytics

Status: Building

MySQL retail operations analytics project built on a 9,994-row Superstore dataset covering core SQL querying, filtering, grouping, subqueries, and joins.

## What's Inside

- data/superstore.csv — 9,994-row retail orders dataset with region, category, sales, quantity, discount, and profit columns.

- sql/01_select_aliases_distinct.sql — SELECT, DISTINCT, arithmetic expressions, and column aliases.

- sql/02_where_and_logical_operators.sql — WHERE filtering with AND, OR, IN, NOT IN, and BETWEEN.

- sql/03_null_and_like_patterns.sql — 20 queries covering IS NULL, IS NOT NULL, LIKE wildcards, and NOT LIKE.

## How to Run:

- Import data/superstore.csv into MySQL as table superstore.

- Run any query file inside the sql/ folder using MySQL Workbench or the mysql CLI.

## Real Errors & Fixes:

- git push prompted for GitHub username and password after cloning over HTTPS — fixed by switching the remote URL to SSH with git remote set-url origin.

- CSV columns like Ship Mode and Sub-Category contain spaces and hyphens — wrapped those column names in MySQL backticks so queries run directly on the imported table without renaming.
# Retail-ops-sql-analytics
