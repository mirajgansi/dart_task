import 'package:dart_task/bank_account.dart';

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
