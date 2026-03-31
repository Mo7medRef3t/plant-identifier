import 'dart:typed_data';

import 'package:google_generative_ai/google_generative_ai.dart';

import '../../core/config/app_config.dart';
import 'plant_identification_remote_datasource.dart';

class GeminiPlantIdentificationRemoteDataSource
    implements PlantIdentificationRemoteDataSource {
  GeminiPlantIdentificationRemoteDataSource({
    GenerativeModel? model,
  }) : _model = model ??
            GenerativeModel(
              model: 'models/gemini-2.5-flash',
              apiKey: AppConfig.geminiApiKey,
            );

  final GenerativeModel _model;

  static const String _prompt = '''
Analyze this image. If it is NOT a plant, return EXACTLY:
{"is_plant": false}

If it IS a plant, return a JSON object with EXACTLY these keys:
{
  "is_plant": true,
  "common_name": "Short Name",
  "scientific_name": "Scientific Name",
  "description": "2 short sentences describing it.",
  "water": "Short watering instruction",
  "sun": "Short sun instruction",
  "soil": "Short soil instruction"
}
Do not use markdown blocks like ```json. Return ONLY the raw JSON string.
''';

  @override
  Future<String> generatePlantJson({
    required Uint8List imageBytes,
    required String mimeType,
  }) async {
    if (AppConfig.geminiApiKey.isEmpty) {
      throw StateError(
        'GEMINI_API_KEY is not set. Run with: flutter run --dart-define=GEMINI_API_KEY=your_key',
      );
    }

    final response = await _model.generateContent([
      Content.multi([
        TextPart(_prompt),
        DataPart(mimeType, imageBytes),
      ]),
    ]);

    return response.text ?? '{}';
  }
}
