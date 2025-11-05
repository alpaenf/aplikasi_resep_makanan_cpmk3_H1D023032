import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/dummy_data.dart';
import '../../../data/models/chef.dart';

class ContactController extends GetxController {
  Chef get chef => DummyData.chef;
  
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();
  
  final formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }

  void sendMessage() {
    if (formKey.currentState!.validate()) {
      Get.snackbar(
        'Berhasil',
        'Pesan Anda telah terkirim!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: const Icon(Icons.check_circle, color: Colors.white),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      
      // Clear form
      nameController.clear();
      emailController.clear();
      messageController.clear();
    }
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Email tidak valid';
    }
    return null;
  }

  String? validateMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Pesan tidak boleh kosong';
    }
    if (value.length < 10) {
      return 'Pesan minimal 10 karakter';
    }
    return null;
  }
}
