abstract class BankAccount {
  String _accountNumber;
  String _accountHolderName;
  double _balance;
  List<String> _transactionHistory = [];

  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  // Constructor
  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Transaction history
  List<String> get transactionHistory => _transactionHistory;

  void addTransaction(String transaction) {
    _transactionHistory.add(transaction);
  }

  // (Other methods remain the same)
}
