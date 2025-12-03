import 'package:flutter/material.dart';
import 'package:logitrack/models/delivery_task.dart';
import 'package:logitrack/services/api_service.dart';
import 'package:logitrack/widgets/delivery_item_widget.dart';

/// StatefulWidget untuk Dashboard karena perlu mengelola state data
/// dan refresh functionality
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<DeliveryTask>> _deliveryTasks;

  @override
  void initState() {
    super.initState();
    // Memanggil API service untuk mendapatkan data delivery tasks
    _deliveryTasks = ApiService.getDeliveryTasks();
  }

  void _refreshData() {
    setState(() {
      // Membuat Future baru untuk fetch data terbaru dari API
      _deliveryTasks = ApiService.getDeliveryTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard LogiTrack'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue.shade50,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang di LogiTrack',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Kelola tugas pengiriman Anda dengan mudah',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          // Soal 4: FutureBuilder untuk menampilkan data dari API
          Expanded(
            child: FutureBuilder<List<DeliveryTask>>(
              // Future yang akan di-observe untuk perubahan state
              future: _deliveryTasks,
              
              // Builder function yang akan dipanggil setiap kali state Future berubah
              builder: (context, snapshot) {
                // 1. ConnectionState.waiting - Menampilkan loading indicator
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),        // Loading spinner
                        SizedBox(height: 16),              // Spacing
                        Text('Memuat data pengiriman...'), // Loading message
                      ],
                    ),
                  );
                }
                
                // 2. snapshot.hasError - Menampilkan pesan error
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,              // Error icon
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Gagal memuat data: ${snapshot.error}', // Error message
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _refreshData,          // Retry button
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                }
                
                // 3. snapshot.hasData - Menampilkan daftar pengiriman
                if (snapshot.hasData) {
                  final deliveryTasks = snapshot.data!;  // Extract data dari snapshot
                  
                  // Sub-kondisi: Jika data kosong (empty state)
                  if (deliveryTasks.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox,                    // Empty inbox icon
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Tidak ada tugas pengiriman',   // Empty state message
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  // Sub-kondisi: Jika ada data, tampilkan dalam ListView
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    itemCount: deliveryTasks.length,
                    itemBuilder: (context, index) {
                      final task = deliveryTasks[index];
                      return DeliveryItemWidget(
                        nomorResi: task.resi,
                        tujuanPengiriman: 'Penerima: ${task.penerima}',
                        status: task.isDelivered ? 'Terkirim' : 'Proses',
                      );
                    },
                  );
                }
                
                // Fallback jika tidak ada kondisi yang cocok
                return const Center(
                  child: Text('Status tidak diketahui'),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refreshData,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
