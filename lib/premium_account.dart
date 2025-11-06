import 'package:dart_task/bank_account.dart';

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
