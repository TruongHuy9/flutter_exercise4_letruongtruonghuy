import 'package:flutter/material.dart';
import 'Ex/Ex1_list_view.dart';
import 'Ex/Ex2_Grid_View.dart';
import 'Ex/Ex3_Shared_Preferences.dart';
import 'Ex/Ex4_Asynchronous_Programming.dart';
import 'Ex/Ex5_Isolate.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Column(
        children: [
          _header(),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _item(context, "List View", Icons.people, const ContactScreen()),
                _item(context, "Grid View", Icons.grid_view, GridScreen()),
                _item(context, "Shared Preferences", Icons.save, const PrefScreen()),
                _item(context, "Async", Icons.sync, const AsyncScreen()),
                _item(context, "Isolate", Icons.calculate, const IsolateScreen()),
                _item(context, "Isolate Sum", Icons.calculate, const IsolateSumScreen()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 20, bottom: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: const Text(
        "WEEK 4",
        style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _item(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}