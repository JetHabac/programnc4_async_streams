// Use case for retrieving details of a single product by ID.
import 'package:dartz/dartz.dart';
// import 'package:your_project/core/error/failure.dart'; // Stub for Failure class
import 'package:programnc4_async_streams/core/error/failure.dart';
import 'package:programnc4_async_streams/domain/product_catalog/repositories/i_product_repository.dart';

import '../entities/product.dart';

class GetProductDetailsUseCase {
  final IProductRepository repository;

  /// Constructor requires a product repository.
  GetProductDetailsUseCase(this.repository);

  /// Executes the use case to get details for a specific product.
  /// [productId] - ID of the product to retrieve.
  /// Returns Either<Failure, Product>.
  Future<Either<Failure, Product>> call(String productId) {
    return repository.getProductDetails(productId);
  }
}
