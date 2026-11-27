class BankAccount {
  BankAccount(this.owner, {int openingBalance = 0})
      : _balance = openingBalance;

  final String owner;
  int _balance;

  int get balance => _balance;

  bool deposit(int amount) {
    if (amount <= 0) return false;
    _balance += amount;
    return true;
  }

  bool withdraw(int amount) {
    if (amount <= 0) return false;
    if (amount > _balance) return false;
    _balance -= amount;
    return true;
  }

  @override
  String toString() => '$owner: Rs $balance';
}

class SavingsAccount extends BankAccount {
  SavingsAccount(super.owner, {super.openingBalance, this.interestPercent = 5});

  final double interestPercent;
  double get interestRate => interestPercent;
  int get minimumBalance => 1000;

  void addInterest() {
    _balance += (_balance * interestPercent ~/ 100);
  }

  // TODO 2 — Savings account ka withdraw rule
  @override
  bool withdraw(int amount) {
    if (balance - amount < minimumBalance) {
      return false;
    }
    return super.withdraw(amount);
  }

  @override
  String toString() => '$owner: Rs $balance (savings, ${interestPercent.toInt()}%)';
}