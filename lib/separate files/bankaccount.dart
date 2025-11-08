abstract class BankAccount {
  String _accountNumber;
  String _accountHolderName;
  double _balance;

  // Constructor
  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Getters and setters for encapsulation
  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    } else {
      print('Balance cannot be negative');
    }
  }

  // Abstract methods for deposit and withdrawal
  void deposit(double amount);
  void withdraw(double amount);

  // Display account info
  void displayAccountInfo() {
    print('Account Number: $_accountNumber');
    print('Account Holder: $_accountHolderName');
    print('Balance: \$$_balance');
  }
}
