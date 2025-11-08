import 'bankaccount.dart';

class CheckingAccount extends BankAccount {
  static const double overdraftFee = 35.0;

  CheckingAccount(
    String accountNumber,
    String accountHolderName,
    double balance,
  ) : super(accountNumber, accountHolderName, balance);

  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 0) {
      print('Overdraft occurred. \$${overdraftFee} fee applied.');
      balance -= overdraftFee;
    }
    balance -= amount;
  }
}
