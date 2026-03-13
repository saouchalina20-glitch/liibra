import 'package:flutter/material.dart';
import '../ core/ app_colors.dart';
import '../core/app_colors.dart';
import '../auth/client_register_page.dart';
import 'lawyer_register_page.dart';

class RoleChoosePage extends StatelessWidget {
  const RoleChoosePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إنشاء حساب", style: TextStyle(fontFamily: 'Lora')),
        centerTitle: true,
        backgroundColor: AppColors.cocoa,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "اختر نوع الحساب",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Lora',
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LawyerRegisterPage(),
                ),
              );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: AppColors.camel,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "⚖️ محامي",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Cairo',
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ClientRegisterPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: AppColors.khaki,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "👤 زبون",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Cairo',
                  color: Colors.white,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
