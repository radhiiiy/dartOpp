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

bool isThisMonth() {
  DateTime now = DateTime.now();
  return date.year == now.year && date.month == now.month;
}

bool isFood() {
  return category == 'Makanan';
}

int getDaysAgo() {
  DateTime now = DateTime.now();
  return now.difference(date).inDays;
}

}
void main(){
  var expenses = [
    Expense(
      description: "Sewa",
      amount: 1200.00,
      category: "Tagihan",
      date: DateTime.now(),
    ),
  ];
  for(var expense in expenses) {
    print('Deskripsi: ${expense.description}');
    print('Is this month: ${expense.isThisMonth()}');
    print('Is food: ${expense.isFood()}');
    print('Days ago: ${expense.getDaysAgo()}');
  }

  
}