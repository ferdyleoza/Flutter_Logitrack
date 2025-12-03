import 'package:flutter_test/flutter_test.dart';
import 'package:logitrack/models/delivery_task.dart';

void main() {
  // Group test untuk mengorganisir test cases yang terkait dengan DeliveryTask
  group('DeliveryTask Model Tests', () {
    test('should create DeliveryTask from JSON correctly', () {
      // Arrange
      final json = {
        'id': 101,
        'resi': 'LOG-8821',
        'penerima': 'Budi Santoso',
        'is_delivered': false,
      };

      // ACT: Menjalankan method yang akan ditest (fromJson factory method)
      final task = DeliveryTask.fromJson(json);

      // Assert
      expect(task.id, 101);
      expect(task.resi, 'LOG-8821');
      expect(task.penerima, 'Budi Santoso');
      expect(task.isDelivered, false);
    });

    test('should convert DeliveryTask to JSON correctly', () {
      
      // ARRANGE: Membuat object DeliveryTask dengan data test
      final task = DeliveryTask(
        id: 102,
        resi: 'INV-2024001',
        penerima: 'Siti Nurhaliza',
        isDelivered: true,
      );

      // ACT: Menjalankan method yang akan ditest (toJson method)
      final json = task.toJson();

      // Assert
      expect(json['id'], 102);
      expect(json['resi'], 'INV-2024001');
      expect(json['penerima'], 'Siti Nurhaliza');
      expect(json['is_delivered'], true);
    });
  });
}
