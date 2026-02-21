import 'package:flutter/material.dart';

// Constants
const Color kPrimaryGreen = Color(0xFF4CAF50);
const Color kButtonBlue = Color(0xFF5FABE7);

class CompletedAppointmentScreen extends StatelessWidget {
  const CompletedAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Appointments"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: Column(
        children: [
          // --- Green Tab Section ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: kPrimaryGreen,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // "Today" Button
                GestureDetector(
                  onTap: () {
                    // Navigator logic here
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Today", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
                  ),
                ),

                // "Upcoming" Button
                GestureDetector(
                  onTap: () {
                    // Add your MaterialPageRoute to Upcoming here when ready
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Upcoming",
                      style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),

                // "Completed" Button (Selected)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Completed",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),

          // --- Body Content (Empty state) ---
          const Expanded(
            child: Center(
              child: Text(
                "No completed appointments yet",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}