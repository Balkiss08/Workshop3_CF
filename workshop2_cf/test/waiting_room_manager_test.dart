import 'package:flutter_test/flutter_test.dart';
import 'package:workshop2_cf/queue_provider.dart';

void main() {
  test('should add a client to the waiting list', () {
    // ARRANGE
    final manager = QueueProvider();

    // ACT
    manager.addClient('John Doe');

    // ASSERT
    expect(manager.clients.length, 1);
    expect(manager.clients.first, 'John Doe');
  });
 test('should remove the first client when nextClient() is called', () {
  final manager = QueueProvider();
  manager.addClient('Client A');
  manager.addClient('Client B');

  manager.nextClient();

  expect(manager.clients.length, 1);
  expect(manager.clients.first, 'Client B');
});

}
