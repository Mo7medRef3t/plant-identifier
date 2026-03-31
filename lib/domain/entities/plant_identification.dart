/// Successful plant identification from the model.
class PlantIdentification {
  const PlantIdentification({
    required this.commonName,
    required this.scientificName,
    required this.description,
    required this.water,
    required this.sun,
    required this.soil,
  });

  final String commonName;
  final String scientificName;
  final String description;
  final String water;
  final String sun;
  final String soil;
}
