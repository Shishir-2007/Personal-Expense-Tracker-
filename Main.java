import service.ExpenseManager;
import service.SavingsManager;
import service.SummaryManager;
import storage.DataStorage;
import view.MainFrame;

import javax.swing.SwingUtilities;
import javax.swing.UIManager;

/**
 * Main Application Startup for Personal Expense Tracker.
 * 
 * Geethanjali College of Engineering and Technology (GCET)
 * B.Tech II Year – Object Oriented Programming Through Java (PBL Project)
 * 
 * Initializes backend models, services, savings management, and launches
 * the Java Swing GUI on the Swing Event Dispatch Thread (EDT) via SwingUtilities.invokeLater().
 */
public class Main {

    public static void main(String[] args) {
        // Set System Look and Feel for native, clean UI rendering
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception ignored) {
            // Fallback to standard cross-platform look and feel
        }

        // Initialize Backend on main thread
        System.out.println("[System] Initializing Personal Expense Tracker Data Engine...");
        DataStorage dataStorage = new DataStorage();
        ExpenseManager expenseManager = new ExpenseManager(dataStorage);
        SavingsManager savingsManager = new SavingsManager(expenseManager, dataStorage);
        expenseManager.setSavingsManager(savingsManager);
        SummaryManager summaryManager = new SummaryManager(expenseManager);

        System.out.printf("[System] Backend loaded %d transaction(s) and ₹%,.2f in total accumulated savings.%n",
                expenseManager.getAllTransactions().size(), savingsManager.getTotalAccumulatedSavings());

        // Launch Java Swing GUI on the Event Dispatch Thread (Unit V)
        SwingUtilities.invokeLater(() -> {
            MainFrame mainFrame = new MainFrame(expenseManager, summaryManager, savingsManager);
            mainFrame.setVisible(true);
            System.out.println("[System] Graphical User Interface launched successfully.");
        });
    }
}
