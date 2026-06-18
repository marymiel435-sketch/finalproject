import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/order_model.dart';
import '../../services/order_service.dart';

class RiderDeliveryHistoryScreen extends StatelessWidget {
  const RiderDeliveryHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderService orderService = OrderService();
    final String? riderId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Delivery History"),
        backgroundColor: const Color(0xFF03A9F4),
        foregroundColor: Colors.white,
      ),
      body: riderId == null
          ? const Center(child: Text("Please login to view history"))
          : StreamBuilder<List<OrderModel>>(
              stream: orderService.getRiderCompletedOrders(riderId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                final orders = snapshot.data ?? [];

                if (orders.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history, size: 80, color: Colors.grey),
                        SizedBox(height: 10),
                        Text("No completed deliveries yet.", style: TextStyle(color: Colors.grey, fontSize: 18)),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    final isPabili = order.type == 'pabili';

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Colors.green,
                          child: Icon(Icons.check, color: Colors.white),
                        ),
                        title: Text(
                          isPabili ? "Pabili: ${order.storeName}" : "Delivery: ${order.packageDescription}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text("Delivered on ${order.createdAt.toString().split(' ')[0]}"),
                        trailing: const Text(
                          "Completed",
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 12),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
