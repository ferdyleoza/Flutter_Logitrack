
import 'package:flutter/material.dart';

class DeliveryItemCard extends StatelessWidget {
  const DeliveryItemCard({super.key});
  @override
  Widget build(BuildContext context) {
    return const Card(
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ListTile(
        leading: Icon(Icons.local_shipping),
        title: Text("INV-2024001"),
        subtitle: Text("Jl. Merdeka No. 10, Bandung"),
        trailing: Text(
          "Proses",
          style: TextStyle(color: Colors.blue),
        ),
      ),
    );
  }
}



class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;

  DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
  });

  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] as int,
      resi: json['resi'] as String,
      penerima: json['penerima'] as String,
      isDelivered: json['is_delivered'] as bool,
    );
  }
}



class PasswordField extends StatefulWidget {
  const PasswordField({super.key});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _isObscure,
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: IconButton(
          icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              _isObscure = !_isObscure;
            });
          },
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password tidak boleh kosong';
        }
        if (value.length < 6) {
          return 'Password minimal 6 karakter';
        }
        return null;
      },
    );
  }
}



class DashboardWithFutureBuilder extends StatefulWidget {
  const DashboardWithFutureBuilder({super.key});

  @override
  State<DashboardWithFutureBuilder> createState() => _DashboardWithFutureBuilderState();
}

class _DashboardWithFutureBuilderState extends State<DashboardWithFutureBuilder> {
  late Future<List<DeliveryTask>> _deliveryTasks;

  @override
  void initState() {
    super.initState();
    _deliveryTasks = _fetchDeliveryTasks();
  }

  Future<List<DeliveryTask>> _fetchDeliveryTasks() async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 2));
    return [
      DeliveryTask(id: 101, resi: "LOG-8821", penerima: "Budi Santoso", isDelivered: false),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: FutureBuilder<List<DeliveryTask>>(
        future: _deliveryTasks,
        builder: (context, snapshot) {
          // 1. ConnectionState.waiting: Menampilkan loading indicator
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          
          // 2. snapshot.hasError: Menampilkan pesan error
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          
          // 3. snapshot.hasData: Menampilkan daftar pengiriman
          if (snapshot.hasData) {
            final tasks = snapshot.data!;
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  title: Text(task.resi),
                  subtitle: Text(task.penerima),
                );
              },
            );
          }
          
          return const Center(child: Text('No data'));
        },
      ),
    );
  }
}
