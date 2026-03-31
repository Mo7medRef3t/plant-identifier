import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/entities/plant_identification.dart';
import '../../domain/entities/plant_identification_failure.dart';
import '../../domain/repositories/plant_identification_repository.dart';

class PlantIdentifierController extends ChangeNotifier {
  PlantIdentifierController({
    required PlantIdentificationRepository repository,
    ImagePicker? imagePicker,
  })  : _repository = repository,
        _picker = imagePicker ?? ImagePicker();

  final PlantIdentificationRepository _repository;
  final ImagePicker _picker;

  Uint8List? imageBytes;
  String? imageMime;
  bool loading = false;
  String? errorMessage;
  PlantIdentification? plant;

  Future<void> pickImage(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1000,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      final mime = file.path.toLowerCase().endsWith('.png') ? 'image/png' : 'image/jpeg';

      imageBytes = bytes;
      imageMime = mime;
      plant = null;
      errorMessage = null;
      notifyListeners();
    } catch (e) {
      errorMessage = 'Error picking image: $e';
      notifyListeners();
    }
  }

  Future<void> identify() async {
    if (imageBytes == null) {
      errorMessage = 'Please select a plant image.';
      notifyListeners();
      return;
    }

    loading = true;
    errorMessage = null;
    plant = null;
    notifyListeners();

    try {
      plant = await _repository.identify(
        imageBytes: imageBytes!,
        mimeType: imageMime ?? 'image/jpeg',
      );
    } on NotAPlantFailure catch (e) {
      errorMessage = e.message;
    } on IdentificationErrorFailure catch (e) {
      errorMessage = e.message;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
