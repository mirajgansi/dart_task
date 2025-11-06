import 'package:dart_task/bank_account.dart';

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
