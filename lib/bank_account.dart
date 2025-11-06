// Interface (or abstract class) for interest-bearing accounts
abstract class InterestBearing {
  void calculateInterest();
}

// Abstract base class representing a Bank Account
abstract class BankAccount {
  // Private fields
  final int _accountNumber;
  final String _accountHolder;
  double _balance;

  BankAccount(this._accountNumber, this._accountHolder, this._balance);

  // Getters and setters (Encapsulation)
  int get accountNumber => _accountNumber;
  String get accountHolder => _accountHolder;
  double get balance => _balance;

  set balance(double value) {
    _balance = value;
  }

  // Abstract methods (Abstraction)
  void deposit(double amount);
  void withdraw(double amount);

  // Common method for all accounts
  void displayAccountInfo() {
    print('Account Number: $_accountNumber');
    print('Account Holder: $_accountHolder');
    print('Balance: \$${_balance.toStringAsFixed(2)}');
  }
}

// ✅ SavingsAccount (inherits from BankAccount)
class SavingsAccount extends BankAccount implements InterestBearing {
  static const double _minBalance = 500.0;
  static const double _interestRate = 0.02;
  int _withdrawCount = 0;
  static const int _withdrawLimit = 3;

  SavingsAccount(int accNo, String holder, double bal)
    : super(accNo, holder, bal);

  @override
  void deposit(double amount) {
    balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)} into Savings Account.');
  }

  @override
  void withdraw(double amount) {
    if (_withdrawCount >= _withdrawLimit) {
      print('Withdrawal limit reached for this month.');
      return;
    }

    if (balance - amount < _minBalance) {
      print('Cannot withdraw: Minimum balance of \$$_minBalance required.');
      return;
    }

    balance -= amount;
    _withdrawCount++;
    print('Withdrew \$${amount.toStringAsFixed(2)} from Savings Account.');
  }

  @override
  void calculateInterest() {
    double interest = balance * _interestRate;
    balance += interest;
    print(
      'Interest of \$${interest.toStringAsFixed(2)} added to Savings Account.',
    );
  }
}

// ✅ CheckingAccount (inherits from BankAccount)
class CheckingAccount extends BankAccount {
  static const double _overdraftFee = 35.0;

  CheckingAccount(int accNo, String holder, double bal)
    : super(accNo, holder, bal);

  @override
  void deposit(double amount) {
    balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)} into Checking Account.');
  }

  @override
  void withdraw(double amount) {
    balance -= amount;
    if (balance < 0) {
      balance -= _overdraftFee;
      print('Overdraft! A fee of \$$_overdraftFee applied.');
    }
    print('Withdrew \$${amount.toStringAsFixed(2)} from Checking Account.');
  }
}

// ✅ PremiumAccount (inherits from BankAccount and earns interest)
class PremiumAccount extends BankAccount implements InterestBearing {
  static const double _minBalance = 10000.0;
  static const double _interestRate = 0.05;

  PremiumAccount(int accNo, String holder, double bal)
    : super(accNo, holder, bal);

  @override
  void deposit(double amount) {
    balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)} into Premium Account.');
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < _minBalance) {
      print('Cannot withdraw: Minimum balance of \$$_minBalance required.');
      return;
    }
    balance -= amount;
    print('Withdrew \$${amount.toStringAsFixed(2)} from Premium Account.');
  }

  @override
  void calculateInterest() {
    double interest = balance * _interestRate;
    balance += interest;
    print(
      'Interest of \$${interest.toStringAsFixed(2)} added to Premium Account.',
    );
  }
}
