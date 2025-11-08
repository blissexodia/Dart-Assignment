double balance = 0.0;
List<String> transactions = [];

void addTransaction(String description) {
  transactions.add(description);
}

void deposit(double amount) {
  balance += amount;
  addTransaction('Deposited: \$${amount}');
}

void withdraw(double amount) {
  if (balance >= amount) {
    balance -= amount;
    addTransaction('Withdrew: \$$amount');
  } else {
    print('Insufficient funds');
  }
}
