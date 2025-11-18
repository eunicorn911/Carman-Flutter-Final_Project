class Entry {
  final String id;
  final DateTime date;
  final String title;
  final String notes;
  final List<String> symptoms;

  Entry({
    required this.id,
    required this.date,
    required this.title,
    required this.notes,
    required this.symptoms,
  });

  Entry copyWith({
    String? id,
    DateTime? date,
    String? title,
    String? notes,
    List<String>? symptoms,
  }) {
    return Entry(
      id: id ?? this.id,
      date: date ?? this.date,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      symptoms: symptoms ?? this.symptoms,
    );
  }
}