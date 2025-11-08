// bank.dart
// Banking System OOP Challenge
// Demonstrates Encapsulation, Inheritance, Polymorphism, and Abstraction

// ---------------------------
// 1. InterestBearing Interface
// ---------------------------
abstract class InterestBearing {
  void applyInterest();
}

// ---------------------------
// 2. Abstract Base Class: BankAccount
// ---------------------------
abstract class BankAccount {
  final String _accountNumber;
  final String _accountHolderName;
  double _balance;
  final List<String> _transactionHistory = [];

  // Constructor
  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Getters (Encapsulation)
  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  // Protected setter with validation
  set balance(double amount) {
    if (amount < 0) {
      print('Error: Negative balance not allowed for account $_accountNumber.');
    } else {
      _balance = amount;
    }
  }

  // Transaction history tracking
  void addTransaction(String details) {
    _transactionHistory.add('${DateTime.now()}: $details');
  }

  void showTransactionHistory() {
    print('\nTransaction History for $_accountHolderName ($_accountNumber):');
    for (var entry in _transactionHistory) {
      print(entry);
    }
  }

  // Abstract methods for deposit and withdraw
  void deposit(double amount);
  void withdraw(double amount);

  // Display account info
  void displayAccountInfo() {
    print('---------------------------');
    print('Account Number: $_accountNumber');
    print('Account Holder: $_accountHolderName');
    print('Balance: \$${_balance.toStringAsFixed(2)}');
    print('---------------------------');
  }
}

// ---------------------------
// 3. SavingsAccount
// ---------------------------
class SavingsAccount extends BankAccount implements InterestBearing {
  static const double minimumBalance = 500;
  static const double interestRate = 0.02;
  int _withdrawalsThisMonth = 0;
  static const int maxWithdrawals = 3;

  SavingsAccount(String accountNumber, String holder, double balance)
    : super(accountNumber, holder, balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (_withdrawalsThisMonth >= maxWithdrawals) {
      print('Withdrawal limit of $maxWithdrawals reached for this month.');
      return;
    }
    if (balance - amount < minimumBalance) {
      print(
        'Cannot withdraw: Minimum balance of \$${minimumBalance.toStringAsFixed(2)} required.',
      );
      return;
    }
    balance -= amount;
    _withdrawalsThisMonth++;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }

  @override
  void applyInterest() {
    double interest = balance * interestRate;
    balance += interest;
    addTransaction('Interest applied: \$${interest.toStringAsFixed(2)}');
  }
}

// ---------------------------
// 4. CheckingAccount
// ---------------------------
class CheckingAccount extends BankAccount {
  static const double overdraftFee = 35.0;

  CheckingAccount(String accountNumber, String holder, double balance)
    : super(accountNumber, holder, balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal amount must be positive.');
      return;
    }
    balance -= amount;
    if (balance < 0) {
      print(
        'Overdraft occurred! Fee of \$${overdraftFee.toStringAsFixed(2)} applied.',
      );
      balance -= overdraftFee;
      addTransaction(
        'Overdraft fee charged: \$${overdraftFee.toStringAsFixed(2)}',
      );
    }
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }
}

// ---------------------------
// 5. PremiumAccount
// ---------------------------
class PremiumAccount extends BankAccount implements InterestBearing {
  static const double minimumBalance = 10000;
  static const double interestRate = 0.05;

  PremiumAccount(String accountNumber, String holder, double balance)
    : super(accountNumber, holder, balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 0) {
      print('Insufficient funds.');
      return;
    }
    balance -= amount;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }

  @override
  void applyInterest() {
    double interest = balance * interestRate;
    balance += interest;
    addTransaction('Interest applied: \$${interest.toStringAsFixed(2)}');
  }
}

// ---------------------------
// 6. StudentAccount
// ---------------------------
class StudentAccount extends BankAccount {
  static const double maxBalance = 5000;

  StudentAccount(String accountNumber, String holder, double balance)
    : super(accountNumber, holder, balance);

  @override
  void deposit(double amount) {
    if (balance + amount > maxBalance) {
      print(
        'Deposit denied: Balance cannot exceed \$${maxBalance.toStringAsFixed(2)}.',
      );
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 0) {
      print('Insufficient funds.');
      return;
    }
    balance -= amount;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }
}

// ---------------------------
// 7. Bank Class
// ---------------------------
class Bank {
  final List<BankAccount> _accounts = [];

  void createAccount(BankAccount account) {
    _accounts.add(account);
    print('Account created for ${account.accountHolderName}');
  }

  BankAccount? findAccount(String accountNumber) {
    try {
      return _accounts.firstWhere((acc) => acc.accountNumber == accountNumber);
    } catch (e) {
      print('Account $accountNumber not found.');
      return null;
    }
  }

  void transferMoney(String fromAcc, String toAcc, double amount) {
    var sender = findAccount(fromAcc);
    var receiver = findAccount(toAcc);

    if (sender == null || receiver == null) {
      print('Transfer failed: One or both accounts not found.');
      return;
    }

    if (sender.balance < amount) {
      print('Transfer failed: Insufficient balance.');
      return;
    }

    sender.withdraw(amount);
    receiver.deposit(amount);
    print(
      'Transfer successful: \$${amount.toStringAsFixed(2)} from ${sender.accountHolderName} to ${receiver.accountHolderName}',
    );
  }

  void generateReport() {
    print('\n========== Bank Accounts Report ==========');
    for (var account in _accounts) {
      account.displayAccountInfo();
    }
  }

  void applyMonthlyInterest() {
    for (var account in _accounts) {
      if (account is InterestBearing) {
        (account as InterestBearing).applyInterest();
      }
    }
    print('Monthly interest applied to all eligible accounts.');
  }
}

// ---------------------------
// 8. Main Function (Test Demo)
// ---------------------------
void main() {
  Bank bank = Bank();

  // Create various accounts (Nepali names)
  var acc1 = SavingsAccount('SA001', 'Sita Sharma', 1200);
  var acc2 = CheckingAccount('CA001', 'Ram Thapa', 300);
  var acc3 = PremiumAccount('PA001', 'Bikash Gurung', 15000);
  var acc4 = StudentAccount('ST001', 'Aasha Koirala', 2000);

  // Add accounts to bank
  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);
  bank.createAccount(acc4);

  // Perform transactions
  acc1.deposit(500);
  acc1.withdraw(200);
  acc2.withdraw(400);
  acc3.withdraw(1000);
  acc4.deposit(3500);

  // Transfer money
  bank.transferMoney('PA001', 'SA001', 1000);

  // Apply interest
  bank.applyMonthlyInterest();

  // Generate bank report
  bank.generateReport();

  // Show individual transaction history
  acc1.showTransactionHistory();
}
