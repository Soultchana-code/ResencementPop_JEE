class CitizenListPage extends StatelessWidget {
  final LocalDbService db = LocalDbService();

  Future<List<Map<String, dynamic>>> _loadCitizens() async {
    return await db.query('citoyens');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Citoyens enregistrés')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _loadCitizens(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final citoyens = snapshot.data!;
          return ListView.builder(
            itemCount: citoyens.length,
            itemBuilder: (context, index) {
              final c = citoyens[index];
              return ListTile(
                title: Text('${c['nom']} ${c['prenom']}'),
                subtitle: Text('Zone : ${c['zone']}'),
                trailing: Icon(
                  c['synced'] == 1 ? Icons.cloud_done : Icons.cloud_off,
                  color: c['synced'] == 1 ? Colors.green : Colors.red,
                ),
              );
            },
          );
        },
      ),
    );
  }
}