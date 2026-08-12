class TeppanPackage {
  const TeppanPackage({
    required this.id,
    required this.name,
    required this.description,
    required this.minimumPax,
    required this.pricePerPax,
    required this.features,
    required this.emoji,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final String description;
  final int minimumPax;
  final int pricePerPax;
  final List<String> features;
  final String emoji;
  final String imageAsset;

  int estimateFor(int pax) => pax * pricePerPax;
}
