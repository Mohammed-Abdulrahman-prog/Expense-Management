import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:managementnew2/data/model/user.dart';
// import 'package:managementnew2/Loginpage/database.dart';
import 'package:managementnew2/generated/l10n.dart';
import 'package:managementnew2/widgets/bottomnavigationbar.dart';

class LoginPage extends StatefulWidget {
  final Function(bool)
  toggleTheme; // هنا نعرف الدالة التي ستقوم باستقبالها صفحة الدخول وارسالها لشاشة زر تغير الوضع الليلي لتغير الثيم لان المتحكم في الثيم materalaap في main()
  // ضروري احمل الداله هذي في بعض الصفحات التي توصلنا الى الصفحة التي فيها زر  الوضع اليلي عشان اعدل قيمة هذة الدالة
  final bool isDarkMode;
  final Function(String) toggleLangue;

  const LoginPage({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    required this.toggleLangue,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // ignore: strict_top_level_inference, prefer_typing_uninitialized_variables
  late final boxx;
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false; // حالة إخفاء/إظهار كلمة المرور
  bool isLoading = true; // حالة التحميل

  // عرض رسالة للمستخدم
  void showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // تبديل حالة إخفاء/إظهار كلمة المرور
  void togglePasswordVisibility() {
    // if (!mounted) return;
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  // تسجيل الدخول
  Future<void> login() async {
    if (passwordController.text.isEmpty) {
      showSnackBar(S.of(context).Please_enter_password);
      return;
    }

    User? user = boxx.get('user');
    // التحقق من صحة كلمة المرور
    if (user?.password == passwordController.text) {
      showSnackBar(S.of(context).Login_successfully);
      // الانتقال الى الصفحة الرئيسية
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return Bottom(
              toggleTheme: widget.toggleTheme,
              isDarkMode: widget.isDarkMode,
              toggleLangue: widget.toggleLangue,
            ); // انتقل إلى الصفحة الرئيسية
          },
        ),
      );
    } else {
      showSnackBar(S.of(context).Incorrectpassword);
    }
  }

  Future<void> checkUserData() async {
    User? user = boxx.get('user');

    // if (!mounted) return; // هذا يفحص أن الـ widget ما زال موجودًا في شجرة الـ widgets قبل تنفيذ setState أو Navigator. هذا من اجل مشكلة ما يرضا يعرض على الويب لما استخدمنا Sqflite
    // هذا يمنع Flutter من محاولة تحديث widget تم حذفه بالفعل، وهو أمر قد يحدث على async calls. وأيضًا، استخدمنا WidgetsBinding.instance.addPostFrameCallback عند استدعاء checkUserData() في initState():
    if (user == null) {
      // إذا لم يكن هناك بيانات، انتقل إلى الصفحة الرئيسية
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Bottom(
            toggleTheme: widget.toggleTheme,
            isDarkMode: widget.isDarkMode,
            toggleLangue: widget.toggleLangue,
          ),
        ),
      );
    } else {
      // إذا كان هناك بيانات، قم بإخفاء حالة التحميل
      setState(() {
        isLoading = false;
      });
    }
  }

  // @override
  // void initState() {
  //   super.initState();
  //   // عند تحميل الصفحة، قم بفحص وجود بيانات في جدول user
  //   checkUserData();
  // }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // هذا يؤجل تنفيذ الدالة حتى ينتهي Flutter من بناء الشاشة لأول مرة. وبالتالي أي setState أو Navigator لن يكون أثناء مرحلة build → لا يحدث الخطأ. على الويب عند التحقق من المستخدم
      boxx = Hive.box<User>('userBox');
      checkUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    // ignore: avoid_print
    print("mohamme 1 شاشة الدخول");
    if (isLoading) {
      // ignore: avoid_print
      print("mohamme 2 شاشة الدخول");
      // عرض مؤشر تحميل أثناء الفحص
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            background_container(context),

            SizedBox(
              width: double.infinity,
              height: 150,
              // color: Colors.red,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 25),
                      TextField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          labelText: S.of(context).Password,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              width: 2,
                              color: Color(0xffC5C5C5),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              width: 2,
                              color: Color(0xff368983),
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: togglePasswordVisibility,
                          ),
                        ),
                        obscureText: !isPasswordVisible, // التحكم في إخفاء النص
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff368983),
                        ),
                        child: Text(
                          S.of(context).Sign_in,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'f',
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        S.of(context).Sign_in,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
