import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:managementnew2/data/model/user.dart';
import 'package:managementnew2/generated/l10n.dart';
import 'package:managementnew2/widgets/bottomnavigationbar.dart';

// ignore: must_be_immutable
class ChangePassword extends StatefulWidget {
  final Function(bool) toggleTheme;
  final Function(String) toggleLangue;
  bool isDarkMode; // حالة الوضع الليلي

  ChangePassword({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    required this.toggleLangue,
  });

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  // ignore: strict_top_level_inference, prefer_typing_uninitialized_variables
  late final boxx;
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();
  bool isPasswordVisible = false; // حالة إخفاء/إظهار كلمة المرور

  @override
  void initState() {
    super.initState();
    boxx = Hive.box<User>('userBox');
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

  Future<void> changePassword() async {
    // التحقق من أن جميع الحقول ممتلئة
    if (oldPasswordController.text.isEmpty ||
        newPasswordController.text.isEmpty ||
        confirmNewPasswordController.text.isEmpty) {
      showSnackBar(S.of(context).Pleasefill);
      return;
    }
    // التحقق من تطابق كلمة المرور الجديدة
    if (newPasswordController.text != confirmNewPasswordController.text) {
      showSnackBar(S.of(context).The_new_password);
      return;
    }
    // جلب كلمة صندوق كلمة المرور
    User? user = boxx.get('user');
    if (user == null) {
      showSnackBar("لا يوجد مستخدم");
      return;
    }
    if (user.password != oldPasswordController.text) {
      showSnackBar(S.of(context).The_old_password);
      return;
    }

    // ✅ تحديث كلمة المرور
    user.password = newPasswordController.text;
    // حفظ التغيير
    await user.save();

    // ignore: use_build_context_synchronously
    showSnackBar(S.of(context).Password_changed);
    oldPasswordController.clear();
    newPasswordController.clear();
    confirmNewPasswordController.clear();
  }

  // حذف كلمة السر بعد التحقق من كلمة المرور
  Future<void> deleteDatabase() async {
    TextEditingController passwordController = TextEditingController();

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            S.of(context).Cancel_login,
            style: TextStyle(
              color: widget.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          backgroundColor: widget.isDarkMode ? Colors.grey[800] : Colors.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).Enter_password,
                style: TextStyle(
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Color(0xff368983)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Color(0xff368983)),
                  ),
                  labelText: S.of(context).Password,
                  labelStyle: TextStyle(
                    color: widget.isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                // جلب المستخدم
                User? user = boxx.get('user');
                // التحقق هل يوجد مستخدم
                if (user == null) {
                  showSnackBar("لا يوجد مستخدم");
                  return;
                }
                // التحقق من كلمة المرور
                if (user.password == passwordController.text) {
                  // حذف المستخدم
                  await boxx.delete('user');
                  // الانتقال الى الصفحة الرئيسية
                  Navigator.pushAndRemoveUntil(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(
                      builder: (context) => Bottom(
                        toggleTheme: widget.toggleTheme,
                        isDarkMode: widget.isDarkMode,
                        toggleLangue: widget.toggleLangue,
                      ),
                    ),
                    (Route<dynamic> route) => false,
                  );
                } else {
                  showSnackBar(S.of(context).Incorrectpassword);
                }
              },
              child: Text(
                S.of(context).Ok,
                style: TextStyle(color: Color(0xff368983)),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                S.of(context).Cancel,
                style: TextStyle(color: Color(0xff368983)),
              ),
            ),
          ],
        );
      },
    );
  }

  // تصميم الحاوية الرئيسية
  // ignore: non_constant_identifier_names
  SingleChildScrollView main_container() {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        height: 450,
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 30),
            _buildPasswordField(
              S.of(context).Old_password,
              oldPasswordController,
            ),
            const SizedBox(height: 30),
            _buildPasswordField(
              S.of(context).NewPassword,
              newPasswordController,
            ),
            const SizedBox(height: 30),
            _buildPasswordField(
              S.of(context).Confirm_new_password,
              confirmNewPasswordController,
            ),
            const SizedBox(height: 30),
            _buildChangePasswordButton(),
            const SizedBox(height: 20),
            _buildCancelLoginButton(),
            const Spacer(),
            // const SizedBox(height: 25),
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

  // بناء زر تغيير كلمة المرور
  Widget _buildChangePasswordButton() {
    return ElevatedButton(
      onPressed: changePassword,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 53, 124, 119),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        S.of(context).Changepassword,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  // بناء زر إلغاء تسجيل الدخول
  Widget _buildCancelLoginButton() {
    return ElevatedButton(
      onPressed: deleteDatabase,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        S.of(context).Cancel_login,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            background_container(context),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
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
                      S.of(context).Changepassword,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.lock_open, color: Colors.white),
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
