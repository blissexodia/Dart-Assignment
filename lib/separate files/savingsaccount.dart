import "bankaccount.dart";

class SavingsAccount extends BankAccount {
  static const double minimumBalance = 500;
  static const double interestRate = 0.02;
  int _withdrawalsThisMonth = 0;
  static const int maxWithdrawalsPerMonth = 3;

  SavingsAccount(String accountNumber, String accountHolderName, double balance)
    : super(accountNumber, accountHolderName, balance);

  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    if (_withdrawalsThisMonth >= maxWithdrawalsPerMonth) {
      print('Withdrawal limit reached for this month');
    } else if (balance - amount < minimumBalance) {
      print('Cannot withdraw. Minimum balance must be \$500.');
    } else {
      balance -= amount;
      _withdrawalsThisMonth++;
    }
  }

  void applyInterest() {
    balance += balance * interestRate;
  }
}
