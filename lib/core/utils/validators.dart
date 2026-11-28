import 'package:flutter/material.dart';

class Validators {
  static final RegExp _nameRegex = RegExp(r"^[a-zA-Z\u0600-\u06FF\s\-'\.]+$");
  static final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'please enter your email';
    }
    if (!_emailRegex.hasMatch(value)) {
      return 'invalid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'please enter password';
    }
    if (value.length < 8) {
      return 'password should be at least 8 characters';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'please enter your name';
    }
    if (!_nameRegex.hasMatch(value)) {
      return 'invalid name';
    }
    return null;
  }
}