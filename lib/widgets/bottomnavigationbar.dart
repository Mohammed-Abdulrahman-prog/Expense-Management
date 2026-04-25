import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:managementnew2/Loginpage/changepassword.dart';
import 'package:managementnew2/Loginpage/settingpassword.dart';
import 'package:managementnew2/Screens/Budgeting.dart';
import 'package:managementnew2/Screens/add.dart';
import 'package:managementnew2/Screens/home.dart';
import 'package:managementnew2/Screens/statistics.dart';
import 'package:managementnew2/data/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:managementnew2/generated/l10n.dart';

class Bottom extends StatefulWidget {
  final Function(bool) toggleTheme;
  final Function(String) toggleLangue;
  final bool isDarkMode;

  const Bottom({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    required this.toggleLangue,
  });

  @override
  State<Bottom> createState() => _BottomState();
}

class _BottomState extends State<Bottom> {
  final box = Hive.box<User>('userBox');
  int indexColor = 0;
  // ignore: non_constant_identifier_names
  int index_color = 0;
  late bool _isDarkMode;
  String isLangue = 'ar';

  final List screens = [Home(), Statistics(), Home(), Statistics()];

  // SqlDB sqlDB = SqlDB();
  // ignore: non_constant_identifier_names
  List Screen = [Home(), Statistics(), Home(), Statistics()];

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.isDarkMode;
    _loadLangue();
  }

  // تحميل الثيم من SharedPreferences عشان بتحديث  قيمة زر الوضع اليلي
  Future<void> _loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    });
  }

  // تحميل اللغة من SharedPreferences
  Future<void> _loadLangue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isLangue = prefs.getString('isLangue') ?? "ar";
    });
  }

  Future<bool> checkUserData() async {
    User? user = box.get('user');
    if (user == null) {
      // إذا لم يكن هناك بيانات، انتقل إلى الصفحة الرئيسية
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).ExpenseManagement),
        backgroundColor: Color(0xff368983),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xff368983)),
              child: Text(
                S.of(context).Setting,
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.add),
              title: Text(S.of(context).Add_expenses),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => Add_Screen(isDarkMode: _isDarkMode),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.attach_money),
              title: Text(S.of(context).Add_a_budget),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => BudgetPage(isDarkMode: _isDarkMode),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.nightlight_round),
              title: Text(S.of(context).NightMode),
              trailing: Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  widget.toggleTheme(
                    value,
                  ); // هذه ستغير الثيم على مستوى التطبيق من خلال الدالة التي تم استقبالها
                  _loadTheme();
                },
              ),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text(S.of(context).Password_settings),
              onTap: () async {
                // ignore: non_constant_identifier_names
                bool CheckUser = await checkUserData();
                if (CheckUser) {
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => SettingPass(
                        toggleTheme: widget.toggleTheme,
                        isDarkMode: widget.isDarkMode,
                        toggleLangue: widget.toggleLangue,
                      ),
                    ),
                  );
                } else {
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ChangePassword(
                        toggleTheme: widget.toggleTheme,
                        isDarkMode: widget.isDarkMode,
                        toggleLangue: widget.toggleLangue,
                      ),
                    ),
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(S.of(context).Language),
              trailing: DropdownButton<String>(
                value: isLangue,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'ar', child: Text('العربية')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      isLangue = value; // ← هذا أهم سطر
                    });
                    widget.toggleLangue(value); // تغيير اللغة على مستوى التطبيق
                  }
                },
              ),
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text(S.of(context).Exit),
              onTap: () {
                Navigator.of(context).pop(); // إغلاق  Drawer
                SystemNavigator.pop(); // الخروج من التطبيق
              },
            ),
          ],
        ),
      ),
      body: Screen[index_color],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => Add_Screen(isDarkMode: _isDarkMode),
            ),
          );
        },
        backgroundColor: Color(0xff368983),
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        child: Padding(
          padding: const EdgeInsets.only(top: 7.5, bottom: 7.5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    index_color = 0;
                  });
                },
                child: Icon(
                  Icons.home,
                  size: 30,
                  color: index_color == 0 ? Color(0xff368983) : Colors.grey,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    index_color = 1;
                  });
                },
                child: Icon(
                  Icons.bar_chart_outlined,
                  size: 30,
                  color: index_color == 1 ? Color(0xff368983) : Colors.grey,
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  setState(() {
                    index_color = 2;
                  });
                },
                child: Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 30,
                  color: index_color == 2 ? Color(0xff368983) : Colors.grey,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    index_color = 3;
                  });
                },
                child: Icon(
                  Icons.person_outlined,
                  size: 30,
                  color: index_color == 3 ? Color(0xff368983) : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Future<bool> checkIfUserExists() async {
  //   List<Map> users = await sqlDB.readDate("SELECT * FROM user");
  //   return users.isNotEmpty;
  // }
}
