# GEETHANJALI COLLEGE OF ENGINEERING AND TECHNOLOGY
### (Autonomous Institution – Affiliated to JNTUH, Accredited by NAAC with 'A+' Grade)
**Cheeryal (V), Keesara (M), Medchal-Malkajgiri Dist., Telangana – 501301**

---

# PROJECT-BASED LEARNING (PBL) REPORT
## SUBJECT: OBJECT ORIENTED PROGRAMMING THROUGH JAVA

---

### **TITLE OF THE PROJECT:**
# **PERSONAL EXPENSE TRACKER**

**Academic Year:** 2026 – 2027  
**Degree:** Bachelor of Technology (B.Tech)  
**Year & Semester:** II Year – I Semester  
**Department:** Computer Science and Engineering  

---

## CERTIFICATE

This is to certify that the project report entitled **"PERSONAL EXPENSE TRACKER"** is a bonafide work carried out by student(s) of **Geethanjali College of Engineering and Technology**, in partial fulfillment of the academic requirements for the award of the degree of **Bachelor of Technology in Computer Science and Engineering** for the course **Object Oriented Programming Through Java (PBL)**.

<br><br>

**Internal Guide / Faculty In-Charge** &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; **Head of the Department (HOD)**

---

## ACKNOWLEDGEMENT

We express our deep sense of gratitude to the Department of Computer Science and Engineering, **Geethanjali College of Engineering and Technology**, for providing the necessary facilities and encouragement to complete this project.

We extend our sincere thanks to our course faculty and mentor for their valuable guidance, constructive suggestions, and continuous support throughout the design, implementation, and testing of this Object-Oriented Java application.

---

## ABSTRACT

In today's fast-paced lifestyle, college students and working individuals frequently struggle with financial awareness and expense management. The **Personal Expense Tracker** is a desktop application developed to serve as a simple, intuitive **digital money diary**. It enables users to record income received from various sources (salary, pocket money, allowance, scholarship, freelance), log expenditures across categories (food, travel, shopping, bills, healthcare), calculate net remaining balances in real time, and analyze spending patterns.

Developed entirely in **Java (JDK 17)**, the application showcases core principles of **Object-Oriented Programming (OOP)** as mandated by the academic syllabus, including Encapsulation, Inheritance, Abstract Classes, Runtime Polymorphism, Interfaces, Generics, Exception Handling with custom exceptions, Collection Framework (`ArrayList`, `EnumMap`), Comparator, and Streams with Lambda Expressions. The application features a native **Java Swing Graphical User Interface (GUI)** using modular layout managers (`BorderLayout`, `CardLayout`, `GridLayout`, `GridBagLayout`) and provides robust permanent persistence via **Java Object Serialization** without external database dependencies.

---

## TABLE OF CONTENTS

1. **Introduction & Objectives**
2. **System Requirements Specification (SRS)**
3. **Object-Oriented Design & UML Diagrams**
4. **Academic Syllabus Concept Mapping**
5. **Implementation Architecture & Modules**
6. **Data Storage & Serialization Mechanism**
7. **Testing, Verification & Demonstration Sequence**
8. **Conclusion & Future Enhancements**
9. **References**

---

## 1. INTRODUCTION & OBJECTIVES

### 1.1 Problem Statement
College students and individuals often find professional accounting software (such as Tally, QuickBooks, or enterprise banking software) overly complex, demanding extensive accounting jargon and multi-tier authentication. Conversely, manual paper logs are error-prone and fail to provide immediate balance calculations or spending category breakdowns. There is a strong need for a simple, friendly desktop application that enables effortless expense logging with instant feedback.

### 1.2 Project Objectives
1. **Income Logging**: Record funds received with amounts, categories, dates, and optional notes.
2. **Expense Tracking**: Log money spent across everyday spending categories.
3. **Automated Calculations**:
   - $\text{Total Income} = \sum \text{All Income Transactions}$
   - $\text{Total Expenses} = \sum \text{All Expense Transactions}$
   - $\text{Remaining Balance} = \text{Total Income} - \text{Total Expenses}$
4. **Transaction History**: Provide a searchable, filterable transaction table with deletion support.
5. **Spending Insights**: Visually display the highest spending category and percentage breakdowns with progress bars.
6. **Data Persistence**: Ensure records persist across system reboots using Java Object Streams.
7. **Robust Input Validation**: Enforce business rules and handle errors gracefully using custom checked exceptions.

---

## 2. SYSTEM REQUIREMENTS SPECIFICATION (SRS)

### 2.1 Hardware Requirements
- **Processor**: Intel Core i3 / AMD Ryzen 3 or higher.
- **RAM**: Minimum 2 GB (4 GB recommended).
- **Disk Storage**: 50 MB free disk space.
- **Display**: Minimum resolution of $1024 \times 768$.

### 2.2 Software Requirements
- **Operating System**: Windows 10/11, Linux, or macOS.
- **Language**: Java Standard Edition (Java SE 17 or higher).
- **GUI Toolkit**: Java Swing (Standard Java Foundation Classes - JFC).
- **Build Tools**: Standard `javac`, `jar`, and Batch/PowerShell runners.
- **Database**: Not required; utilizes native Java Object Serialization (`.dat`).

---

## 3. OBJECT-ORIENTED DESIGN & UML DIAGRAMS

### 3.1 UML Class Diagram

```mermaid
classDiagram
    direction TB

    class Serializable {
        <<interface>>
    }

    class TransactionRepository~T~ {
        <<interface>>
        +addTransaction(T transaction) void
        +deleteTransaction(int transactionId) boolean
        +getAllTransactions() ArrayList~T~
        +searchTransaction(int transactionId) T
    }

    class Transaction {
        <<abstract>>
        -int transactionId
        -String title
        -double amount
        -Category category
        -LocalDate date
        -String description
        +getTransactionType()* TransactionType
        +getTransactionId() int
        +getTitle() String
        +getAmount() double
        +getCategory() Category
        +getDate() LocalDate
        +getDescription() String
        +displayDetails() void
    }

    class Income {
        +Income(int id, String title, double amount, Category cat, LocalDate date, String desc)
        +getTransactionType() TransactionType
    }

    class Expense {
        +Expense(int id, String title, double amount, Category cat, LocalDate date, String desc)
        +getTransactionType() TransactionType
    }

    class TransactionType {
        <<enumeration>>
        INCOME
        EXPENSE
        +getDisplayName() String
    }

    class Category {
        <<enumeration>>
        SALARY
        POCKET_MONEY
        ALLOWANCE
        FOOD
        TRAVEL
        SHOPPING
        BILLS
        HEALTHCARE
        OTHER_EXPENSE
        +isIncome() boolean
        +isExpense() boolean
        +getDisplayName() String
    }

    class ExpenseManager {
        -ArrayList~Transaction~ transactions
        -DataStorage dataStorage
        -int nextId
        +addIncome(String title, double amount, Category cat, LocalDate d, String desc) Income
        +addExpense(String title, double amount, Category cat, LocalDate d, String desc) Expense
        +getTotalIncome() double
        +getTotalExpenses() double
        +getRemainingBalance() double
        +deleteTransaction(int id) boolean
    }

    class SummaryManager {
        -ExpenseManager expenseManager
        +calculateCategoryWiseExpenses() Map~Category, Double~
        +getHighestExpenseCategory() Category
        +calculateMonthlyExpenses(int year, int month) double
    }

    class DataStorage {
        -String dataFilePath
        +saveTransactions(ArrayList~Transaction~ list) boolean
        +loadTransactions() ArrayList~Transaction~
    }

    class InvalidTransactionException {
        +InvalidTransactionException(String msg)
    }

    Serializable <|.. Transaction
    Transaction <|-- Income
    Transaction <|-- Expense
    Transaction --> Category
    Transaction --> TransactionType
    Category --> TransactionType
    TransactionRepository <|.. ExpenseManager
    ExpenseManager o-- Transaction
    ExpenseManager --> DataStorage
    ExpenseManager ..> InvalidTransactionException
    SummaryManager --> ExpenseManager
```

---

## 4. ACADEMIC SYLLABUS CONCEPT MAPPING

The application is structured to demonstrate every unit of the B.Tech II-Year Java syllabus:

### UNIT I: Classes, Objects, Methods, Encapsulation, Constructors, `this`
- **Classes & Encapsulation**: [`Transaction`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/model/Transaction.java) defines private fields (`transactionId`, `title`, `amount`, `date`) protected by public getters and setters.
- **Constructors & `this`**: Parameterized constructors use `this.title = title;` to resolve variable shadowing between instance fields and parameters.
- **Enums**: [`Category`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/model/Category.java) and [`TransactionType`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/model/TransactionType.java) define structured, type-safe domains with constructors, fields, and helper methods.

### UNIT II: Inheritance, Abstract Classes, Method Overriding, Interfaces, Runtime Polymorphism
- **Abstract Class**: `Transaction` is abstract and declares `public abstract TransactionType getTransactionType();`.
- **Inheritance & `super`**: [`Income`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/model/Income.java) and [`Expense`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/model/Expense.java) extend `Transaction` and reuse parent initialization via `super(...)`.
- **Method Overriding & Polymorphism**: `Income` and `Expense` override `getTransactionType()`. When `ExpenseManager` iterates over `ArrayList<Transaction>`, `t.getTransactionType()` executes the subclass method dynamically at runtime.
- **Interfaces**: [`TransactionRepository<T>`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/repository/TransactionRepository.java) establishes standard data manipulation contracts.

### UNIT III: Exception Handling & Custom Exceptions
- **Custom Checked Exception**: [`InvalidTransactionException`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/exceptions/InvalidTransactionException.java) extends `java.lang.Exception`.
- **Defensive Error Trapping**: Thrown when amounts are non-positive ($\le 0$), titles are empty, dates are missing, or category types are mismatched. Forms catch these exceptions and display clear user dialogs without crashing.

### UNIT IV: Generics, Collections, I/O Streams, Serialization, Comparator, Lambdas
- **Generics**: Generic interface `TransactionRepository<T>` parameterized by `Transaction`.
- **Collections**: `ArrayList<Transaction>` stores the dynamic list of records; `EnumMap<Category, Double>` aggregates category totals.
- **I/O Streams & Serialization**: [`DataStorage`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/storage/DataStorage.java) uses `ObjectOutputStream` / `FileOutputStream` and `ObjectInputStream` / `FileInputStream` to serialize and deserialize the transaction collection.
- **Comparator & Lambda Expressions**: [`SummaryManager`](file:///c:/Users/Ramsai/OneDrive/oops_pbl/PersonalExpenseTracker/src/service/SummaryManager.java) uses `Comparator.comparingDouble(Map.Entry::getValue)` and Java Streams (`filter`, `mapToDouble`, `sum`, `max`) with lambda expressions.

### UNIT V: Java Swing GUI & Event-Driven Concurrency
- **Swing Components**: `JFrame`, `JPanel`, `JTable`, `DefaultTableModel`, `JComboBox`, `JTextField`, `JTextArea`, `JProgressBar`, `JButton`, `JOptionPane`.
- **Layout Managers**: `BorderLayout` (frame structure), `CardLayout` (page transitions), `GridLayout` (KPI cards), `GridBagLayout` (forms), `FlowLayout` (button bars).
- **Concurrency**: Launched on the Event Dispatch Thread via `SwingUtilities.invokeLater()`.

---

## 5. IMPLEMENTATION ARCHITECTURE & MODULES

```
       +-------------------------------------------------------------+
       |                        Main (EDT)                           |
       +-------------------------------------------------------------+
                                      | launches
                                      v
       +-------------------------------------------------------------+
       |                   view.MainFrame (JFrame)                   |
       |  - Header: Title, Subtitle, Live Date                       |
       |  - Nav Bar: Home | Add Money | Add Spending | History | ... |
       +-------------------------------------------------------------+
                                      | CardLayout
       +-------------------------------------------------------------+
       |   HomePanel  | AddIncomePanel | AddExpensePanel | History...|
       +-------------------------------------------------------------+
                                      | triggers CRUD / queries
                                      v
       +-------------------------------------------------------------+
       |                    service.ExpenseManager                   |
       |   - Implements TransactionRepository<Transaction>           |
       |   - Validates business rules                                |
       |   - Manages ArrayList<Transaction>                          |
       +-------------------------------------------------------------+
                    |                               |
                    v queries                       v persists
       +--------------------------+    +-----------------------------+
       |  service.SummaryManager  |    |     storage.DataStorage     |
       |  - Category Breakdown    |    |  - ObjectOutputStream       |
       |  - Highest Expense Area  |    |  - ObjectInputStream        |
       |  - Monthly Totals        |    |  - transactions.dat (.dat)  |
       +--------------------------+    +-----------------------------+
```

---

## 6. DATA STORAGE & SERIALIZATION MECHANISM

The persistence mechanism operates without external database engines:
1. When any transaction is added or deleted in `ExpenseManager`, `dataStorage.saveTransactions(transactions)` is called.
2. An `ObjectOutputStream` serializes the `ArrayList<Transaction>` graph to disk at `~/.personal-expense-tracker/transactions.dat`.
3. Because model classes declare `private static final long serialVersionUID = 1L;`, bytecode compatibility is preserved across compilations.
4. On application startup, `dataStorage.loadTransactions()` reads the `.dat` file. If the file does not exist (first run), it returns an empty `ArrayList` gracefully.

---

## 7. TESTING, VERIFICATION & RESULTS

### 7.1 Automated Backend Test Suite (`BackendTest.java`)
23 distinct assertions were executed, covering creation, calculation, deletion, search, invalid input handling, and persistence simulation:

| Test ID | Test Description | Input Data | Expected Result | Actual Result | Status |
| :---: | :--- | :--- | :--- | :--- | :---: |
| 1 | Create Income Transaction | Title: "Salary", Amount: ₹10,000 | Record created with ID 1 | ID 1 Created | **PASS** |
| 2 | Create 4 Expense Records | Food ₹2500, Travel ₹1500, Shop ₹1500, Other ₹1000 | 4 Expenses logged | 4 IDs Created | **PASS** |
| 3 | Display All Transactions | Retrieve all records | 5 total records | 5 records retrieved | **PASS** |
| 4 | Calculate Total Income | Sum of income transactions | ₹10,000.00 | ₹10,000.00 | **PASS** |
| 5 | Calculate Total Expenses | Sum of expense transactions | ₹6,500.00 | ₹6,500.00 | **PASS** |
| 6 | Calculate Remaining Balance | Income minus Expenses | ₹3,500.00 | ₹3,500.00 | **PASS** |
| 7 | Search Transaction by ID | ID = 2 (Food) | Returns Food record | Food record found | **PASS** |
| 8 | Delete Transaction | ID = 5 (Miscellaneous ₹1000) | Deleted successfully | Deleted = true | **PASS** |
| 9 | Verify Updated Calculations | New totals after deletion | Exp: ₹5500, Bal: ₹4500 | Exp: ₹5500, Bal: ₹4500 | **PASS** |
| 10 | Permanent Disk Serialization | Save to test .dat file | File written, size > 0 | Size: 741 bytes | **PASS** |
| 11 | Application Restart Simulation | Re-instantiate from saved file | 4 records, Bal: ₹4500 | Restored accurately | **PASS** |
| 12 | Highest Expense Category | Summary calculation | Food & Dining (₹2500) | Food & Dining (₹2500) | **PASS** |
| 13 | Negative Amount Exception | Amount: -500.00 | InvalidTransactionException | Exception caught | **PASS** |
| 14 | Zero Amount Exception | Amount: 0.00 | InvalidTransactionException | Exception caught | **PASS** |
| 15 | Empty Title Exception | Title: "   " | InvalidTransactionException | Exception caught | **PASS** |
| 16 | Category Mismatch Exception | Income with Food category | InvalidTransactionException | Exception caught | **PASS** |
| 17 | Exceeding Balance Expense | Expense: ₹50,000 | Allowed (Real-life spending) | Balance becomes negative | **PASS** |

**Backend Verification Result:** `23/23 Tests Passed (100.0%)`.

---

## 8. CONCLUSION & FUTURE ENHANCEMENTS

### 8.1 Conclusion
The **Personal Expense Tracker** project was successfully developed, verified, and demonstrated. It delivers a simple, elegant personal money diary adhering to all syllabus objectives of **Object Oriented Programming Through Java**. The separation of concerns between Model, Service, Storage, and View packages ensures code maintainability and clarity.

### 8.2 Future Enhancements
- **Export Reports**: Export monthly transactions to CSV or PDF.
- **Budget Alerts**: Visual notification when expenses in a category cross 80% of allocated limits.
- **Multi-Currency Support**: Support currency conversions across USD, EUR, and GBP.
- **Cloud Backup**: Optional synchronization with Google Drive or cloud storage.

---

## 9. REFERENCES

1. Herbert Schildt, *"Java: The Complete Reference"*, 12th Edition, McGraw-Hill Education, 2021.
2. Cay S. Horstmann, *"Core Java Volume I – Fundamentals"*, 12th Edition, Prentice Hall, 2022.
3. Oracle Java Documentation: *Java Platform, Standard Edition (Java SE 17) API Specification*, Oracle Corporation.
4. GCET Autonomous Syllabus: *Object Oriented Programming Through Java (B.Tech II Year)*, Geethanjali College of Engineering and Technology.
