import 'dart:typed_data';

import '../entities/plant_identification.dart';

/// Contract for identifying a plant from image bytes (domain does not depend on Flutter / Gemini).
abstract class PlantIdentificationRepository {
  Future<PlantIdentification> identify({
    required Uint8List imageBytes,
    required String mimeType,
  });
}
