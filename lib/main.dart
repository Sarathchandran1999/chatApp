import 'package:flutter/material.dart';
import 'screens/main_screen.dart';
import 'package:get/get.dart';
import 'services/chat_storage_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Chat App',
      home:  MainScreen(),
      initialBinding: BindingsBuilder(() {
        Get.put(ChatStorageService());
      }),
    );
  }
}
