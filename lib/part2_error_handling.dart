// File: lib/part2_error_handling.dart
// Member 3 – Part 2: Graceful error handling with Future and async/await

import 'dart:async';

/// Simulates an asynchronous operation that always fails after a 2-second delay.
Future<String> fetchDataWithError() {
  return Future.delayed(
    const Duration(seconds: 2),
    () => throw Exception('Simulated failure'),
  );
}

/// Calls [fetchDataWithError] and handles any exception that may occur.
/// Uses async-await syntax with try–on–catch to elegantly catch errors.
Future<void> safeFetchAndPrint() async {
  print('Attempting to fetch data...');
  try {
    final result = await fetchDataWithError();
    print('Fetch result: $result');
  } on Exception catch (e) {
    print('Error caught during fetch: $e');
  } finally {
    print('safeFetchAndPrint completed.');
  }
}

/// The entry point of the application.
/// Demonstrates that the asynchronous error does not block continued execution.
void main() {
  safeFetchAndPrint();
  print('Main continues even if fetch fails.');
}
