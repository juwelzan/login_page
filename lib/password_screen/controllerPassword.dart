// ignore_for_file: unnecessary_overrides, prefer_final_fields, file_names, avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ControllerPassword extends GetxController {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confarmPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool uppercase = false.obs;
  RxBool lowercase = false.obs;
  RxBool number = false.obs;
  RxBool lenght = false.obs;
  RxBool special = false.obs;
  RxBool boderError = false.obs;
  RxBool confarmPass = true.obs;
  RxDouble epandBox = 315.0.obs;
  RxBool obscurePassword = true.obs;
  RxBool obscureConformPass = true.obs;

  void passwordValidation() {
    String password = passwordController.text;
    uppercase.value = RegExp(r'[A-Z]').hasMatch(password);
    lowercase.value = RegExp(r'[a-z]').hasMatch(password);
    number.value = RegExp(r'[0-9]').hasMatch(password);
    special.value = RegExp(r'[!@#$%^&*(),.?":{}|<>/]').hasMatch(password);
    lenght.value = (password.length >= 8);
    boderError.value =
        uppercase.value &
        lowercase.value &
        lenght.value &
        special.value &
        number.value;

    formKey.currentState!.validate();
    if (confarmPass.value && boderError.value) {
      epandBox.value = 400.0;
      print(epandBox.value);
    } else if (!confarmPass.value && !boderError.value) {
      epandBox.value = 363.0;
      print(epandBox.value);
    } else {
      epandBox.value = 338.0;
    }
  }

  void conFormPassword() {
    confarmPass.value = passwordController.text == confarmPassword.text;
    if (confarmPass.value && boderError.value) {
      epandBox.value = 400.0;
      print(epandBox.value);
    } else if (!confarmPass.value && !boderError.value) {
      epandBox.value = 363.0;
      print(epandBox.value);
    } else {
      epandBox.value = 338.0;
    }
  }

  void navigators() {
    if (formKey.currentState!.validate() &&
        passwordController.text == confarmPassword.text) {}
  }

  @override
  void onInit() {
    confarmPassword.addListener(conFormPassword);
    passwordController.addListener(passwordValidation);
    super.onInit();
  }

  @override
  void dispose() {
    confarmPassword.removeListener(conFormPassword);
    passwordController.removeListener(passwordValidation);
    passwordController.dispose();
    super.dispose();
  }
}
