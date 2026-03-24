# Number Guessing Game 🎮

An interactive command-line game built with **Bash** that integrates with a **PostgreSQL** database to manage persistent user statistics and game history. This project is a core requirement for the freeCodeCamp *Relational Database* Certification.

## 🚀 Key Features

- **Data Persistence:** Tracks player history, including total games played and personal bests (minimum guesses).
- **Robust Validation:** Uses Regular Expressions (Regex) to handle non-integer inputs without breaking the game flow.
- **Dynamic User Logic:** Automatically detects if a user is new or returning, providing tailored greeting messages.
- **SQL Integration:** Real-time database queries to fetch statistics and record every game session.

## 🛠️ Tech Stack

- **Language:** Bash (Shell Scripting)
- **Database:** PostgreSQL
- **Version Control:** Git (Feature-branch workflow)

## 📋 Prerequisites

To run this project locally, you will need:
1. **PostgreSQL** installed and running.
2. A **Unix-like terminal** (Linux, macOS, or WSL).

## ⚙️ Database Setup

Before running the script, you must rebuild the database using the provided SQL dump:

1. Log into your terminal and create the database:
   ```bash
   psql --username=postgres -c "CREATE DATABASE number_guess;"
