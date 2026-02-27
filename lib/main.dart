import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'screens/dashboard_screen.dart';
import 'screens/egg_monitoring_screen.dart';
import 'screens/feeding_control_screen.dart';
import 'widgets/bottom_nav.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const PoultrIQApp());
}

class PoultrIQApp extends StatelessWidget {
  const PoultrIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  // ❗ DO NOT make this const
  final screens = [
    const DashboardScreen(),
    const EggMonitoringScreen(),
    FeedingControlScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNav(
        index: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }
}
