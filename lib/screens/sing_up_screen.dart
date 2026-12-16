import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorTextPassword = '';
  String _errorTextName = '';
  String _errorTextUsername = '';
  bool _obscurePassword = true;

  void _signUp() async {
    final SharedPreferences prefs= await SharedPreferences.getInstance();
    String username = _usernameController.text.trim();
    String name = _nameController.text.trim();
    String password = _passwordController.text.trim();

    if (password.isEmpty||password.length < 8||!password.contains(RegExp(r'[A-Z]'))||!password.contains(RegExp(r'[a-z]'))||
        !password.contains(RegExp(r'[0-9]'))||!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      setState(() {
        _errorTextPassword = 'Minimal 8 karakter, kombinasi [A-Z], [a-z], [0-9], [!@#\\\$%^&*(),.?":{}|<>]';
      });
      return;
    }
    if(username.isEmpty){
      setState(() {
        _errorTextUsername = 'Nama Pengguna field harus diisi';
      });
      return;
    }
    if(name.isEmpty){
      setState(() {
        _errorTextName = 'Nama field harus diisi';
      });
      return;
    }
    if(name.isNotEmpty && username.isNotEmpty && password.isNotEmpty) {
      final key = encrypt.Key.fromLength(32);
      final iv = encrypt.IV.fromLength(16);
      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      final encryptedName = encrypter.encrypt(name, iv: iv);
      final encryptedUsername = encrypter.encrypt(username, iv: iv);
      final encryptedPassword = encrypter.encrypt(password, iv: iv);
    
      prefs.setString('fulname', encryptedName.base64);
      prefs.setString('username', encryptedUsername.base64);
      prefs.setString('password', encryptedPassword.base64);
      prefs.setString('key', key.base64);
      prefs.setString('iv', iv.base64);
    }
    // Lakukan proses pendaftaran di sini (misalnya, simpan data ke database)

    // Setelah berhasil mendaftar, navigasikan ke halaman login atau halaman utama
    Navigator.pushReplacementNamed(context, '/signin');
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('Sign Up'),
      ),
      body: Center(
        child:SingleChildScrollView(
            child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      errorText: _errorTextName.isNotEmpty ? _errorTextName : null,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20.0),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Nama Pengguna',
                      errorText: _errorTextUsername.isNotEmpty ? _errorTextUsername : null,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20.0),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: _errorTextPassword.isNotEmpty ? _errorTextPassword : null,
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  SizedBox(height: 20.0),
                  ElevatedButton(
                    onPressed: _signUp,
                    child: Text('Sign Up'),
                  ),
                  SizedBox(height: 10.0),
                  // TextButton(
                  //   onPressed: () {},
                  //   child: Text('Belum punya akun? Daftar di sini'),
                  // ),
                ],
              )
            ),
          ),
        )
      ),
    );
  }
}