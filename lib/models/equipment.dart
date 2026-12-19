
class Equipment {
  final String name;
  final String category;
  final int totalQuantity;
  final int availableQuantity;
  final int damagedQuantity;
  final String location;
  final String description;

  Equipment({
    required this.name,
    required this.category,
    required this.totalQuantity,
    required this.availableQuantity,
    required this.damagedQuantity,
    required this.location,
    required this.description,
  });

  int get borrowedQuantity {
    return totalQuantity - availableQuantity - damagedQuantity;
  }

  Equipment copyWith({
    int? totalQuantity,
    int? availableQuantity,
    int? damagedQuantity,
  }) {
    return Equipment(
      name: name,
      category: category,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      damagedQuantity: damagedQuantity ?? this.damagedQuantity,
      location: location,
      description: description,
    );
  }
}

