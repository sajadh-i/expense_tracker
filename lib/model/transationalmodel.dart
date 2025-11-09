class Transational {
  int? id;
  String title;
  double amount;
  String type;
  String date;
  String? note;

  Transational({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
    this.note,
  });
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type,
      'date': date,
      'note': note,
    };
  }

  void operator [](String other) {}
}
