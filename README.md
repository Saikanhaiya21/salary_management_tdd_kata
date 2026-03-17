# Salary Management Kata

A Ruby on Rails API for managing employees and calculating salaries with country-based deductions.

---

## 🚀 Features

- Employee CRUD operations
- Salary calculation based on country-specific tax rules
- Salary metrics by:
  - Country (min, max, average)
  - Job title (average)
- SQLite database
- Fully tested using RSpec (TDD approach)

---

## 🛠 Tech Stack

- Ruby on Rails (API mode)
- SQLite
- RSpec
- FactoryBot

---

## 📦 Setup Instructions

### Clone the repository

```bash
git clone https://github.com/incubyte-hiring/incubyte-sm-kata-Saikanhaiya21.git
cd incubyte-sm-kata-Saikanhaiya21

```

### Install dependencies
```bash
bundle install
```

### Setup database
```bash
rails db:create db:migrate
```

### Run the server
```bash
rails s
```

### Run Tests
```bash
bundle exec rspec
```




