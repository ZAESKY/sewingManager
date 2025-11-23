import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';

import 'login.dart';

void main() {
  runApp(SewingMachineSystemApp());
}

class SewingMachineSystemApp extends StatelessWidget {
  const SewingMachineSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '缝纫机管理系统',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 设置主色调
        primaryColor: Colors.blue[800],
        primarySwatch: Colors.blue,

        // 设置强调色
        colorScheme: ColorScheme.light(
          primary: Colors.blue[800]!,
          secondary: Colors.orangeAccent, // 强调色
        ),
        fontFamily: 'PingFang',
        scaffoldBackgroundColor: Color(0xFFF8F9FC),
        tabBarTheme: const TabBarTheme(dividerColor: Colors.transparent),
      ),
      home: LoginPage(),
    );
  }
}




class Machine {
  final String id;
  final bool online;
  final String serial;
  final String operator;
  final String duration;

  Machine({
    required this.id,
    required this.online,
    required this.serial,
    required this.operator,
    required this.duration,
  });
}

class ProductionTask {
  final String id;
  final String status;
  final String operator;
  final String machine;

  ProductionTask({
    required this.id,
    required this.status,
    required this.operator,
    required this.machine,
  });
}

class SOP {
  final String id;
  final String title;
  final String type;
  final String duration;

  SOP({
    required this.id,
    required this.title,
    required this.type,
    required this.duration,
  });
}