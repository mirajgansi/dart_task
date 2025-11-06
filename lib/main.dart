import 'package:dart_task/bank.dart';
import 'package:dart_task/checking_Account.dart';
import 'package:dart_task/intrest_bearing.dart';
import 'package:dart_task/saving_account.dart';

void main() {
  Bank bank = Bank();

  var acc1 = SavingsAccount(1001, 'Alice', 1200);
  var acc2 = CheckingAccount(1002, 'Bob', 300);
  var acc3 = PremiumAccount(1003, 'Charlie', 20000);

  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);

  acc1.withdraw(200);
  acc2.withdraw(400);
  acc3.calculateInterest();

  bank.transferMoney(1003, 1002, 500);
  bank.generateReport();
}
