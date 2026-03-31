import 'dart:typed_data';

/// Low-level call to the generative API (data layer only).
abstract class PlantIdentificationRemoteDataSource {
  Future<String> generatePlantJson({
    required Uint8List imageBytes,
    required String mimeType,
  });
}
