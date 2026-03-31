import 'dart:convert';
import 'dart:typed_data';

import '../../domain/entities/plant_identification.dart';
import '../../domain/entities/plant_identification_failure.dart';
import '../../domain/repositories/plant_identification_repository.dart';
import '../datasources/plant_identification_remote_datasource.dart';

class PlantIdentificationRepositoryImpl implements PlantIdentificationRepository {
  PlantIdentificationRepositoryImpl(this._remote);

  final PlantIdentificationRemoteDataSource _remote;

  @override
  Future<PlantIdentification> identify({
    required Uint8List imageBytes,
    required String mimeType,
  }) async {
    try {
      var rawText = await _remote.generatePlantJson(
        imageBytes: imageBytes,
        mimeType: mimeType,
      );
      rawText = rawText.replaceAll('```json', '').replaceAll('```', '').trim();

      final data = jsonDecode(rawText) as Map<String, dynamic>;

      if (data['is_plant'] == false) {
        throw const NotAPlantFailure();
      }

      return PlantIdentification(
        commonName: data['common_name'] as String? ?? 'Unknown Plant',
        scientificName: data['scientific_name'] as String? ?? '',
        description: data['description'] as String? ?? '',
        water: data['water'] as String? ?? '-',
        sun: data['sun'] as String? ?? '-',
        soil: data['soil'] as String? ?? '-',
      );
    } on PlantIdentificationFailure {
      rethrow;
    } on FormatException catch (e) {
      throw IdentificationErrorFailure('Invalid response: $e');
    } catch (e) {
      throw IdentificationErrorFailure(e.toString());
    }
  }
}
