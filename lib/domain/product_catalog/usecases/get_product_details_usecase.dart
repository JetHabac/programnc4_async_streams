// Use case for retrieving the full product list from the repository.
import 'package:dartz/dartz.dart';
// import 'package:your_project/core/error/failure.dart'; // Stub for Failure class
import 'package:programnc4_async_streams/core/error/failure.dart';
import 'package:programnc4_async_streams/domain/product_catalog/repositories/i_product_repository.dart';

import '../entities/product.dart';

class GetProductListUseCase {
  final IProductRepository repository;

  /// Constructor requires a product repository.
  GetProductListUseCase(this.repository);

  /// Executes the use case to get the product list.
  /// Returns Either<Failure, List<Product>>.
  Future<Either<Failure, List<Product>>> call() {
    return repository.getProductList();
  }
}
