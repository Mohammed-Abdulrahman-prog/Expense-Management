import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:managementnew2/Loginpage/loginpage.dart';
import 'package:managementnew2/data/model/user.dart';
import 'package:managementnew2/generated/l10n.dart';

// ignore: must_be_immutable
class SettingPass extends StatefulWidget {
  final Function(bool) toggleTheme;
  final Function(String) toggleLangue;
  bool isDarkMode; // حالة الوضع الليلي

  SettingPass({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    required this.toggleLangue,
  });

  @override
  State<SettingPass> createState() => _SettingPassState();
}

class _SettingPassState extends State<SettingPass> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isPasswordVisible = false; // حالة إخفاء/إظهار كلمة المرور

  @override
  void initState() {
    super.initState();
  }

  // عرض رسالة للمستخدم
  void showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // تبديل حالة إخفاء/إظهار كلمة المرور
  void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  // تصميم الحاوية الرئيسية
  // ignore: non_constant_identifier_names
  SingleChildScrollView main_container() {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        height: 260,
        width: double.infinity,
        // padding: EdgeInsets.symmetric(horizontal: 50),
        child: Column(
          children: [
            const SizedBox(height: 70),
            _buildPasswordField(S.of(context).NewPassword, passwordController),
            const SizedBox(height: 10),
            _buildPasswordField(
              S.of(context).Confirm_new_password,
              confirmPasswordController,
            ),
            const SizedBox(height: 10),
            _buildSaveButton(),
            const Spacer(),
            // const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // بناء حقل إدخال كلمة المرور
  Widget _buildPasswordField(
    String labelText,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
            color: widget.isDarkMode ? Colors.white : Colors.black,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xff368983)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xff368983)),
          ),
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordVisible ? Icons.visibility : Icons.visibility_off,
              color: Color(0xff368983),
            ),
            onPressed: togglePasswordVisibility,
          ),
        ),
        obscureText: !isPasswordVisible,
      ),
    );
  }

  // بناء زر الحفظ
  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: () async {
        if (passwordController.text.isNotEmpty &&
            confirmPasswordController.text.isNotEmpty) {
          if (passwordController.text == confirmPasswordController.text) {
            var box = Hive.box<User>('userBox');
            //  حفظ المستخدم
            await box.put('user', User(password: passwordController.text));

            // ignore: use_build_context_synchronously
            showSnackBar(S.of(context).Passwordsavedsuccess);
            passwordController.clear();
            confirmPasswordController.clear();

            // الانتقال الى صفحة تسجيل الدخول
            Navigator.pushAndRemoveUntil(
              // ignore: use_build_context_synchronously
              context,
              MaterialPageRoute(
                builder: (context) => LoginPage(
                  toggleTheme: widget.toggleTheme,
                  isDarkMode: widget.isDarkMode,
                  toggleLangue: widget.toggleLangue,
                ),
              ),
              (Route<dynamic> route) => false,
            );
          } else {
            showSnackBar(S.of(context).Password_does_not);
          }
        } else {
          showSnackBar(S.of(context).Pleasefill);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff368983),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        S.of(context).Save_password,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ignore: avoid_print
    print("SettingPassword Page");
    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            background_container(context),
            Positioned(
              // top: 100,
              child: main_container(),
            ),
          ],
        ),
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Column background_container(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
            color: Color(0xff368983),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 35),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Text(
                      S.of(context).AddPassword,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.lock, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
