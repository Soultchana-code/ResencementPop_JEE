import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../services/local_db_service.dart';
import '../../../services/sync_service.dart';
import '../../../utils/network_utils.dart';
import '../../../models/citoyen.dart';

class CitizenFormPage extends StatefulWidget {
  const CitizenFormPage({super.key});

  @override
  State<CitizenFormPage> createState() => _CitizenFormPageState();
}

class _CitizenFormPageState extends State<CitizenFormPage> {
  late final LocalDbService db;
  late final SyncService syncService;
  final Dio dio = Dio();
  final String token = 'TON_TOKEN_ICI'; // à remplacer par ton vrai token
  final _formKey = GlobalKey<FormState>();
  String nom = '';
  String prenom = '';
  int age = 0;
  String sexe = 'Homme';
  String profession = '';

  void _saveCitizen() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // TODO: Enregistrement local (SQLite ou SharedPreferences)
      // TODO: Synchronisation avec backend via dio

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Citoyen enregistré localement')),
      );
    }
    final citoyen = Citoyen(
      id: UniqueKey().toString(),
      nom: nom,
      prenom: prenom,
      age: age,
      sexe: sexe,
      profession: profession,
    );

    await db.insertCitoyen(citoyen.toMap());

    if (await isOnline()) {
    await syncService.syncCitoyens(token);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saisie citoyen')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nom'),
                validator: (value) => value!.isEmpty ? 'Champ obligatoire' : null,
                onSaved: (value) => nom = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Prénom'),
                validator: (value) => value!.isEmpty ? 'Champ obligatoire' : null,
                onSaved: (value) => prenom = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Âge'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Champ obligatoire' : null,
                onSaved: (value) => age = int.parse(value!),
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Sexe'),
                value: sexe,
                items: ['Homme', 'Femme'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (value) => setState(() => sexe = value!),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Profession'),
                validator: (value) => value!.isEmpty ? 'Champ obligatoire' : null,
                onSaved: (value) => profession = value!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveCitizen,
                child: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}