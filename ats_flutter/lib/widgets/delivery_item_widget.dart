

import 'package:flutter/material.dart';

/// Widget reusable untuk menampilkan satu item pengiriman

class DeliveryItemWidget extends StatelessWidget {
  final String nomorResi;       
  final String tujuanPengiriman; 
  final String status;           

  /// Constructor dengan parameter required dan optional
  const DeliveryItemWidget({
    super.key,                          
    required this.nomorResi,            
    required this.tujuanPengiriman,     
    this.status = 'Proses',             
  });
  /// Build method untuk membangun UI widget
  @override
  Widget build(BuildContext context) {
    return Card(
      // Margin untuk spacing antar card
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 2.0,                   
      
      // ListTile sebagai layout utama untuk item list
      child: ListTile(
        
        leading: const Icon(
          Icons.local_shipping,         
          color: Colors.blue,           
          size: 32.0,                   
        ),       
        title: Text(
          nomorResi,
          style: const TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 16.0,             
          ),
        ),
        
        
        subtitle: Text(
          tujuanPengiriman,
          style: const TextStyle(
            color: Colors.grey,         
            fontSize: 14.0,             
          ),        ),
        
        
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Text(
            status,                     
            style: const TextStyle(
              color: Colors.blue,       
              fontWeight: FontWeight.w600, 
              fontSize: 12.0,          
            ),
          ),
        ),
      ),
    );
  }
}
