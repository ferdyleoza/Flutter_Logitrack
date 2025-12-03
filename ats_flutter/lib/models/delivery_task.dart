
class DeliveryTask {

  final int id;              // ID unik untuk setiap tugas pengiriman
  final String resi;         // Nomor resi pengiriman (contoh: "LOG-8821")
  final String penerima;     // Nama penerima paket (contoh: "Budi Santoso")
  final bool isDelivered;    // Status pengiriman (true = terkirim, false = proses)

  DeliveryTask({
    required this.id,          // ID wajib diisi
    required this.resi,        // Nomor resi wajib diisi
    required this.penerima,    // Nama penerima wajib diisi
    required this.isDelivered, // Status delivery wajib diisi
  });


  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] as int,                      // Parse ID dari JSON ke int
      resi: json['resi'] as String,               // Parse nomor resi ke String
      penerima: json['penerima'] as String,       // Parse nama penerima ke String
      isDelivered: json['is_delivered'] as bool,  // Parse status delivery ke bool (snake_case!)
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,                    // Convert ID ke JSON
      'resi': resi,                // Convert nomor resi ke JSON
      'penerima': penerima,        // Convert nama penerima ke JSON
      'is_delivered': isDelivered, // Convert status delivery ke JSON (snake_case!)
    };
  }

  @override
  String toString() {
    return 'DeliveryTask(id: $id, resi: $resi, penerima: $penerima, isDelivered: $isDelivered)';
  }
}
