class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  void printDetails() {
    print('$description: Rp $amount');
    print('Kategori: $category');
    print('Tanggal: $date');
  }
}

class RecurringExpense extends Expense {
  String frequency;

  RecurringExpense({
    required super.description,
    required super.amount,
    required super.category,
    required this.frequency,
  }) : super(
          date: DateTime.now(),
        );

  double yearlyTotal() {
    switch (frequency.toLowerCase()) {
      case 'harian':
        return amount * 365;
      case 'mingguan':
        return amount * 52;
      case 'bulanan':
        return amount * 12;
      case 'tahunan':
        return amount;
      default:
        return amount;
    }
  }
}

class OneTimeExpense extends Expense {
  String occasion;

  OneTimeExpense({
    required super.description,
    required super.amount,
    required super.category,
    required super.date,
    required this.occasion,
  });
}

class ExpenseManager {
  final List<Expense> _expenses = [];

  void addExpense(Expense expense) {
    _expenses.add(expense);
  }

  List<Expense> getAllExpenses() => List.from(_expenses);

  // Dapatkan hanya pengeluaran berulang
  List<RecurringExpense> getRecurringExpenses() {
    List<RecurringExpense> recurring = [];
    for (var expense in _expenses) {
      if (expense is RecurringExpense) {
        recurring.add(expense);
      }
    }
    return recurring;
  }

  // Dapatkan hanya pengeluaran sekali pakai
  List<OneTimeExpense> getOneTimeExpenses() {
    List<OneTimeExpense> oneTime = [];
    for (var expense in _expenses) {
      if (expense is OneTimeExpense) {
        oneTime.add(expense);
      }
    }
    return oneTime;
  }

  // Hitung biaya tahunan semua pengeluaran berulang
  double getYearlyRecurringCost() {
    double total = 0;
    for (var expense in getRecurringExpenses()) {
      total += expense.yearlyTotal();
    }
    return total;
  }

  // Dapatkan jumlah setiap tipe
  Map<String, int> getTypeCounts() {
    int regular = 0;
    int recurring = 0;
    int oneTime = 0;

    for (var expense in _expenses) {
      if (expense is RecurringExpense) {
        recurring++;
      } else if (expense is OneTimeExpense) {
        oneTime++;
      } else {
        regular++;
      }
    }

    return {
      'biasa': regular,
      'berulang': recurring,
      'sekaliPakai': oneTime,
    };
  }

  void printSummary() {
    print('\n═══════════════════════════════════');
    print('💰 RINGKASAN PENGELUARAN');
    print('═══════════════════════════════════');

    var counts = getTypeCounts();
    print('Total pengeluaran: ${_expenses.length}');
    print('  Biasa: ${counts['biasa']}');
    print('  Berulang: ${counts['berulang']}');
    print('  Sekali pakai: ${counts['sekaliPakai']}');

    double total = 0;
    for (var expense in _expenses) {
      total += expense.amount;
    }
    print('\nTotal pengeluaran: Rp ${total.toStringAsFixed(2)}');

    double yearlyRecurring = getYearlyRecurringCost();
    print('Berulang tahunan: Rp ${yearlyRecurring.toStringAsFixed(2)}');

    print('═══════════════════════════════════\n');
  }

  void printAllExpenses() {
    print('SEMUA PENGELUARAN:\n');
    for (var expense in _expenses) {
      expense.printDetails();
      print('');
    }
  }
}

void main() {
  var manager = ExpenseManager();

  // Tambahkan berbagai tipe pengeluaran
  manager.addExpense(Expense(
    description: 'Kopi',
    amount: 4.50,
    category: 'Makanan',
    date: DateTime.now(),
  ));
  manager.addExpense(RecurringExpense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
    frequency: 'bulanan',
  ));
  manager.addExpense(OneTimeExpense(
    description: 'Kado ulang tahun',
    amount: 75.0,
    category: 'Hadiah',
    date: DateTime.now(),
    occasion: 'ulang_tahun',
  ));
  manager.addExpense(RecurringExpense(
    description: 'Gym',
    amount: 45.0,
    category: 'Kesehatan',
    frequency: 'bulanan',
  ));
  manager.addExpense(OneTimeExpense(
    description: 'Servis mobil',
    amount: 350.0,
    category: 'Transport',
    date: DateTime.now(),
    occasion: 'darurat',
  ));
  manager.addExpense(Expense(
    description: 'Makan siang',
    amount: 12.50,
    category: 'Makanan',
    date: DateTime.now(),
  ));

  manager.printSummary();
  manager.printAllExpenses();

  print('🔄 RINCIAN PENGELUARAN BERULANG:');
  for (var expense in manager.getRecurringExpenses()) {
    print('${expense.description}: Rp ${expense.amount}/${expense.frequency}');
    print('   → Rp ${expense.yearlyTotal().toStringAsFixed(2)}/tahun');
  }
}
