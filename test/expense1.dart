class Expense {
  // Properties
  String description;
  double amount;
  String category;
  DateTime date;

  // Constructor dengan named parameters
  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date
  });

  // Method: Print informasi detail
  void printDetails() {
    print('━━━━━━━━━━━━━━━━━━━━');
    print('📝 Deskripsi: $description');
    print('💵 Jumlah: ${getFormattedAmount()}');
    print('📁 Kategori: $category');
    print('📅 Tanggal: ${getFormattedDate()}');
    if (isMajorExpense()) {
      print('⚠️  Ini pengeluaran besar!');
    }
    print('━━━━━━━━━━━━━━━━━━━━');
  }

  // Method: Cek apakah pengeluaran besar
  bool isMajorExpense() {
    return amount > 100;
  }

  // Method: Dapatkan ringkasan satu baris
  String getSummary() {
    String emoji = isMajorExpense() ? '🔴' : '🟢';
    return '$emoji $description: ${getFormattedAmount()} [$category]';
  }

  // Method: Dapatkan amount terformat dengan 2 desimal
  String getFormattedAmount() {
    return '\$${amount.toStringAsFixed(2)}';
  }

  // Method: Dapatkan tanggal terformat (tanpa waktu)
  String getFormattedDate() {
    return date.toString().split(' ')[0];
  }
}

void main() {
  print('🏦 PENGELUARAN SAYA\n');

  // Buat banyak expenses
  var expenses = [
    Expense(
      description: 'Sewa bulanan',
      amount: 1200.00,
      category: 'Tagihan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Belanja',
      amount: 67.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'HP baru',
      amount: 799.99,
      category: 'Elektronik',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Bensin',
      amount: 45.00,
      category: 'Transport',
      date: DateTime.now(),
    ),
  ];

  // Print ringkasan untuk setiap expense
  print('RINGKASAN:');
  for (var expense in expenses) {
    print(expense.getSummary());
  }

  print('\n');

  // Print detail untuk pengeluaran besar
  print('PENGELUARAN BESAR (>\$100):');
  for (var expense in expenses) {
    if (expense.isMajorExpense()) {
      expense.printDetails();
      print('');
    }
  }

  // Hitung total
  double total = 0;
  for (var expense in expenses) {
    total += expense.amount;
  }
  print('💰 TOTAL PENGELUARAN: \$${total.toStringAsFixed(2)}');
}
