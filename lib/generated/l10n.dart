// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Flutter Localization`
  String get title {
    return Intl.message(
      'Flutter Localization',
      name: 'title',
      desc: '',
      args: [],
    );
  }

  /// `mohammed`
  String get fristname {
    return Intl.message('mohammed', name: 'fristname', desc: '', args: []);
  }

  /// `abdulrahman`
  String get scondename {
    return Intl.message('abdulrahman', name: 'scondename', desc: '', args: []);
  }

  /// `Transactions History`
  String get TransHistory {
    return Intl.message(
      'Transactions History',
      name: 'TransHistory',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get Seeall {
    return Intl.message('See all', name: 'Seeall', desc: '', args: []);
  }

  /// `Good afternoon`
  String get Goodafternoon {
    return Intl.message(
      'Good afternoon',
      name: 'Goodafternoon',
      desc: '',
      args: [],
    );
  }

  /// `Hope you are doing great`
  String get Hope {
    return Intl.message(
      'Hope you are doing great',
      name: 'Hope',
      desc: '',
      args: [],
    );
  }

  /// `Total Balance`
  String get TotalBalance {
    return Intl.message(
      'Total Balance',
      name: 'TotalBalance',
      desc: '',
      args: [],
    );
  }

  /// `Income`
  String get Income {
    return Intl.message('Income', name: 'Income', desc: '', args: []);
  }

  /// `Expenses`
  String get Expenses {
    return Intl.message('Expenses', name: 'Expenses', desc: '', args: []);
  }

  /// `Statistics`
  String get Statistics {
    return Intl.message('Statistics', name: 'Statistics', desc: '', args: []);
  }

  /// `Top Spending`
  String get TopSpending {
    return Intl.message(
      'Top Spending',
      name: 'TopSpending',
      desc: '',
      args: [],
    );
  }

  /// `There is a pre-stored budget value for this item.`
  String get Thereis {
    return Intl.message(
      'There is a pre-stored budget value for this item.',
      name: 'Thereis',
      desc: '',
      args: [],
    );
  }

  /// `The budget was successfully deleted.`
  String get Thebudget {
    return Intl.message(
      'The budget was successfully deleted.',
      name: 'Thebudget',
      desc: '',
      args: [],
    );
  }

  /// `Budget`
  String get Budget {
    return Intl.message('Budget', name: 'Budget', desc: '', args: []);
  }

  /// `All Budgets`
  String get AllBudgets {
    return Intl.message('All Budgets', name: 'AllBudgets', desc: '', args: []);
  }

  /// `closing`
  String get closing {
    return Intl.message('closing', name: 'closing', desc: '', args: []);
  }

  /// `Show All Budgets`
  String get ShowAllBudgets {
    return Intl.message(
      'Show All Budgets',
      name: 'ShowAllBudgets',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get Delete {
    return Intl.message('Delete', name: 'Delete', desc: '', args: []);
  }

  /// `Save`
  String get Save {
    return Intl.message('Save', name: 'Save', desc: '', args: []);
  }

  /// `Name`
  String get Name {
    return Intl.message('Name', name: 'Name', desc: '', args: []);
  }

  /// `Adding budgeting`
  String get Addingbudgeting {
    return Intl.message(
      'Adding budgeting',
      name: 'Addingbudgeting',
      desc: '',
      args: [],
    );
  }

  /// `The amount entered exceeds the specified budget`
  String get The_amount_entered {
    return Intl.message(
      'The amount entered exceeds the specified budget',
      name: 'The_amount_entered',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get Date {
    return Intl.message('Date', name: 'Date', desc: '', args: []);
  }

  /// `How`
  String get How {
    return Intl.message('How', name: 'How', desc: '', args: []);
  }

  /// `amount`
  String get amount {
    return Intl.message('amount', name: 'amount', desc: '', args: []);
  }

  /// `explain`
  String get explain {
    return Intl.message('explain', name: 'explain', desc: '', args: []);
  }

  /// `Do you want to add a budget for this category?    Yes`
  String get Do_you_want_to_add {
    return Intl.message(
      'Do you want to add a budget for this category?    Yes',
      name: 'Do_you_want_to_add',
      desc: '',
      args: [],
    );
  }

  /// `Adding`
  String get Adding {
    return Intl.message('Adding', name: 'Adding', desc: '', args: []);
  }

  /// `Warning Notification`
  String get WarningNotification {
    return Intl.message(
      'Warning Notification',
      name: 'WarningNotification',
      desc: '',
      args: [],
    );
  }

  /// `Your expenses have become greater than your income S`
  String get Your_expenses_have {
    return Intl.message(
      'Your expenses have become greater than your income S',
      name: 'Your_expenses_have',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in all fields`
  String get Pleasefill {
    return Intl.message(
      'Please fill in all fields',
      name: 'Pleasefill',
      desc: '',
      args: [],
    );
  }

  /// `The new password does not match`
  String get The_new_password {
    return Intl.message(
      'The new password does not match',
      name: 'The_new_password',
      desc: '',
      args: [],
    );
  }

  /// `The old password is incorrect`
  String get The_old_password {
    return Intl.message(
      'The old password is incorrect',
      name: 'The_old_password',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get Password_changed {
    return Intl.message(
      'Password changed successfully',
      name: 'Password_changed',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while changing the password`
  String get An_error_occurred {
    return Intl.message(
      'An error occurred while changing the password',
      name: 'An_error_occurred',
      desc: '',
      args: [],
    );
  }

  /// `Cancel login`
  String get Cancel_login {
    return Intl.message(
      'Cancel login',
      name: 'Cancel_login',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password:`
  String get Enter_password {
    return Intl.message(
      'Enter your password:',
      name: 'Enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get Password {
    return Intl.message('Password', name: 'Password', desc: '', args: []);
  }

  /// `Incorrect password`
  String get Incorrectpassword {
    return Intl.message(
      'Incorrect password',
      name: 'Incorrectpassword',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get Ok {
    return Intl.message('Ok', name: 'Ok', desc: '', args: []);
  }

  /// `Cancel`
  String get Cancel {
    return Intl.message('Cancel', name: 'Cancel', desc: '', args: []);
  }

  /// `Old password`
  String get Old_password {
    return Intl.message(
      'Old password',
      name: 'Old_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get NewPassword {
    return Intl.message(
      'New Password',
      name: 'NewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password saved successfully`
  String get Passwordsavedsuccess {
    return Intl.message(
      'Password saved successfully',
      name: 'Passwordsavedsuccess',
      desc: '',
      args: [],
    );
  }

  /// `Password does not match`
  String get Password_does_not {
    return Intl.message(
      'Password does not match',
      name: 'Password_does_not',
      desc: '',
      args: [],
    );
  }

  /// `Save password`
  String get Save_password {
    return Intl.message(
      'Save password',
      name: 'Save_password',
      desc: '',
      args: [],
    );
  }

  /// `Add Password`
  String get AddPassword {
    return Intl.message(
      'Add Password',
      name: 'AddPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get Confirm_new_password {
    return Intl.message(
      'Confirm new password',
      name: 'Confirm_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get Changepassword {
    return Intl.message(
      'Change password',
      name: 'Changepassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get Please_enter_password {
    return Intl.message(
      'Please enter your password',
      name: 'Please_enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Login successfully`
  String get Login_successfully {
    return Intl.message(
      'Login successfully',
      name: 'Login_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get Sign_in {
    return Intl.message('Sign in', name: 'Sign_in', desc: '', args: []);
  }

  /// `Confirm Password`
  String get Confirm_Password {
    return Intl.message(
      'Confirm Password',
      name: 'Confirm_Password',
      desc: '',
      args: [],
    );
  }

  /// `Expense Management`
  String get ExpenseManagement {
    return Intl.message(
      'Expense Management',
      name: 'ExpenseManagement',
      desc: '',
      args: [],
    );
  }

  /// `Setting`
  String get Setting {
    return Intl.message('Setting', name: 'Setting', desc: '', args: []);
  }

  /// `Add expenses`
  String get Add_expenses {
    return Intl.message(
      'Add expenses',
      name: 'Add_expenses',
      desc: '',
      args: [],
    );
  }

  /// `Add a budget`
  String get Add_a_budget {
    return Intl.message(
      'Add a budget',
      name: 'Add_a_budget',
      desc: '',
      args: [],
    );
  }

  /// `Night Mode`
  String get NightMode {
    return Intl.message('Night Mode', name: 'NightMode', desc: '', args: []);
  }

  /// `Password settings`
  String get Password_settings {
    return Intl.message(
      'Password settings',
      name: 'Password_settings',
      desc: '',
      args: [],
    );
  }

  /// `Exit`
  String get Exit {
    return Intl.message('Exit', name: 'Exit', desc: '', args: []);
  }

  /// `Language`
  String get Language {
    return Intl.message('Language', name: 'Language', desc: '', args: []);
  }

  // skipped getter for the '' key
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
