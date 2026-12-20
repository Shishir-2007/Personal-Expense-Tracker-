# Personal Expense Tracker

**B.Tech II Year – Object Oriented Programming Through Java (PBL Project)**  
*Geethanjali College of Engineering and Technology (GCET)*  

---

## 📌 Project Overview

The **Personal Expense Tracker** is an everyday **digital money diary** for college students, individuals, and families to track income, record daily expenditures, manage **monthly savings with automatic carry-forward**, and view comprehensive financial analytics with dark, high-contrast visual indicators.

Built in **Core Java (JDK 17)** with a responsive **Java Swing GUI** and permanent local persistence via **Java Object Serialization**, adhering strictly to the university syllabus without external framework bloat.

---

## 🚀 How to Launch the Application (Single Command)

In your terminal or PowerShell, run:

```cmd
.\run.bat
```

*(Or double-click [`run.bat`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/run.bat) or [`PersonalExpenseTracker.jar`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/PersonalExpenseTracker.jar) directly in Windows File Explorer).*

---

## 🗂️ Complete Project Folder Structure

```text
PersonalExpenseTracker/
│
├── src/
│   ├── model/
│   │   ├── Transaction.java              # Abstract base class for financial records
│   │   ├── Income.java                   # Concrete subclass representing money received
│   │   ├── Expense.java                  # Concrete subclass representing money spent
│   │   ├── Category.java                 # Enum mapping income and expense categories
│   │   ├── TransactionType.java          # Enum for INCOME and EXPENSE
│   │   ├── SavingsContribution.java      # Model for savings transfers from income
│   │   ├── SavingsWithdrawal.java        # Model for savings withdrawals back to available balance
│   │   └── SavingsData.java              # Persistent container for targets, contributions & withdrawals
│   │
│   ├── repository/
│   │   └── TransactionRepository.java    # Generic CRUD interface <T>
│   │
│   ├── service/
│   │   ├── ExpenseManager.java           # Core transaction management & available balance logic
│   │   ├── SavingsManager.java           # Monthly targets, accumulated savings & carry-forward logic
│   │   └── SummaryManager.java           # Financial analysis, highest expense category, lambdas
│   │
│   ├── storage/
│   │   └── DataStorage.java              # Permanent local persistence via Object Streams (.dat)
│   │
│   ├── exceptions/
│   │   └── InvalidTransactionException.java # Custom checked exception for input validation
│   │
│   ├── view/
│   │   ├── UIUtils.java                  # Darker high-contrast theme, rupee/date formatters
│   │   ├── HomePanel.java                # 4 KPI cards: Total Income, Total Expenses, Available Balance, Total Savings
│   │   ├── AddIncomePanel.java           # Form to log received money with immediate [Allow Savings] action
│   │   ├── AddExpensePanel.java          # Form to log expenditures
│   │   ├── SavingsPanel.java             # Monthly targets, carry-forward stats, [Allow] table & withdrawals
│   │   ├── HistoryPanel.java             # Searchable history table with Delete and [Allow to Savings]
│   │   ├── WhereMyMoneyGoesPanel.java    # Visual spending breakdown & horizontal progress bars
│   │   └── MainFrame.java                # Main window with darker icons & CardLayout navigation
│   │
│   ├── main/
│   │   ├── BackendTest.java              # Core backend test suite (23 assertions)
│   │   ├── SavingsTest.java              # Monthly savings & carry-forward test suite (29 assertions)
│   │   └── PBLDemoTest.java              # 12-step PBL demonstration verification test
│   │
│   └── Main.java                         # Application entry point with EDT launcher
│
├── data/                                 # Permanent local file storage (.dat)
├── bin/                                  # Compiled bytecode (.class files)
├── run.bat                               # Single-command build and launch script
├── run_app.bat                           # Desktop launcher batch file
├── run_backend_test.bat                  # Single-click test suite runner
├── run_backend_test.ps1                  # PowerShell build & test runner
├── PersonalExpenseTracker.jar            # Standalone executable JAR
├── PROJECT_REPORT.md                     # Formal college PBL project report
└── VIVA_PRESENTATION_GUIDE.md            # Lab viva presentation script & 15 Q&As
```

---

## 🏦 Monthly Savings & Carry-Forward Logic Explained

### 1. Separate Savings Reserve
Savings are maintained strictly separately from everyday expenses and available balance.
- **$\text{Total Income} = \sum \text{Income Transactions}$**
- **$\text{Total Expenses} = \sum \text{Expense Transactions}$**
- **$\text{Total Accumulated Savings} = \sum \text{Savings Contributions} - \sum \text{Savings Withdrawals}$**
- **$\text{Available Balance} = \text{Total Income} - \text{Total Expenses} - \text{Total Accumulated Savings}$**

Transferring money into savings reduces the available balance by the same amount. Savings is **not** an expense.

### 2. Automatic Carry-Forward Across Months
Savings unused from previous months **automatically carry forward** and accumulate into subsequent months without resetting to zero.
- Example:
  - **January Target**: ₹5,000. Saved in Jan: ₹5,000. Withdrawn in Jan: ₹1,000.
  - **Remaining Savings Carried Forward to February**: ₹4,000.
  - **February Target**: ₹5,000.
  - Because ₹4,000 is carried forward, the user only needs **₹1,000** to reach the February target!
  - Once ₹1,000 is contributed in February, the February target is fulfilled.

### 3. Smart `[Allow]` Action & Auto-Disable
- Near each income transaction (on the **Savings** panel, in **History**, and directly upon adding income in **Add Money**), an **[Allow]** button is available.
- Clicking **[Allow]** transfers money from that income into the Savings section.
- **Automatic Disabling**: Once the current month's savings target has been fulfilled ($\text{Remaining Target} = 0$), the `[Allow]` buttons near all income transactions are automatically disabled with a banner:  
  *`✓ MONTHLY SAVINGS TARGET FULFILLED! Allow buttons are disabled for this month.`*
- When a new month begins, the `[Allow]` buttons automatically reactivate based on the new month's target.

### 4. Savings Withdrawals
- The **Withdraw from Savings** form allows withdrawing money back into available funds.
- Deducts from accumulated savings and **increases the Available Balance** by the withdrawn amount.
- Does not classify as a regular expense.

---

## 🎨 Darker Icons & High-Contrast Visuals

The application interface has been updated with rich, darker, high-contrast styling:
- **Navigation Buttons**: Midnight slate (`#0F172A` / `#1E293B`) with dark, high-visibility icons:
  - `⌂  Home`
  - `+  Add Money`
  - `−  Add Spending`
  - `★  Savings`
  - `≡  History`
  - `◐  Where My Money Goes`
- **KPI Card Badges**:
  - `[+]  Total Income`: Deep Forest Emerald Green (`#15803D`)
  - `[−]  Total Expenses`: Deep Crimson Red (`#B91C1C`)
  - `[=]  Available Balance`: Deep Royal Blue (`#1D4ED8`)
  - `[★]  Total Savings`: Deep Dark Teal (`#0F766E`)
- **Typography & Tables**: High-contrast dark charcoal text (`#0F172A`) over crisp white surfaces for optimal legibility.

---

## 🧪 Automated Verification Test Suites

1. **Monthly Savings & Carry-Forward Test Suite**:
   ```cmd
   java -Dfile.encoding=UTF-8 -cp bin main.SavingsTest
   ```
   *Result:* **29/29 tests passed (100.0%)** (Validates targets, contributions, carry-forward, balance math, and file reload persistence).

2. **Core Backend Test Suite**:
   ```cmd
   java -Dfile.encoding=UTF-8 -cp bin main.BackendTest
   ```
   *Result:* **23/23 tests passed (100.0%)**.

3. **PBL Demonstration Test Suite**:
   ```cmd
   java -Dfile.encoding=UTF-8 -cp bin main.PBLDemoTest
   ```
   *Result:* **12/12 steps verified (100.0%)**.
