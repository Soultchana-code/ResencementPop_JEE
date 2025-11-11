import 'package:flutter/material.dart';
import '../../../models/zone.dart';


class ZoneListPage extends StatefulWidget {
  const ZoneListPage({super.key});

  @override
  State<ZoneListPage> createState() => _ZoneListPageState();
}

class _ZoneListPageState extends State<ZoneListPage> {
  List<Zone> allZones = [
    Zone(id: '1', nom: 'Zone A', region: 'Centre', quartier: 'Saonré'),
    Zone(id: '2', nom: 'Zone B', region: 'Centre', quartier: 'Karpala'),
    Zone(id: '3', nom: 'Zone C', region: 'Nord', quartier: 'Tampouy'),
  ];

  String? selectedRegion;
  String? selectedQuartier;

  @override
  Widget build(BuildContext context) {
    List<Zone> filtered = allZones.where((zone) {
      final matchRegion = selectedRegion == null || zone.region == selectedRegion;
      final matchQuartier = selectedQuartier == null || zone.quartier == selectedQuartier;
      return matchRegion && matchQuartier;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Zones affectées')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    hint: const Text('Région'),
                    value: selectedRegion,
                    isExpanded: true,
                    items: allZones.map((z) => z.region).toSet().map((region) {
                      return DropdownMenuItem(value: region, child: Text(region));
                    }).toList(),
                    onChanged: (value) => setState(() {
                      selectedRegion = value;
                      selectedQuartier = null;
                    }),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButton<String>(
                    hint: const Text('Quartier'),
                    value: selectedQuartier,
                    isExpanded: true,
                    items: allZones
                        .where((z) => selectedRegion == null || z.region == selectedRegion)
                        .map((z) => z.quartier)
                        .toSet()
                        .map((quartier) {
                      return DropdownMenuItem(value: quartier, child: Text(quartier));
                    }).toList(),
                    onChanged: (value) => setState(() => selectedQuartier = value),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final zone = filtered[index];
                return ListTile(
                  title: Text(zone.nom),
                  subtitle: Text('${zone.region} - ${zone.quartier}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.assignment_ind),
                    onPressed: () {
                      // TODO: Affecter dynamiquement un agent à cette zone
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Zone ${zone.nom} affectée')),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}