import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';

class FeedingControlScreen extends StatelessWidget {
  FeedingControlScreen({super.key});

  /// FIREBASE REFERENCES
  final DatabaseReference commandRef =
  FirebaseDatabase.instance.ref("feed/command");

  final DatabaseReference logsRef =
  FirebaseDatabase.instance.ref("feed/logs");

  /// ONLY 1 OPTION (¼ GRAM)
  final List<double> amounts = [0.25];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TITLE + ADD BUTTON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Feeding Control",
                    style:
                    TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),

                  InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () => _chooseFeedType(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF7A2F),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add,
                          color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              const Text(
                "Manage your feeding schedule",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              /// RECORD LABEL
              const Text(
                "Feeding Records",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              /// FIREBASE LIVE RECORDS
              Expanded(
                child: FirebaseAnimatedList(
                  query: logsRef,
                  reverse: true,
                  defaultChild: const Center(
                    child: Text(
                      "No feeding records yet",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  itemBuilder:
                      (context, snapshot, animation, index) {

                    if (snapshot.value == null) {
                      return const SizedBox();
                    }

                    final data =
                    Map<String, dynamic>.from(
                        snapshot.value as Map);

                    return Container(
                      margin:
                      const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [

                          /// TYPE + TIME
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    data["type"] ==
                                        "manual"
                                        ? Icons.flash_on
                                        : Icons.schedule,
                                    color: const Color(
                                        0xFFFF7A2F),
                                    size: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    data["type"]
                                        .toString()
                                        .toUpperCase(),
                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                data["timestamp"],
                                style:
                                const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),

                          /// AMOUNT DISPLAY
                          Text(
                            data["amount"] == 0.25
                                ? "¼ g"
                                : "${data["amount"]} g",
                            style: const TextStyle(
                              fontWeight:
                              FontWeight.bold,
                              fontSize: 16,
                              color:
                              Color(0xFFFF7A2F),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /* =========================
     SELECT TYPE
  ========================= */
  void _chooseFeedType(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          "Select Feeding Type",
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            ListTile(
              leading: const Icon(Icons.flash_on,
                  color: Color(0xFFFF7A2F)),
              title: const Text("Manual Feeding"),
              onTap: () {
                Navigator.pop(context);
                _manualFeed(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.schedule,
                  color: Color(0xFFFF7A2F)),
              title:
              const Text("Scheduled Feeding"),
              onTap: () {
                Navigator.pop(context);
                _scheduledFeed(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  /* =========================
     MANUAL FEED
  ========================= */
  void _manualFeed(BuildContext context) {
    double selectedAmount = 0.25;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Manual Feed"),
        content: DropdownButton<double>(
          value: selectedAmount,
          isExpanded: true,
          items: const [
            DropdownMenuItem(
              value: 0.25,
              child: Text("¼ g"),
            )
          ],
          onChanged: (v) =>
          selectedAmount = v!,
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              const Color(0xFFFF7A2F),
            ),
            onPressed: () {

              final data = {
                "type": "manual",
                "amount": selectedAmount,
                "timestamp": DateTime.now()
                    .toIso8601String(),
              };

              commandRef.set(data);
              logsRef.push().set(data);

              Navigator.pop(context);
            },
            child: const Text("Dispense"),
          ),
        ],
      ),
    );
  }

  /* =========================
     SCHEDULE FEED
  ========================= */
  void _scheduledFeed(
      BuildContext context) async {

    double selectedAmount = 0.25;
    TimeOfDay selectedTime =
    TimeOfDay.now();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:
        const Text("Scheduled Feed"),
        content: Column(
          mainAxisSize:
          MainAxisSize.min,
          children: [

            ElevatedButton(
              onPressed: () async {
                final time =
                await showTimePicker(
                  context: context,
                  initialTime:
                  selectedTime,
                );

                if (time != null) {
                  selectedTime = time;
                }
              },
              child:
              const Text("Select Time"),
            ),

            const SizedBox(height: 12),

            DropdownButton(
              value: 0.25,
              isExpanded: true,
              items: [
                DropdownMenuItem(
                  value: 0.25,
                  child: Text("¼ g"),
                )
              ],
              onChanged: null,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              const Color(0xFFFF7A2F),
            ),
            onPressed: () {

              final data = {
                "type": "scheduled",
                "amount": selectedAmount,
                "hour":
                selectedTime.hour,
                "minute":
                selectedTime.minute,
                "timestamp":
                DateTime.now()
                    .toIso8601String(),
              };

              commandRef.set(data);
              logsRef.push().set(data);

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}