import 'package:dio/dio.dart';
import '../../../models/citoyen.dart';
import 'local_db_service.dart';

class SyncService {
  final Dio dio;
  final LocalDbService localDb;

  SyncService({required this.dio, required this.localDb});

  Future<void> syncCitoyens(String token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final unsynced = await localDb.query(
      'citoyens',
      where: 'synced = ?',
      whereArgs: [0],
    );

    for (var citoyen in unsynced) {
      try {
        final response = await dio.post(
          'https://api.recensementpop.bf/citoyens',
          data: citoyen,
        );

        if (response.statusCode == 200) {
          await localDb.update(
            'citoyens',
            {'synced': 1},
            where: 'id = ?',
            whereArgs: [citoyen['id']],
          );
        }
      } catch (e) {
        print('Erreur de synchronisation : $e');
      }
    }
  }
}