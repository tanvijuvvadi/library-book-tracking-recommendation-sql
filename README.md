# 📚 Library Book Tracking & Recommendation System (SQL Project)

## 🚀 Project Overview
This project is a real-world SQL-based system designed to manage library operations, track user borrowing activity, and generate book recommendations based on user behavior.

It simulates how modern digital platforms analyze reading patterns to improve user engagement and personalize content.


## 🎯 Objectives
- Manage books, authors, categories, and members
- Track borrowing and return activity
- Analyze user behavior and book popularity
- Build a basic recommendation system using SQL


## 🛠️ Tools & Technologies
- SQL (MySQL / PostgreSQL)
- Excel (for dataset creation)
- GitHub (for version control)



## 🏗️ Database Schema

### Tables Used:
- **Authors** – Stores author details
- **Categories** – Book genres
- **Books** – Book information
- **Members** – User details
- **Borrow_Records** – Tracks borrowing activity
- **Reviews** – Ratings and feedback

## 🔗 Relationships
- One Author → Many Books  
- One Category → Many Books  
- One Member → Many Borrow Records  
- One Book → Many Reviews  


## 📊 Key SQL Features Used
- Joins (INNER JOIN, LEFT JOIN)
- Aggregate Functions (COUNT, AVG)
- GROUP BY, HAVING
- Subqueries
- CASE Statements
- Date Functions


## 📈 Key Insights Generated

### 📚 Most Borrowed Books
Identifies high-demand books based on borrowing frequency.

### 👤 Most Active Members
Tracks users with the highest engagement.

### 📊 Category-wise Popularity
Analyzes which genres are most preferred.

### ⏳ Average Borrow Duration
Measures how long users keep books.

### ⚠️ Overdue Analysis
Identifies late returns and user behavior patterns.

### 📅 Monthly Borrowing Trend
Tracks borrowing activity over time.

### ⭐ Top Rated Books
Highlights books with highest user ratings.


## 🤖 Recommendation System Logic

### 1. Content-Based Filtering
- Recommends books from similar categories or authors

### 2. Popularity-Based Filtering
- Suggests most borrowed books

### 3. Rating-Based Filtering
- Recommends highly rated books

### 4. Collaborative Filtering
- Suggests books based on similar user behavior



