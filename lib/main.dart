import 'package:flutter/material.dart';

import 'data/datasources/gemini_plant_identification_remote_datasource.dart';
import 'data/repositories/plant_identification_repository_impl.dart';
import 'domain/repositories/plant_identification_repository.dart';
import 'presentation/pages/plant_identifier_page.dart';

void main() {
  final PlantIdentificationRepository repository = PlantIdentificationRepositoryImpl(
    GeminiPlantIdentificationRemoteDataSource(),
  );

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final PlantIdentificationRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plant Identifier',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: PlantIdentifierPage(repository: repository),
    );
  }
}
