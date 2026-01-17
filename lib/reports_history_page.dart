import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ReportsHistoryPage extends StatefulWidget {
  const ReportsHistoryPage({super.key});

  @override
  State<ReportsHistoryPage> createState() => _ReportsHistoryPageState();
}

class _ReportsHistoryPageState extends State<ReportsHistoryPage> {
  List<dynamic> reports = [];
  bool isLoading = true;

  // ✅ Replace with your MockAPI endpoint
  final String apiUrl = "https://68b201eda860fe41fd602800.mockapi.io/reports";

  @override
  void initState() {
    super.initState();
    fetchReports();
  }

  Future<void> fetchReports() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        setState(() {
          reports = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F5FB),
        appBar: AppBar(
          title: const Text(
            "تاريخ البلاغات",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF666666)),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : reports.isEmpty
            ? const Center(child: Text("لا يوجد بلاغات"))
            : SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "كل البلاغات",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF666666),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              ...reports.map((report) {
                return ReportCard(
                  title: report["title"]?.toString() ?? "بلاغ",
                  date: report["date"]?.toString() ?? "غير محدد",
                  status: report["status"]?.toString() ?? "غير معروف",
                  statusColor:
                  _getStatusColor(report["status"]?.toString()),
                  icon: _getIcon(report["title"]?.toString()),
                  iconColor:
                  _getIconColor(report["title"]?.toString()),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Helper for status color
  Color _getStatusColor(String? status) {
    switch (status) {
      case "قيد التنفيذ":
        return const Color(0xFF2196F3);
      case "مكتمل":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // ✅ Helper for icon
  dynamic _getIcon(String? title) {
    switch (title) {
      case "إسعاف":
        return Icons.local_hospital; // ambulance
      case "مطافي":
        return Icons.local_fire_department; // fire department 🔥
      case "نجدة":
        return Icons.shield; // police/emergency
      default:
        return Icons.report;
    }
  }

  // ✅ Helper for icon color
  Color _getIconColor(String? title) {
    switch (title) {
      case "إسعاف":
        return const Color(0xFF4F96FF);
      case "مطافي":
        return const Color(0xFFFF7B54);
      case "نجدة":
        return const Color(0xFF4F96FF);
      default:
        return Colors.grey;
    }
  }
}

class ReportCard extends StatelessWidget {
  final String title;
  final String date;
  final String status;
  final Color statusColor;
  final IconData icon;
  final Color iconColor;

  const ReportCard({
    super.key,
    required this.title,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.1),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        subtitle: Text(
          date,
          style: const TextStyle(
            color: Color(0xFF666666),
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
