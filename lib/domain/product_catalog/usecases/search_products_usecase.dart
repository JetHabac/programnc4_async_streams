// Use case for searching products by query and filters.
import 'package:dartz/dartz.dart';
// import 'package:your_project/core/error/failure.dart'; // Stub for Failure class
import 'package:programnc4_async_streams/core/error/failure.dart';
import 'package:programnc4_async_streams/domain/product_catalog/repositories/i_product_repository.dart';

import '../entities/product.dart';

class SearchProductsUseCase {
  final IProductRepository repository;

  /// Constructor requires a product repository.
  SearchProductsUseCase(this.repository);

  /// Executes the use case to search products.
  /// [query] - Search text.
  /// [category], [brand], [petType], [size] - Optional filters.
  /// Returns Either<Failure, List<Product>>.
  Future<Either<Failure, List<Product>>> call({
    String? query,
    String? category,
    String? brand,
    String? petType,
    String? size,
  }) {
    return repository.searchProducts(
      query: query,
      category: category,
      brand: brand,
      petType: petType,
      size: size,
    );
  }
}
