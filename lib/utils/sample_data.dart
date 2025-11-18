import '../models/entry.dart';

final List<Entry> sampleEntries = [
  Entry(
    id: 'e1',
    date: DateTime.now().subtract(const Duration(days: 1)),
    title: 'Fever & Cough',
    notes: 'Had low-grade fever and mild cough in the evening.',
    symptoms: ['Fever', 'Cough', 'Fatigue'],
  ),
  Entry(
    id: 'e2',
    date: DateTime.now().subtract(const Duration(days: 3)),
    title: 'Headache',
    notes: 'Tension headache after long screen time.',
    symptoms: ['Headache'],
  ),
];