import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  static final DatabaseReference _db =
  FirebaseDatabase.instance.ref();

  // TEST WRITE (IMPORTANT)
  static Future<void> testConnection() async {
    await _db.child("system").set({
      "status": "connected",
      "time": DateTime.now().toIso8601String(),
    });
  }

  // MANUAL FEED
  static Future<void> sendManualFeed(double amount) async {
    await _db.child("feed/command").set({
      "type": "manual",
      "amount": amount,
      "timestamp": DateTime.now().toIso8601String(),
    });
  }

  // SCHEDULED FEED
  static Future<void> addSchedule(String time, double amount) async {
    await _db.child("feed/schedules").push().set({
      "time": time,
      "amount": amount,
      "enabled": true,
    });
  }
}
