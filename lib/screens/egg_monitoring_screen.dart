import 'package:flutter/material.dart';

class EggMonitoringScreen extends StatelessWidget {
  const EggMonitoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int totalEggs = 0;
    List eggLogs = [];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Egg Monitoring",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Text("No data yet", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1DC),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total Eggs Collected",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("$totalEggs",
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF7A2F))),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: eggLogs.isEmpty
                  ? const Center(
                child: Text(
                  "No egg detections yet",
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: eggLogs.length,
                itemBuilder: (_, i) => Container(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
