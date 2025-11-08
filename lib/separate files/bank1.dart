import 'bankaccount.dart';

class Bank {
  List<BankAccount> accounts = [];

  // Create new account
  void createAccount(BankAccount account) {
    accounts.add(account);
  }

  // Find account by account number
  BankAccount? findAccount(String accountNumber) {
    try {
      return accounts.firstWhere(
        (account) => account.accountNumber == accountNumber,
      );
    } catch (e) {
      return null;
    }
  }

  // Transfer money between accounts
  void transferMoney(
    String fromAccountNumber,
    String toAccountNumber,
    double amount,
  ) {
    BankAccount? fromAccount = findAccount(fromAccountNumber);
    BankAccount? toAccount = findAccount(toAccountNumber);

    if (fromAccount != null && toAccount != null) {
      if (fromAccount.balance >= amount) {
        fromAccount.balance -= amount;
        toAccount.balance += amount;
        print('Transfer successful!');
      } else {
        print('Insufficient funds for transfer.');
      }
    } else {
      print('One or both accounts not found.');
    }
  }

  // Generate report of all accounts
  void generateReport() {
    for (var account in accounts) {
      account.displayAccountInfo();
      print('---');
    }
  }
}
