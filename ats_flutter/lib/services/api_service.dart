import 'package:logitrack/models/delivery_task.dart';


class ApiService {
  // Simulasi delay network
  static Future<void> _simulateNetworkDelay() async {
    await Future.delayed(const Duration(seconds: 2));  // 2 detik delay
  }

  // Mock data JSON sesuai format yang diminta
  static final List<Map<String, dynamic>> _mockData = [
    {
      "id": 101,
      "resi": "LOG-8821",
      "penerima": "Budi Santoso",
      "is_delivered": false
    },
    {
      "id": 102,
      "resi": "INV-2024001",
      "penerima": "Siti Nurhaliza",
      "is_delivered": true          // Status: sudah terkirim
    },
    {
      "id": 103,
      "resi": "LOG-8822",
      "penerima": "Ahmad Wijaya",
      "is_delivered": false
    },
    {
      "id": 104,
      "resi": "INV-2024002",
      "penerima": "Rina Kartika",
      "is_delivered": true
    },
    {
      "id": 105,
      "resi": "LOG-8823",
      "penerima": "Dedi Supardi",
      "is_delivered": false
    },
  ];

  // Method untuk mengambil data delivery tasks
  static Future<List<DeliveryTask>> getDeliveryTasks() async {
    try {
      // Simulasi network delay
      await _simulateNetworkDelay();
      
      // Simulasi kemungkinan error (uncomment untuk test error handling)
      // if (DateTime.now().millisecond % 3 == 0) {
      //   throw Exception('Network error: Unable to connect to server');
      // }
      
      // Parse mock data ke model DeliveryTask
      final List<DeliveryTask> tasks = _mockData
          .map((json) => DeliveryTask.fromJson(json))
          .toList();
      
      return tasks;
    } catch (e) {
      throw Exception('Gagal mengambil data: $e');
    }
  }

  // Method untuk mengambil detail task berdasarkan ID
  static Future<DeliveryTask> getDeliveryTaskById(int id) async {
    try {
      await _simulateNetworkDelay();
      
      final taskData = _mockData.firstWhere(
        (data) => data['id'] == id,
        orElse: () => throw Exception('Task dengan ID $id tidak ditemukan'),
      );
      
      return DeliveryTask.fromJson(taskData);
    } catch (e) {
      throw Exception('Gagal mengambil detail task: $e');
    }
  }

  // Method untuk update status delivery
  static Future<bool> updateDeliveryStatus(int id, bool isDelivered) async {
    try {
      await _simulateNetworkDelay();
      
      final index = _mockData.indexWhere((data) => data['id'] == id);
      if (index != -1) {
        _mockData[index]['is_delivered'] = isDelivered;
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Gagal update status: $e');
    }
  }
}
