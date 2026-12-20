# Personal Expense Tracker – Viva & Presentation Guide
**GCET B.Tech II-Year PBL Examination – Quick Reference**

---

## 🎯 1. The 3-Minute Examiner Pitch (How to Introduce Your Project)

> *"Good morning, Sir / Madam.  
> Our project is titled **Personal Expense Tracker**, developed for our B.Tech second-year Object-Oriented Programming Through Java PBL course.  
>  
> The core objective of this project is to provide a clean, everyday digital money diary for students and households to record money received, track daily expenditures, understand their net remaining balance, and gain visual insights into where most of their money is spent.  
>  
> The project is designed with a strict package-based layered architecture separating Model, Service, Storage, and Java Swing View. It directly implements all five units of our syllabus:
> - **Unit I**: Encapsulation and custom Enums with constructors.
> - **Unit II**: Abstract classes (`Transaction`), Inheritance (`Income`, `Expense`), and Generic Interfaces (`TransactionRepository<T>`) demonstrating runtime polymorphism.
> - **Unit III**: Custom checked exceptions (`InvalidTransactionException`) with defensive try-catch validation.
> - **Unit IV**: Generics, Collections (`ArrayList`, `EnumMap`), Object Serialization (`ObjectOutputStream`/`ObjectInputStream`), and Lambda expressions with `Comparator`.
> - **Unit V**: A responsive Java Swing GUI built using `BorderLayout`, `CardLayout`, `GridLayout`, and `GridBagLayout` on the Event Dispatch Thread.
>  
> Let me now demonstrate the application running live."*

---

## 🎬 2. Live Demonstration Sequence (Memorize This Flow!)

1. **Launch the Application**:
   - Double-click `run_app.bat`.
   - Point out the clean UI: Application title, subtitle (*"Know your money. Track your spending."*), live formatted date, and the empty state banner on the Home dashboard.

2. **Add Income (₹10,000 under Pocket Money)**:
   - Click navigation button **Add Money**.
   - Enter:
     - Source: `Semester Pocket Money`
     - Amount: `10000`
     - Category: `Pocket Money`
   - Click **Save Money**. Point out the success dialog and how the form resets automatically.

3. **Add 4 Expenses**:
   - Click **Add Spending**:
     1. `Hostel Mess & Snacks` – ₹`2500` under **Food & Dining**
     2. `RTC Bus Pass` – ₹`1500` under **Travel & Transport**
     3. `College Stationery` – ₹`1500` under **Shopping**
     4. `Miscellaneous` – ₹`1000` under **Other Expense**

4. **Verify Home Dashboard**:
   - Click **Home**:
     - **Money Received**: `₹10,000.00` (Emerald Green)
     - **Money Spent**: `₹6,500.00` (Coral Red)
     - **Money Remaining**: `₹3,500.00` (Blue)
     - **Total Count**: `5`
     - Point out the **Recent Transactions** table with latest 5 records color-coded.

5. **Verify History & Filters**:
   - Click **History**:
     - All 5 records are neatly formatted.
     - Search for `"Mess"` -> Only the mess transaction is shown. Click **Reset**.
     - Filter by Type: `"Income"` -> Only the salary/pocket money row is shown. Click **Reset**.

6. **Verify "Where My Money Goes"**:
   - Click **Where My Money Goes**:
     - Highlight: **Total Money Spent: ₹6,500.00**.
     - Top spending callout: **Food & Dining (38.5%)**.
     - Point out the horizontal progress bars for each category.

7. **Delete One Transaction**:
   - Go to **History**, select Transaction #5 (`Miscellaneous ₹1,000`), and click **Delete Selected Transaction**.
   - Confirm deletion.
   - Return to **Home**: Totals instantly update to **Money Spent: ₹5,500.00** and **Remaining: ₹4,500.00**.

8. **Showcase Permanent Data Persistence**:
   - Close the application window.
   - Double-click `run_app.bat` again.
   - Point out that all 4 remaining transactions and exact balance (`₹4,500.00`) are immediately restored from `transactions.dat`.

---

## ❓ 3. Top 15 Viva Questions & Bulletproof Answers

### Q1: Why did you choose an abstract class for `Transaction` instead of an interface or concrete class?
**Answer:** An interface cannot hold common state (instance variables like `transactionId`, `title`, `amount`, `date`). A concrete class would allow instantiating a generic "Transaction", which makes no sense in our domain because every transaction is either an Income or an Expense. An abstract class enforces this rule by providing common fields and constructors while declaring an abstract method `public abstract TransactionType getTransactionType();` that subclasses must implement.

### Q2: What is Runtime Polymorphism and where is it used in your code?
**Answer:** Runtime polymorphism occurs when a method call is resolved dynamically at runtime rather than at compile time. In our project, `ExpenseManager` stores records in an `ArrayList<Transaction>`. When iterating over transactions (e.g., when rendering `JTable` rows or computing `getTotalIncome()`), calling `t.getTransactionType()` resolves dynamically to either `Income.getTransactionType()` or `Expense.getTransactionType()` depending on the actual underlying object.

### Q3: Why did you create a custom exception instead of using `IllegalArgumentException`?
**Answer:** `IllegalArgumentException` is generic and unchecked. `InvalidTransactionException` is a custom **checked exception** subclassing `java.lang.Exception`. It represents domain-specific validation failures (such as entering non-positive amounts, empty titles, null dates, or selecting an expense category for an income). Because it is checked, Java forces the calling Swing GUI forms to catch it and display a friendly dialog to the user without crashing.

### Q4: How is permanent storage implemented without a database like MySQL?
**Answer:** We used **Java Object Serialization** (`java.io.Serializable`, `ObjectOutputStream`, and `ObjectInputStream`). The `ArrayList<Transaction>` graph is serialized into a binary file (`transactions.dat`) on disk. When the application starts, `DataStorage.loadTransactions()` reads this file back into memory. This makes our project portable, lightweight, and free from external database server requirements.

### Q5: What is `serialVersionUID` and why is it important in your model classes?
**Answer:** `serialVersionUID` is a unique version identifier for a `Serializable` class. It ensures that during deserialization, the sender and receiver of an object have loaded classes that are compatible with respect to serialization. Defining `private static final long serialVersionUID = 1L;` avoids unexpected `InvalidClassException` errors when the code is recompiled.

### Q6: What is the purpose of the generic interface `TransactionRepository<T>`?
**Answer:** It demonstrates Unit II Interfaces and Unit IV Generics. It defines data manipulation contracts (`addTransaction`, `deleteTransaction`, `getAllTransactions`, `searchTransaction`) independently of the underlying persistence mechanism. `ExpenseManager` implements `TransactionRepository<Transaction>`.

### Q7: Why do we launch Swing GUI using `SwingUtilities.invokeLater()`?
**Answer:** Standard Java Swing components are not thread-safe. `SwingUtilities.invokeLater()` posts the GUI creation onto the Swing **Event Dispatch Thread (EDT)**. This prevents race conditions between UI rendering and background threads.

### Q8: Which layout managers did you use and why did you avoid null layouts?
**Answer:** Null layouts cause buttons and text fields to overlap or break when the window is resized or opened on displays with different screen scalings. We used:
- `BorderLayout`: For frame-level layout (Header North, Navigation/Content Center).
- `CardLayout`: For smooth switching between the 5 navigation screens.
- `GridLayout`: For equal-width KPI summary cards.
- `GridBagLayout`: For aligned labels and text boxes in input forms.
- `FlowLayout`: For filter bars and button rows.

### Q9: Where did you use Lambda Expressions and Comparator in your project?
**Answer:** In `SummaryManager.java`, we utilized the Java Stream API with lambda expressions:
- For calculating total income/expense: `.filter(t -> t.getTransactionType() == TransactionType.INCOME).mapToDouble(Transaction::getAmount).sum();`
- For finding the highest expense category: `.max(Comparator.comparingDouble(Map.Entry::getValue))` where `Comparator` compares category expenditures.

### Q10: How does your application ensure expenses can exceed income?
**Answer:** In real life, people take emergency loans, use overdrafts, or borrow money when expenses exceed current income. The validation logic checks that the entered amount is positive ($> 0$), but intentionally does not block transactions when expenses exceed the current balance. The balance simply becomes negative, and the UI displays the remaining balance in red.

### Q11: How do you prevent invalid dates and amounts from crashing the app?
**Answer:** All user entries from `JTextField` are parsed defensively inside `try-catch` blocks:
- `Double.parseDouble(amountText)` catches `NumberFormatException`.
- `LocalDate.parse(dateText, DateTimeFormatter.ofPattern("dd-MM-yyyy"))` catches `DateTimeParseException`.
- Empty or zero values trigger `InvalidTransactionException`.
Each caught exception generates an informative `JOptionPane.showMessageDialog` error dialog.

### Q12: How does the application notify other screens when a transaction is added or deleted?
**Answer:** In `MainFrame.java`, we passed a callback method reference (`this::refreshAllTabs`) to `AddIncomePanel`, `AddExpensePanel`, and `HistoryPanel`. When a record is added or removed, this callback executes, immediately refreshing the KPI cards on `HomePanel`, the table rows on `HistoryPanel`, and the progress bars on `WhereMyMoneyGoesPanel`.

### Q13: What happens if `transactions.dat` does not exist on the user's computer?
**Answer:** In `DataStorage.java`, `loadTransactions()` checks if the file exists and whether its size is greater than 0. If the file is missing (such as on first launch), it returns a fresh empty `ArrayList<Transaction>()` gracefully without throwing any runtime errors.

### Q14: How does category type safety work?
**Answer:** In `Category.java`, each enum constant is initialized with a `TransactionType` (e.g., `SALARY` is bound to `TransactionType.INCOME`, while `FOOD` is bound to `TransactionType.EXPENSE`). In `ExpenseManager.validateTransactionData()`, if a user tries to create an Income with an Expense category, it throws an `InvalidTransactionException`.

### Q15: How can this application be packaged and distributed?
**Answer:** We created a build script (`build_jar.bat`) that compiles all `.class` files into a standalone executable JAR archive (`PersonalExpenseTracker.jar`) with `Main-Class: Main` configured in the manifest. Any computer with Java 17+ installed can run the application with a simple double-click.
