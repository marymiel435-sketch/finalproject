import 'package:flutter/material.dart';
import 'login_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.admin_panel_settings, color: Colors.red),
                title: Text("System Overview"),
                subtitle: Text("Manage users, riders and deliveries."),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _adminItem(Icons.people, "Manage Customers", Colors.blue),
                  _adminItem(Icons.delivery_dining, "Manage Riders", Colors.green),
                  _adminItem(Icons.assignment, "All Bookings", Colors.orange),
                  _adminItem(Icons.analytics, "Reports", Colors.purple),
                  _adminItem(Icons.settings, "App Settings", Colors.grey),
                  _adminItem(Icons.security, "Security Audit", Colors.red),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adminItem(IconData icon, String label, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
