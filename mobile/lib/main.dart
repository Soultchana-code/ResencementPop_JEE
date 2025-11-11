import 'package:flutter/material.dart';
import 'features/auth/pages/login_page.dart';
import 'features/auth/pages/home_page.dart';
import 'features/auth/pages/citizen_form_page.dart';
import 'features/auth/pages/zone_list_page.dart';
import 'features/auth/pages/sync_page.dart';
import 'features/auth/pages/statistiques_page.dart';

void main() {
  runApp(const RecensementApp());
}

class RecensementApp extends StatelessWidget {
  const RecensementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecensementPop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/citoyens': (context) => const CitizenFormPage(),
        '/zones': (context) => const ZoneListPage(),

        '/sync': (context) => SyncPage(),
        '/stats': (context) => StatistiquesPage(),

      },
    );
  }
}