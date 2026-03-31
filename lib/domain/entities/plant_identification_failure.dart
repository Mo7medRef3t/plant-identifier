/// Domain-level failure when identification cannot return a plant.
sealed class PlantIdentificationFailure implements Exception {
  const PlantIdentificationFailure(this.message);
  final String message;
}

/// Image did not contain a recognizable plant.
class NotAPlantFailure extends PlantIdentificationFailure {
  const NotAPlantFailure([super.message = 'We could not detect a plant in this image. Please try another one.']);
}

/// Network, parsing, API, or configuration error.
class IdentificationErrorFailure extends PlantIdentificationFailure {
  const IdentificationErrorFailure(super.message);
}
