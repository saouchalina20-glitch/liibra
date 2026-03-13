import 'package:flutter/material.dart';
import '../ core/ app_colors.dart';
import '../core/app_colors.dart';

class ClientRegisterPage extends StatefulWidget {
  const ClientRegisterPage({super.key});

  @override
  State<ClientRegisterPage> createState() => _ClientRegisterPageState();
}

class _ClientRegisterPageState extends State<ClientRegisterPage> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  String? selectedWilaya;
  bool _obscurePassword = true;

  final List<String> wilayas = [
    "أدرار","الشلف","الأغواط","أم البواقي","باتنة","بجاية","بسكرة","بشار",
    "البليدة","البويرة","تمنراست","تبسة","تلمسان","تيارت","تيزي وزو","الجزائر",
    "الجلفة","جيجل","سطيف","سعيدة","سكيكدة","سيدي بلعباس","عنابة","قالمة",
    "قسنطينة","المدية","مستغانم","المسيلة","معسكر","ورقلة","وهران","البيض",
    "إليزي","برج بوعريريج","بومرداس","الطارف","تندوف","تيسمسيلت","الوادي",
    "خنشلة","سوق أهراس","تيبازة","ميلة","عين الدفلى","النعامة","عين تموشنت",
    "غرداية","غليزان","تيميمون","برج باجي مختار","أولاد جلال","بني عباس",
    "عين صالح","عين قزام","تقرت","جانت","المغير","المنيعة"
  ];

  void register() {
    if (_formKey.currentState!.validate()) {

      if (selectedWilaya == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("الرجاء اختيار الولاية")),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إنشاء الحساب بنجاح")),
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
              _obscurePassword
                  ? Icons.visibility
                  : Icons.visibility_off,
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
            "إنشاء حساب زبون",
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

                        inputField(
                          label: "رقم الهاتف",
                          icon: Icons.phone,
                          controller: phoneController,
                          type: TextInputType.phone,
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
