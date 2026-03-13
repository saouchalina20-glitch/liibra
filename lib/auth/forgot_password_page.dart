import 'package:flutter/material.dart';
import '../ core/ app_colors.dart';
import '../core/app_colors.dart';
import 'login_page.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Widget inputField({
    required String hint,
    required IconData icon,
    TextEditingController? controller,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.khaki.withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0,4),
          )
        ],
      ),
      child: TextFormField(
        controller: controller,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'الرجاء إدخال البريد الإلكتروني';
          }
          return null;
        },
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.espresso),
          contentPadding: const EdgeInsets.symmetric(vertical:18, horizontal: 15),
        ),
      ),
    );
  }

  void sendResetLink() {
    if (_formKey.currentState!.validate()) {
      // هنا يمكن ربطه بخدمة إرسال رابط إعادة تعيين كلمة المرور
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني")),
      );
      // بعد الإرسال يمكن العودة إلى صفحة تسجيل الدخول
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.linen,
        appBar: AppBar(
          title: const Text(
            "استعادة كلمة المرور",
            style: TextStyle(fontFamily: 'Cairo', color: Colors.white),
          ),
          backgroundColor: AppColors.espresso,
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.lock_reset,
                  size: 70,
                  color: AppColors.espresso,
                ),
                const SizedBox(height: 20),

                const Text(
                  "نسيت كلمة المرور؟",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.espresso,
                    fontFamily: 'Cairo',
                  ),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "أدخل بريدك الإلكتروني أدناه وسنرسل لك رابط إعادة تعيين كلمة المرور.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.cocoa,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                Form(
                  key: _formKey,
                  child: inputField(
                    hint: "البريد الإلكتروني",
                    icon: Icons.email,
                    controller: emailController,
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.espresso,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: sendResetLink,
                    child: const Text(
                      "إرسال الرابط",
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'Cairo',
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  child: const Text(
                    "العودة لتسجيل الدخول",
                    style: TextStyle(
                      color: AppColors.cocoa,
                      fontFamily: 'Cairo',
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
