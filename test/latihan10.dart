import 'package:intl/intl.dart';

class Expense {
  String description;
  double amount;
  String category;
  final DateTime _date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required DateTime date,
  }) : _date = date;

  int getWeekNumber() {
    int dayOfYear = int.parse(DateFormat("D").format(_date));
    return ((dayOfYear - _date.weekday + 10) / 7).floor();
  }

  int getQuarter() {
    return ((_date.month - 1) / 3).floor() + 1;
  }

  bool isWeekend() {
    return _date.weekday == DateTime.saturday || _date.weekday == DateTime.sunday;
  }
}

void main() {
  var expense = Expense(
    description: 'Brunch akhir pekan',
    amount: 45.00,
    category: 'Makanan',
    date: DateTime(2025, 10, 11), // Sabtu
  );

  print('Kuartal: ${expense.getQuarter()}');
  print('Akhir pekan? ${expense.isWeekend()}');
  print('Minggu ke: ${expense.getWeekNumber()}');
}
