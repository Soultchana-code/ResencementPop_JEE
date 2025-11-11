import 'package:flutter/material.dart';
import 'package:recensement_pop_mobile/services/local_db_service.dart';

class StatistiquesPage extends StatelessWidget {
  final LocalDbService db = LocalDbService();

  Future<Map<String, dynamic>> _loadStats() async {
    final citoyens = await db.query('citoyens', where: '1=1');
    final zones = await db.query('zones', where: '1=1');

    final total = citoyens.length;
    final synced = citoyens.where((c) => c['synced'] == 1).length;
    final tauxSync = total == 0 ? 0 : ((synced / total) * 100).round();

    return {
      'citoyens': total,
      'zones': zones.length,
      'tauxSync': tauxSync,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _loadStats(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final stats = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                StatCard(label: 'Citoyens enregistrés', value: '${stats['citoyens']}'),
                StatCard(label: 'Zones affectées', value: '${stats['zones']}'),
                StatCard(label: 'Taux de synchronisation', value: '${stats['tauxSync']}%'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  const StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(label),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}