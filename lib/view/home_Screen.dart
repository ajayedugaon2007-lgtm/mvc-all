import 'package:flutter/material.dart';
import '../routes/app_routes_name.dart';
import '../utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  Widget _buildButton(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      String route,
      ) {
    return Container(
      width: double.infinity,
      height: 70,

      decoration: BoxDecoration(
        color: color,
        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black12,
            blurRadius: 10,
            offset:
            const Offset(0, 5),
          ),
        ],
      ),

      child: InkWell(
        borderRadius:
        BorderRadius.circular(20),

        onTap: () {
          Navigator.pushNamed(
            context,
            route,
          );
        },

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              color:
              AppColors.white,
              size: 30,
            ),

            const SizedBox(
              width: 15,
            ),

            Text(
              title,
              style:
              const TextStyle(
                color:
                AppColors.white,
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Student"),
      ),
      drawer: Drawer(

      ),
      body: Container(
        color:
        AppColors.background,

        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            _buildButton(
              context,
              "All Students",
              Icons.people,
              AppColors.primary,
              AppRoutes.all,
            ),

            const SizedBox(height: 20),

            _buildButton(
              context,
              "Single Student",
              Icons.person,
              AppColors.green,
              AppRoutes.single,
            ),

            const SizedBox(height: 20),

            _buildButton(
              context,
              "Add Student",
              Icons.person_add,
              AppColors.orange,
              AppRoutes.add,
            ),

            const SizedBox(height: 20),

            _buildButton(
              context,
              "Update Student",
              Icons.edit,
              AppColors.purple,
              AppRoutes.update,
            ),

            const SizedBox(height: 20),

            _buildButton(
              context,
              "Delete Student",
              Icons.delete,
              AppColors.red,
              AppRoutes.delete,
            ),
          ],
        ),
      ),
    );
  }
}