import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 2) // مهم: لازم يكون رقم مختلف عن Add_data
// ثم تنفذ هذا في الترمنال flutter pub run build_runner build من اجل يبني ملف user.g.dart بعد الانتهاء من عمل الكلاس وتنفيذ الامر بعد عمل اي تغيرات على الكلاس
class User extends HiveObject {
  @HiveField(0)
  String password;

  User({
    required this.password,
  });
}