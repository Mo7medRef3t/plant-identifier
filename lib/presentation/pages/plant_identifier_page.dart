import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/repositories/plant_identification_repository.dart';
import '../controllers/plant_identifier_controller.dart';
import '../widgets/plant_care_card.dart';

class PlantIdentifierPage extends StatefulWidget {
  const PlantIdentifierPage({
    super.key,
    required this.repository,
  });

  final PlantIdentificationRepository repository;

  @override
  State<PlantIdentifierPage> createState() => _PlantIdentifierPageState();
}

class _PlantIdentifierPageState extends State<PlantIdentifierPage> {
  late final PlantIdentifierController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PlantIdentifierController(repository: widget.repository);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final c = _controller;
        return Scaffold(
          backgroundColor: cs.surface,
          appBar: AppBar(
            title: const Text('Plant Identifier', style: TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 260,
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: c.imageBytes != null
                        ? Image.memory(c.imageBytes!, fit: BoxFit.cover)
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.energy_savings_leaf_outlined,
                                size: 50,
                                color: cs.primary.withValues(alpha: 0.5),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Select a plant to begin',
                                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 16),
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: c.loading ? null : () => c.pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text('Camera'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: c.loading ? null : () => c.pickImage(ImageSource.gallery),
                        icon: const Icon(Icons.image_outlined),
                        label: const Text('Gallery'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: (c.loading || c.imageBytes == null) ? null : c.identify,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: c.loading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                        )
                      : const Text('Identify Plant', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 24),
                if (c.errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cs.errorContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: cs.onErrorContainer),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            c.errorMessage!,
                            style: TextStyle(color: cs.onErrorContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (c.plant != null) ...[
                  Center(
                    child: Column(
                      children: [
                        Text(
                          c.plant!.commonName,
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: cs.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            c.plant!.scientificName,
                            style: TextStyle(
                              color: cs.onPrimaryContainer,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Care Guide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: PlantCareCard(
                          icon: Icons.water_drop,
                          title: 'Water',
                          subtitle: c.plant!.water,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PlantCareCard(
                          icon: Icons.wb_sunny,
                          title: 'Sunlight',
                          subtitle: c.plant!.sun,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PlantCareCard(
                          icon: Icons.grass,
                          title: 'Soil',
                          subtitle: c.plant!.soil,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('About this plant', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      c.plant!.description,
                      style: TextStyle(fontSize: 15, height: 1.5, color: cs.onSurface),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
