// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:managementnew2/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BudgetPage extends StatefulWidget {
  final bool isDarkMode; // نمرر الوضع الليلي
  const BudgetPage({super.key, required this.isDarkMode});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  String? selectedItem;
  bool get _isDarkMode => widget.isDarkMode; // نستخدم Getter
  final TextEditingController budgetController = TextEditingController();
  final List<String> _items = [
    'food',
    "Transfer",
    "Transportation",
    "Education",
  ];
  Map<String, String> budgets = {};

  @override
  void initState() {
    super.initState();
    loadBudgets();
  }

  Future<void> loadBudgets() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      for (var item in _items) {
        budgets[item] = prefs.getString(item) ?? "";
      }
    });
  }

  Future<void> saveBudget() async {
    if (selectedItem == null || budgetController.text.isEmpty) return;

    // التحقق من وجود قيمة ميزانية مخزنة مسبقًا
    if (budgets[selectedItem!]!.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.of(context).Thereis),
          backgroundColor: const Color.fromARGB(255, 54, 158, 244),
        ),
      );
      return; // إيقاف العملية إذا كانت القيمة موجودة
    }

    String budget = budgetController.text;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(selectedItem!, budget);
    setState(() {
      budgets[selectedItem!] = budget;
    });
    budgetController.clear();
  }

  Future<void> deleteBudget() async {
    if (selectedItem == null) return;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(selectedItem!);
    setState(() {
      budgets[selectedItem!] = "";
    });
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // ignore: use_build_context_synchronously
        content: Text(S.of(context).Thebudget),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode
          ? Colors.grey.shade900
          : Colors.grey.shade100,
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            background_container(context),
            Positioned(top: 120, child: main_container()),
          ],
        ),
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Container main_container() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: _isDarkMode ? Colors.grey.shade800 : Colors.white,
      ),
      height: 550,
      width: 340,
      child: Column(
        children: [
          SizedBox(height: 50),
          name(),
          SizedBox(height: 30),
          budgetInput(),
          SizedBox(height: 30),
          // زر Save و Delete جنبًا إلى جنب
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              save(),
              SizedBox(width: 20), // تباعد بين الأزرار
              deleteButton(),
            ],
          ),
          SizedBox(height: 20),
          // زر Show All Budgets أسفل الأزرار السابقة
          showAllBudgets(),
          SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget budgetInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        keyboardType: TextInputType.number,
        controller: budgetController,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          labelText: S.of(context).Budget,
          labelStyle: TextStyle(fontSize: 17, color: Colors.grey.shade500),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 2, color: Color(0xffC5C5C5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 2, color: Color(0xff368983)),
          ),
        ),
      ),
    );
  }

  Widget showAllBudgets() {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(S.of(context).AllBudgets),
              content: SingleChildScrollView(
                child: Column(
                  children: _items.map((item) {
                    return ListTile(
                      title: Text(item),
                      trailing: Text(budgets[item] ?? "0"),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(S.of(context).closing),
                ),
              ],
            );
          },
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 139, 146, 146),
      ),
      child: Text(
        S.of(context).ShowAllBudgets,
        style: TextStyle(
          color: Colors.white,
          fontFamily: 'f',
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget deleteButton() {
    return GestureDetector(
      onTap: selectedItem != null && budgets[selectedItem!]!.isNotEmpty
          ? deleteBudget
          : null,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: selectedItem != null && budgets[selectedItem!]!.isNotEmpty
              ? const Color.fromARGB(255, 105, 66, 48)
              : const Color.fromARGB(255, 212, 212, 212),
        ),
        width: 120,
        height: 50,
        child: Text(
          S.of(context).Delete,
          style: TextStyle(
            fontFamily: 'f',
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  GestureDetector save() {
    return GestureDetector(
      onTap: saveBudget,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Color.fromARGB(255, 125, 148, 147),
        ),
        width: 120,
        height: 50,
        child: Text(
          S.of(context).Save,
          style: TextStyle(
            fontFamily: 'f',
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  Padding name() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        width: 300,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 2, color: Color(0xffC5C5C5)),
        ),
        child: DropdownButton<String>(
          value: selectedItem,
          onChanged: ((value) {
            setState(() {
              selectedItem = value!;
            });
          }),
          items: _items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Container(
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                          child: Image.asset('images/$e.png'),
                        ),
                        SizedBox(width: 10),
                        Text(e, style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
          selectedItemBuilder: (BuildContext context) => _items
              .map(
                (e) => Row(
                  children: [
                    SizedBox(width: 42, child: Image.asset('images/$e.png')),
                    SizedBox(width: 5),
                    Text(e),
                  ],
                ),
              )
              .toList(),
          hint: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              S.of(context).Name,
              style: TextStyle(color: Colors.grey),
            ),
          ),
          dropdownColor: Colors.white,
          isExpanded: true,
          underline: Container(),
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
          height: 240,
          decoration: BoxDecoration(
            color: Color(0xff368983),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 40),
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
                      S.of(context).Addingbudgeting,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.account_balance, color: Colors.white),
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
