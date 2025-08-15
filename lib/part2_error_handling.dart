// lib/part2_error_handling.dart
// Part 2: Error handling with Future

import 'dart:async';

Future<String> fetchDataWithError() async {
  // Simulate a 2s async operation that fails.
  return await Future.delayed(const Duration(seconds: 2), () {
    throw Exception('Simulated network failure'); // <-- error on purpose
  });
}

Future<void> main() async {
  print('Starting Part 2 test...');
  try {
    final result = await fetchDataWithError(); // await a Future
    print('Result: $result'); // (won’t be reached in this demo)
  } on Exception catch (e, st) {
    // Catch and print a friendly error message
    print('Caught error: $e');
    // Optional: log the stack trace for debugging
    // print(st);
  } finally {
    print('Done.');
  }
}
