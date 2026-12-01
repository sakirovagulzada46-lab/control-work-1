// profile_screen.dart
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ProfileScreen()));

class UserModel {
  String avatarUrl;
  String username;
  String email;
  String phone;
  String password;

  UserModel({
    required this.avatarUrl,
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
  });
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _user = UserModel(
    avatarUrl: 'https://i.pravatar.cc/300',
    username: 'user',
    email: 'user@example.com',
    phone: '+996555000000',
    password: 'password123',
  );

  bool _isEditing = false;

  late final _usernameCtrl = TextEditingController(text: _user.username);
  late final _emailCtrl = TextEditingController(text: _user.email);
  late final _phoneCtrl = TextEditingController(text: _user.phone);
  late final _passwordCtrl = TextEditingController(text: _user.password);

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _onUpdatePressed() {
    setState(() {
      if (_isEditing) {
        _user.username = _usernameCtrl.text;
        _user.email = _emailCtrl.text;
        _user.phone = _phoneCtrl.text;
        _user.password = _passwordCtrl.text;
        _isEditing = false;
      } else {
        _usernameCtrl.text = _user.username;
        _emailCtrl.text = _user.email;
        _phoneCtrl.text = _user.phone;
        _passwordCtrl.text = _user.password;
        _isEditing = true;
      }
    });
  }

  Widget _field(
    String value,
    TextEditingController ctrl, {
    bool obscure = false,
  }) {
    return _isEditing
        ? TextField(controller: ctrl, obscureText: obscure)
        : Text(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                radius: 48,
                backgroundImage: NetworkImage(_user.avatarUrl),
              ),
              const SizedBox(height: 20),
              _field(_user.username, _usernameCtrl),
              const SizedBox(height: 12),
              _field(_user.email, _emailCtrl),
              const SizedBox(height: 12),
              _field(_user.phone, _phoneCtrl),
              const SizedBox(height: 12),
              _field(_user.password, _passwordCtrl, obscure: true),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onUpdatePressed,
                  child: const Text('Update'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
