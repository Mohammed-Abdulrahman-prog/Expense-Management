import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:managementnew2/Loginpage/loginpage.dart';
import 'package:managementnew2/Notification/local_notification_service.dart';
import 'package:managementnew2/data/model/add_date.dart';
import 'package:managementnew2/generated/l10n.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: duplicate_import
import 'generated/l10n.dart';
import 'package:managementnew2/data/model/user.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(AdddataAdapter());
  await Hive.openBox<Add_data>('data');
  Hive.registerAdapter(UserAdapter());
  await Hive.openBox<User>('userBox');
  WidgetsFlutterBinding.ensureInitialized();
  await LocalNotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode =
      false; // هذا هو المتغير الذي يتحكم هل التطبيق في الوضع الليلي أم الوضع العادي
  String isLangue = 'ar';

  @override
  void initState() {
    super.initState();
    _loadTheme();
    _loadLangue();
  }

  // تحميل الثيم من SharedPreferences
  Future<void> _loadTheme() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      });
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  // حفظ الثيم
  Future<void> _saveTheme(bool value) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', value);
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  // تحميل اللغة من SharedPreferences
  Future<void> _loadLangue() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        isLangue = prefs.getString('isLangue') ?? "ar";
      });
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  // حفظ اللغة
  Future<void> _saveLangue(String value) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('isLangue', value);
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  // دالة تغيير الثيم عندما تضغط زر Night Mode تتغير _isDarkMode وتحفظ القيمة
  void toggleTheme(bool value) {
    try {
      if (!mounted) return;
      setState(() {
        _isDarkMode = value;
      });
      _saveTheme(value);
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  // دالة تغيير الثيم عندما تضغط زر Night Mode تتغير _isDarkMode وتحفظ القيمة
  void toggleLangue(String value) {
    try {
      if (!mounted) return;
      setState(() {
        isLangue = value;
        _saveLangue(value);
      });
    } catch (e) {
      // ignore: avoid_print
      print("Errror : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale(isLangue), // لتبديل لغة التطبيق('ar' او 'en')
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: LoginPage(
        toggleTheme:
            toggleTheme, // نمرر مرجع الدالة نفسها يعني رسلنا عنوانها فقط حتى يتم استدعاؤها لاحقًا داخل LoginPage او تغيير الثيم وليس استدعائها للدالة
        isDarkMode: _isDarkMode,
        toggleLangue: toggleLangue,
      ),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          S.of(context).title,
        ), // لاستدعاء النص باستخدام المفتاح الذي في ملف {} intl_
      ),
      drawer: Drawer(),
      body: Row(
        children: [
          Text(S.of(context).fristname, style: TextStyle(fontSize: 30)),
          Padding(
            padding: EdgeInsets.only(
              left: isArabic() ? 0 : 16,
              right: isArabic() ? 16 : 0,
            ),
            child: Text(
              S.of(context).scondename,
              style: TextStyle(fontSize: 30),
            ),
          ),
        ],
      ),
    );
  }
}

// دالة تتحقق من ان اللغة حقي عربية او لا
bool isArabic() {
  // هنا Intl ما بتقدر تستدعي المكتبة حقه تلقائيا لازم تاخذة من ملف l10n.dart
  return Intl.getCurrentLocale() == 'ar';
}


/////////////////////////////////////////////////////////

// import 'package:flutter/foundation.dart' show kIsWeb; // للتحقق من منصة الويب
// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:managementnew2/Loginpage/loginpage.dart';
// import 'package:managementnew2/Notification/local_notification_service.dart';
// import 'package:managementnew2/Screens/home.dart';
// import 'package:managementnew2/data/model/add_date.dart';
// import 'package:managementnew2/generated/l10n.dart';
// import 'package:intl/intl.dart';
// import 'package:managementnew2/widgets/bottomnavigationbar.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // تهيئة Hive لكل من الموبايل والويب
//   await Hive.initFlutter();
//   Hive.registerAdapter(AdddataAdapter());
//   await Hive.openBox<Add_data>('data');

//   // تهيئة الإشعارات فقط على الموبايل
//   if (!kIsWeb) {
//     await LocalNotificationService.init();
//   }

//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   bool _isDarkMode = false;
//   String isLangue = 'ar';

//   @override
//   void initState() {
//     super.initState();
//     _loadTheme();
//     _loadLangue();
//   }

//   Future<void> _loadTheme() async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       setState(() {
//         _isDarkMode = prefs.getBool('isDarkMode') ?? false;
//       });
//     } catch (e) {
//       print("Error loading theme: $e");
//     }
//   }

//   Future<void> _saveTheme(bool value) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isDarkMode', value);
//   }

//   Future<void> _loadLangue() async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       setState(() {
//         isLangue = prefs.getString('isLangue') ?? "ar";
//       });
//     } catch (e) {
//       print("Error loading language: $e");
//     }
//   }

//   Future<void> _saveLangue(String value) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setString('isLangue', value);
//   }

//   void toggleTheme(bool value) {
//     setState(() {
//       _isDarkMode = value;
//     });
//     _saveTheme(value);
//   }

//   void toggleLangue(String value) {
//     setState(() {
//       isLangue = value;
//       _saveLangue(value);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       locale: Locale(isLangue),
//       localizationsDelegates: const [
//         S.delegate,
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],
//       supportedLocales: S.delegate.supportedLocales,
//       theme: ThemeData.light(),
//       darkTheme: ThemeData.dark(),
//       themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
//       home: Bottom(
//           toggleTheme: toggleTheme,
//           isDarkMode: _isDarkMode,
//           toggleLangue: toggleLangue,
//         ) // انتقل إلى الصفحة الرئيسية
//       // LoginPage(
//       //   toggleTheme: toggleTheme,
//       //   isDarkMode: _isDarkMode,
//       //   toggleLangue: toggleLangue,
//       // ),
//     );
//   }
// }

// // دالة للتحقق من اللغة العربية
// bool isArabic() {
//   return Intl.getCurrentLocale() == 'ar';
// }