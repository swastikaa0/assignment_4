import 'package:assignment_four/views/Employee_views.dart';
import 'package:assignment_four/views/Gridview_views.dart';
import 'package:flutter/material.dart';

class DashboardViews extends StatelessWidget {
  const DashboardViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              "Welcome!",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(
              "Select a screen to navigate",
              style: TextStyle(fontSize: 20, color: Colors.blueGrey),
            ),
            SizedBox(height: 32),

             _buildCard(
              context,
              title: 'Employee',
              subtitle: 'View employee records',
              icon: Icons.people_rounded,
              
              onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => EmployeeViews())),
            ),
            const SizedBox(height: 14),
            _buildCard(
              context,
              title: 'GridView',
              subtitle: 'Explore grid layout',
              icon: Icons.grid_view_rounded,
              onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const GridviewViews())),
            )
           
        ],)
      
            ),
          
        );
  }
   Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.blue.shade700, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

