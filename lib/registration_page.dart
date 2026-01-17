import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final String baseUrl = "https://68b201eda860fe41fd602800.mockapi.io"; // ضع رابط الـ MockAPI الخاص بك

  Future<void> _registerUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    try {
      // 🔹 حفظ البيانات فقط في registration
      final registrationResponse = await http.post(
        Uri.parse("$baseUrl/registration"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "phone": phoneController.text,
          "fullName": nameController.text,
          "email": email,
          "nationalId": nationalIdController.text,
          "password": password,
        }),
      );

      if (registrationResponse.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ تم إنشاء الحساب بنجاح"), backgroundColor: Colors.green),
        );

        Navigator.pop(context); // يرجعك على صفحة تسجيل الدخول
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("⚠️ فشل في إنشاء الحساب: ${registrationResponse.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ خطأ: $e")),
      );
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
            "إنشاء حساب جديد",
            style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTextField(phoneController, "رقم الهاتف", TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) return "من فضلك أدخل رقم الهاتف";
                      if (!RegExp(r'^[0-9]{11}$').hasMatch(value)) return "رقم الهاتف يجب أن يكون 11 رقمًا";
                      return null;
                    }),
                _buildTextField(nameController, "الاسم الكامل", TextInputType.name,
                    validator: (value) => value == null || value.isEmpty ? "من فضلك أدخل الاسم الكامل" : null),
                _buildTextField(emailController, "البريد الإلكتروني", TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) return "من فضلك أدخل البريد الإلكتروني";
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return "البريد الإلكتروني غير صالح";
                      return null;
                    }),
                _buildTextField(nationalIdController, "الرقم القومي", TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) return "من فضلك أدخل الرقم القومي";
                      if (value.length != 14) return "الرقم القومي يجب أن يكون 14 رقمًا";
                      return null;
                    }),
                _buildPasswordField(
                  passwordController,
                  "كلمة المرور",
                  _obscurePassword,
                      () => setState(() => _obscurePassword = !_obscurePassword),
                ),
                _buildPasswordField(
                  confirmPasswordController,
                  "تأكيد كلمة المرور",
                  _obscureConfirmPassword,
                      () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "من فضلك أدخل تأكيد كلمة المرور";
                    if (value != passwordController.text) return "كلمتا المرور غير متطابقتين";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _registerUser();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text("إنشاء الحساب", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, TextInputType inputType,
      {String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2196F3), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController controller, String hint, bool obscureText, VoidCallback toggleVisibility,
      {String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2196F3), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: IconButton(
            icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF94A3B8)),
            onPressed: toggleVisibility,
          ),
        ),
        validator: validator ??
                (value) {
              if (value == null || value.isEmpty) return "من فضلك أدخل $hint";
              if (value.length < 6) return "كلمة المرور يجب أن تكون على الأقل 6 أحرف";
              return null;
            },
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    nameController.dispose();
    emailController.dispose();
    nationalIdController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
