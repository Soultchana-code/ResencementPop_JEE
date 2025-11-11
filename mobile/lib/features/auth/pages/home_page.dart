import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:recensement_pop_mobile/services/sync_service.dart';
import 'package:recensement_pop_mobile/services/local_db_service.dart';
import 'package:recensement_pop_mobile/utils/network_utils.dart';
import 'package:recensement_pop_mobile/utils/token_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final SyncService syncService;

  @override
  void initState() {
    super.initState();
    syncService = SyncService(dio: Dio(), localDb: LocalDbService());
    _autoSync();
  }

  Future<void> _autoSync() async {
    if (await isOnline()) {
      final token = await getToken();
      if (token != null) {
        await syncService.syncCitoyens(token);
        debugPrint('✅ Synchronisation automatique terminée');
      } else {
        debugPrint('⚠️ Aucun token trouvé, synchronisation annulée');
      }
    } else {
      debugPrint('📴 Pas de connexion Internet, synchronisation reportée');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil Agent'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildCard(context, Icons.person_add, 'Citoyens', '/citoyens'),
            _buildCard(context, Icons.map, 'Zones', '/zones'),
            _buildCard(context, Icons.bar_chart, 'Statistiques', '/stats'),
            _buildCard(context, Icons.sync, 'Synchronisation', '/sync'),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, IconData icon, String label, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48, color: Colors.indigo),
              const SizedBox(height: 8),
              Text(label, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}