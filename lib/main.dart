import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/add_entry_screen.dart';
import 'screens/entry_details_screen.dart';
import 'utils/app_theme.dart';

void main() => runApp(const HealthSymptomsApp());

class HealthSymptomsApp extends StatelessWidget {
  const HealthSymptomsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health & Symptoms Log',
      theme: AppTheme.lightTheme,
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (_) => const HomeScreen(),
        AddEntryScreen.routeName: (_) => const AddEntryScreen(),
        EntryDetailsScreen.routeName: (_) => EntryDetailsScreen(),
      },
    );
  }
}