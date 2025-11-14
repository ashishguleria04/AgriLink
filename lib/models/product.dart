class Product {
  final String id;
  final String name;
  final String image;
  final double pricePerKg;
  final String farmLocation;
  final String farmerName;
  final String description;
  final bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.pricePerKg,
    required this.farmLocation,
    this.farmerName = 'Local Farmer',
    this.description = '',
    this.isAvailable = true,
  });
}