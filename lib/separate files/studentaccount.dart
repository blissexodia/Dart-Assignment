import 'bankaccount.dart';

class StudentAccount extends BankAccount {
  static const double maxBalance = 5000;

  StudentAccount(String accountNumber, String accountHolderName, double balance)
    : super(accountNumber, accountHolderName, balance);

  @override
  void deposit(double amount) {
    if (balance + amount <= maxBalance) {
      balance += amount;
    } else {
      print('Cannot exceed \$5000 balance limit.');
    }
  }

  @override
  void withdraw(double amount) {
    if (balance - amount >= 0) {
      balance -= amount;
    } else {
      print('Insufficient funds.');
    }
  }
}
