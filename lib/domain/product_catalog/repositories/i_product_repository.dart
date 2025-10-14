// Abstract repository interface for product catalog operations.
// All methods return Either<Failure, SuccessType> for error handling.
import 'package:dartz/dartz.dart';
// Update the import path below to the correct relative path if needed:
// Update the import path below to the correct relative path if needed:
import 'package:programnc4_async_streams/core/error/failure.dart';

import '../entities/product.dart';

// import 'package:your_project/core/error/failure.dart'; // Stub for Failure class

abstract class IProductRepository {
  /// Gets the list of all products in the catalog.
  Future<Either<Failure, List<Product>>> getProductList();

  /// Gets details for a specific product by its ID.
  Future<Either<Failure, Product>> getProductDetails(String productId);

  /// Searches products by query, category, brand, pet type, or size.
  Future<Either<Failure, List<Product>>> searchProducts({
    String? query,
    String? category,
    String? brand,
    String? petType,
    String? size,
  });
}
