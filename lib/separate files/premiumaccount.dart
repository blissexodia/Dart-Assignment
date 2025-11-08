import 'bankaccount.dart';

class PremiumAccount extends BankAccount {
  static const double minimumBalance = 10000;
  static const double interestRate = 0.05;

  PremiumAccount(String accountNumber, String accountHolderName, double balance)
    : super(accountNumber, accountHolderName, balance);

  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    balance -= amount;
  }

  void applyInterest() {
    balance += balance * interestRate;
  }
}
