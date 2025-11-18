import 'package:flutter/material.dart';
import '../models/entry.dart';
import '../utils/app_theme.dart';

class AddEntryScreen extends StatefulWidget {
  static const routeName = '/add';

  const AddEntryScreen({Key? key}) : super(key: key);

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _moodController = TextEditingController();
  final _notesController = TextEditingController();
  String _mood = '';
  String _additionalNotes = '';
  Set<String> _selectedSymptoms = {};
  Entry? _existingEntry;
  bool _isEditMode = false;
  bool _hasUnsavedChanges = false;

  final List<Map<String, dynamic>> availableSymptoms = [
    {'name': 'Headache', 'icon': Icons.psychology, 'color': Colors.red},
    {'name': 'Fever', 'icon': Icons.thermostat, 'color': Colors.orange},
    {'name': 'Cough', 'icon': Icons.sick, 'color': Colors.purple},
    {'name': 'Fatigue', 'icon': Icons.battery_0_bar, 'color': Colors.grey},
    {'name': 'Nausea', 'icon': Icons.sentiment_dissatisfied, 'color': Colors.green},
    {'name': 'Body Pain', 'icon': Icons.accessibility_new, 'color': Colors.brown},
    {'name': 'Sore Throat', 'icon': Icons.mic_off, 'color': Colors.pink},
    {'name': 'Runny Nose', 'icon': Icons.air, 'color': Colors.blue},
    {'name': 'Dizziness', 'icon': Icons.sync, 'color': Colors.indigo},
    {'name': 'Anxiety', 'icon': Icons.psychology_alt, 'color': Colors.teal},
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Entry && !_isEditMode) {
      _existingEntry = args;
      _isEditMode = true;
      _moodController.text = _existingEntry!.title;
      _notesController.text = _existingEntry!.notes;
      _mood = _existingEntry!.title;
      _additionalNotes = _existingEntry!.notes;
      _selectedSymptoms = Set.from(_existingEntry!.symptoms);
    }
  }

  @override
  void dispose() {
    _moodController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _markAsChanged() {
    if (!_hasUnsavedChanges) {
      setState(() {
        _hasUnsavedChanges = true;
      });
    }
  }

  Future<bool> _onWillPop() async {
    if (!_hasUnsavedChanges) {
      return true;
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.warning),
            SizedBox(width: 8),
            Text('Unsaved Changes'),
          ],
        ),
        content: const Text(
          'You have unsaved changes. Are you sure you want to leave?',
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Stay', style: TextStyle(color: AppColors.primary)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Leave', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
      _markAsChanged();
    });
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();

      if (_selectedSymptoms.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one symptom'),
            backgroundColor: AppColors.warning,
          ),
        );
        return;
      }

      setState(() {
        _hasUnsavedChanges = false;
      });

      final entry = Entry(
        id: _isEditMode ? _existingEntry!.id : UniqueKey().toString(),
        date: _isEditMode ? _existingEntry!.date : DateTime.now(),
        title: _mood,
        notes: _additionalNotes,
        symptoms: _selectedSymptoms.toList(),
      );
      Navigator.of(context).pop(entry);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) {
          return;
        }
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditMode ? 'Edit Entry' : 'Log Your Health'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              final shouldPop = await _onWillPop();
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.jpg'),
              fit: BoxFit.cover,
              opacity: 0.3,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.gradientStart.withOpacity(0.05),
                  AppColors.background.withOpacity(0.05),
                ],
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 8,
                            color: Colors.black12,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            width: 80,
                            height: 80,
                            child: Image.asset(
                              'assets/images/health_hero.png',
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.favorite,
                                  size: 48,
                                  color: AppColors.primary,
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'How are you feeling today?',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDark,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Select your symptoms below',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Overall Mood',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 4,
                            color: Colors.black12,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: TextFormField(
                        controller: _moodController,
                        decoration: const InputDecoration(
                          hintText: 'e.g., Feeling tired today',
                          prefixIcon: Icon(Icons.emoji_emotions, color: AppColors.primary),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.transparent,
                        ),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Please describe how you feel' : null,
                        onChanged: (v) {
                          _markAsChanged();
                        },
                        onSaved: (v) => _mood = v ?? '',
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Select Symptoms',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: availableSymptoms.map((symptom) {
                        final isSelected = _selectedSymptoms.contains(symptom['name']);
                        return GestureDetector(
                          onTap: () => _toggleSymptom(symptom['name']),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected 
                                  ? AppColors.primary 
                                  : Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.3),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : [
                                      const BoxShadow(
                                        blurRadius: 4,
                                        color: Colors.black12,
                                        offset: Offset(0, 2),
                                      )
                                    ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  symptom['icon'],
                                  color: isSelected ? Colors.white : symptom['color'],
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  symptom['name'],
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Additional Notes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 4,
                            color: Colors.black12,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          hintText: 'Any additional notes...',
                          prefixIcon: Icon(Icons.note, color: AppColors.primary),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.transparent,
                        ),
                        maxLines: 4,
                        onChanged: (v) {
                          _markAsChanged();
                        },
                        onSaved: (v) => _additionalNotes = v ?? '',
                      ),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: Text(
                          _isEditMode ? 'Update Entry' : 'Log Entry',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}