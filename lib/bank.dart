// ✅ Bank class to manage accounts
import 'package:dart_task/bank_account.dart';

class Bank {
  final List<BankAccount> _accounts = [];

  void createAccount(BankAccount account) {
    _accounts.add(account);
    print('Account created successfully for ${account.accountHolder}');
  }

  BankAccount? findAccount(int accNo) {
    for (var acc in _accounts) {
      if (acc.accountNumber == accNo) return acc;
    }
    print('Account not found!');
    return null;
  }

  void transferMoney(int fromAcc, int toAcc, double amount) {
    var sender = findAccount(fromAcc);
    var receiver = findAccount(toAcc);

    if (sender == null || receiver == null) {
      print('Transfer failed: Account not found.');
      return;
    }

    sender.withdraw(amount);
    receiver.deposit(amount);
    print(
      'Transferred \$${amount.toStringAsFixed(2)} from $fromAcc to $toAcc.',
    );
  }

  void generateReport() {
    print('\n--- Bank Report ---');
    for (var acc in _accounts) {
      acc.displayAccountInfo();
      print('---------------------');
    }
  }
}
