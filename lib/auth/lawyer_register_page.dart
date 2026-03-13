import 'package:flutter/material.dart';
import '../ core/ app_colors.dart';
import '../core/app_colors.dart';
class LawyerRegisterPage extends StatefulWidget {
  const LawyerRegisterPage({super.key});

  @override
  State<LawyerRegisterPage> createState() => _LawyerRegisterPageState();
}

class _LawyerRegisterPageState extends State<LawyerRegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final facebookController = TextEditingController();

  String? selectedWilaya;
  String? selectedGrade;
  bool _obscurePassword = true;

  final List<String> grades = [
    "محامي معتمد لدى المحكمة العليا",
    "محامي معتمد لدى المجلس القضائي"
  ];

  final List<String> wilayas = [
    "أدرار","الشلف","الأغواط","أم البواقي","باتنة","بجاية","بسكرة","بشار",
    "البليدة","البويرة","تمنراست","تبسة","تلمسان","تيارت","تيزي وزو","الجزائر",
    "الجلفة","جيجل","سطيف","سعيدة","سكيكدة","سيدي بلعباس","عنابة","قالمة"
  ];

  void register() {
    if (_formKey.currentState!.validate()) {
      if (selectedWilaya == null || selectedGrade == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("الرجاء ملء جميع الاختيارات")),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إنشاء حساب المحامي بنجاح")),
      );
    }
  }

  Widget inputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        obscureText: isPassword ? _obscurePassword : false,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.espresso),
          labelText: label,
          labelStyle: const TextStyle(fontFamily: 'Cairo'),
          filled: true,
          fillColor: AppColors.khaki.withOpacity(0.25),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility : Icons.visibility_off,
              color: AppColors.espresso,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          )
              : null,
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "هذا الحقل مطلوب";
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.linen,
        appBar: AppBar(
          title: const Text(
            "انشاء حساب محامي",
            style: TextStyle(fontFamily: 'Cairo'),
          ),
          centerTitle: true,
          backgroundColor: AppColors.cocoa,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const SizedBox(height: 10),

                // Card لمعلومات المحامي
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          "المعلومات الشخصية",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo',
                            color: AppColors.espresso,
                          ),
                        ),

                        const SizedBox(height: 25),

                        inputField(
                          label: "الاسم الكامل",
                          icon: Icons.person,
                          controller: nameController,
                        ),

                        inputField(
                          label: "البريد الإلكتروني",
                          icon: Icons.email,
                          controller: emailController,
                          type: TextInputType.emailAddress,
                        ),

                        inputField(
                          label: "كلمة المرور",
                          icon: Icons.lock,
                          controller: passwordController,
                          isPassword: true,
                        ),

                        DropdownButtonFormField<String>(
                          value: selectedWilaya,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.location_city,
                              color: AppColors.espresso,
                            ),
                            labelText: "اختر الولاية",
                            filled: true,
                            fillColor: AppColors.khaki.withOpacity(0.25),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          items: wilayas.map((wilaya) {
                            return DropdownMenuItem(
                              value: wilaya,
                              child: Text(
                                wilaya,
                                style: const TextStyle(fontFamily: 'Cairo'),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedWilaya = value;
                            });
                          },
                        ),

                        const SizedBox(height: 18),

                        inputField(
                          label: "رقم الهاتف",
                          icon: Icons.phone,
                          controller: phoneController,
                          type: TextInputType.phone,
                        ),

                        DropdownButtonFormField<String>(
                          value: selectedGrade,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.gavel,
                              color: AppColors.espresso,
                            ),
                            labelText: "اختر الدرجة",
                            filled: true,
                            fillColor: AppColors.khaki.withOpacity(0.25),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          items: grades.map((grade) {
                            return DropdownMenuItem(
                              value: grade,
                              child: Text(
                                grade,
                                style: const TextStyle(fontFamily: 'Cairo'),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedGrade = value;
                            });
                          },
                        ),

                        const SizedBox(height: 18),

                        inputField(
                          label: "عنوان مكتب المحاماة",
                          icon: Icons.location_on,
                          controller: addressController,
                        ),

                        inputField(
                          label: "رابط Facebook (اختياري)",
                          icon: Icons.facebook,
                          controller: facebookController,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.espresso,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "إنشاء الحساب",
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Cairo',
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "لدي حساب بالفعل؟ تسجيل الدخول",
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: AppColors.espresso,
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