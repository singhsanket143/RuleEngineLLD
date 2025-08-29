package lib.services;

import java.util.List;
import java.util.Map;

import lib.models.Expense;
import lib.models.ExpenseType;
import lib.services.rules.ExpenseRule;
import lib.services.rules.TripRule;
import lib.services.rules.Violation;

public interface RuleEngine {
    
    List<Violation> evaluate(
        List<Expense> expenses, // incoming expenses
        Map<ExpenseType, List<ExpenseRule>> expenseRulesRegistry, // expense rules registry
        List<ExpenseRule> allExpenseRulesRegistry, // all expense rules registry
        List<TripRule> tripRulesRegistry // trip rules registry
    );
    
}
