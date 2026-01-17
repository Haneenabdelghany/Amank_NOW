import 'package:flutter/material.dart';
import 'ambulance_request_page.dart'; // Import for ambulance page
import 'fire_department_page.dart'; // Import for fire department page
import 'emergency_request_page.dart'; // Import for emergency page
import 'profile_page.dart'; // Import for profile page
import 'reports_history_page.dart'; // Import for reports history page

class HomePage extends StatefulWidget {
  final String userId; // Add userId parameter

  const HomePage({super.key, required this.userId}); // Make userId required

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Navigate to different pages based on index
    switch (index) {
      case 0:
      // Already on home page
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ReportsHistoryPage(), // Remove userId temporarily
          ),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProfilePage(userId: widget.userId), // Pass userId
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F5FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'أمانك ',
                  style: TextStyle(
                    color: Color(0xFF2196F3),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: 'NOW',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Column(
              children: [
                const SizedBox(height: 35),
                const Text(
                  'كيف يمكننا مساعدتك؟',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildServiceButton(
                        icon: Icons.add,
                        iconColor: const Color(0xFF4F96FF),
                        backgroundColor: const Color(0xFFE6F0FF),
                        label: 'الإسعاف',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AmbulanceRequestPage(), // Remove userId temporarily
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildServiceButton(
                        icon: Icons.local_fire_department,
                        iconColor: const Color(0xFFFF7B54),
                        backgroundColor: const Color(0xFFFFF2EE),
                        label: 'المطافي',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const FireDepartmentPage(), // Remove userId temporarily
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildServiceButton(
                        icon: Icons.shield,
                        iconColor: const Color(0xFF4F96FF),
                        backgroundColor: const Color(0xFFE6F0FF),
                        label: 'النجدة',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const EmergencyRequestPage(), // Remove userId temporarily
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color(0xFF2196F3),
          unselectedItemColor: const Color(0xFF666666),
          backgroundColor: Colors.white,
          elevation: 1,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 25),
              label: 'الصفحة الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment, size: 25),
              label: 'البلاغات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 25),
              label: 'الملف الشخصي',
            ),
          ],
          selectedLabelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildServiceButton({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: 220,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}