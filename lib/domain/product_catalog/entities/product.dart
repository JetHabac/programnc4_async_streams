// Product entity representing a pet supply item in the catalog.
// Extends Equatable for value comparison.
import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final int stock;
  final String category;
  final String brand;
  final String petType;
  final String size;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.stock,
    required this.category,
    required this.brand,
    required this.petType,
    required this.size,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        price,
        stock,
        category,
        brand,
        petType,
        size,
      ];
}
