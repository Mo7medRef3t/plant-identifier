import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:plant_identifier/domain/entities/plant_identification.dart';
import 'package:plant_identifier/domain/repositories/plant_identification_repository.dart';
import 'package:plant_identifier/main.dart';

class _FakePlantRepository implements PlantIdentificationRepository {
  @override
  Future<PlantIdentification> identify({
    required Uint8List imageBytes,
    required String mimeType,
  }) async {
    throw UnsupportedError('not used in widget test');
  }
}

void main() {
  testWidgets('shows plant identifier home', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(repository: _FakePlantRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Plant Identifier'), findsOneWidget);
    expect(find.text('Select a plant to begin'), findsOneWidget);
  });
}
