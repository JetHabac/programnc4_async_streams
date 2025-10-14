// lib/core/error/failure.dart

import 'package:equatable/equatable.dart';

/// Base class for failures / errors in domain/data layers.
abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}
