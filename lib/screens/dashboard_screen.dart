import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int totalEggs = 0;
    double feedRemaining = 0.0;
    String deviceStatus = "Waiting for device";

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "PoultrIQ",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF7A2F),
              ),
            ),
            const Text("Dashboard", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            card(
              Row(
                children: [
                  const Icon(Icons.wifi_off, color: Colors.grey),
                  const SizedBox(width: 12),
                  Text(deviceStatus,
                      style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                statCard("Today", "0"),
                statCard("This Week", "0"),
                statCard("This Month", "0"),
                statCard("Total Eggs", "$totalEggs"),
              ],
            ),

            const SizedBox(height: 16),

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Feed Status",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Feed Remaining: ${feedRemaining.toStringAsFixed(1)} grams"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget statCard(String label, String value) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        const Icon(Icons.egg),
        const SizedBox(height: 8),
        Text(value,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    ),
  );
}

Widget card(Widget child) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: child,
  );
}
