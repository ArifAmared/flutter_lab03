import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Login UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ใช้ TextEditingController เพื่อจัดการค่าที่ผู้ใช้กรอก
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    // ฟังก์ชันที่จำลองการกดปุ่ม Login
    void login() {
      final String username = usernameController.text;
      final String password = passwordController.text;

      // ในแอปจริง คุณจะส่งค่าเหล่านี้ไปยัง API/Backend
      print('Username: $username');
      print('Password: $password');

      // ตัวอย่างการแสดงข้อความง่ายๆ
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Attempting to log in with Username: $username'),
          duration: const Duration(seconds: 2),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView( // ช่วยให้เลื่อนได้เมื่อแป้นพิมพ์ขึ้นมา
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // ส่วนหัว/โลโก้ (เพิ่มรูปภาพโลโก้ได้ที่นี่)
              const Icon(
                Icons.lock_person,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 48.0),

              // ช่องกรอก Username
              TextField(
                controller: usernameController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Username or Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 16.0),

              // ช่องกรอก Password
              TextField(
                controller: passwordController,
                obscureText: true, // ซ่อนข้อความสำหรับ Password
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 32.0),

              // ปุ่ม Login
              ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'LOG IN',
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16.0),
              
              // ตัวอย่างข้อความอื่นๆ
              TextButton(
                onPressed: () {
                  print('Forgot Password pressed');
                },
                child: const Text('Forgot Password?'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}