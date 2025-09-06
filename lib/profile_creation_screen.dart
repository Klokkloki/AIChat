import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'blob_decoration.dart';
import 'chat_list_screen.dart';

class ProfileCreationScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback onToggleTheme;
  const ProfileCreationScreen({Key? key, required this.isDarkTheme, required this.onToggleTheme}) : super(key: key);

  @override
  State<ProfileCreationScreen> createState() => _ProfileCreationScreenState();
}

class _ProfileCreationScreenState extends State<ProfileCreationScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  File? _avatarImage;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  String? _passwordError;

  Future<void> _pickAvatar() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = path.basename(pickedFile.path);
      final savedImage = await File(pickedFile.path).copy('${directory.path}/$fileName');
      setState(() {
        _avatarImage = savedImage;
      });
    }
  }

  void _validateForm() {
    setState(() {
      if (_passwordController.text.length < 6) {
        _passwordError = 'Пароль должен содержать минимум 6 символов';
      } else if (_passwordController.text != _confirmPasswordController.text) {
        _passwordError = 'Пароли не совпадают';
      } else {
        _passwordError = null;
      }
    });
  }

  void _navigateToChatList() {
    if (_passwordError == null && _usernameController.text.length >= 3) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => ChatListScreen(
            isDarkTheme: widget.isDarkTheme, // Передаем текущее состояние темы
            onToggleTheme: widget.onToggleTheme,
          ),
          transitionDuration: const Duration(milliseconds: 500),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeInOut),
            );
            return FadeTransition(opacity: fadeIn, child: child);
          },
        ),
      );
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _bioController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkTheme ? Color(0xFF131315) : Colors.white,
      body: Stack(
        children: [
          BlobDecoration(isDarkTheme: widget.isDarkTheme),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 80),
                  GestureDetector(
                    onTap: _pickAvatar,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.isDarkTheme ? Colors.white12 : Colors.black12,
                        image: _avatarImage != null
                            ? DecorationImage(image: FileImage(_avatarImage!), fit: BoxFit.cover)
                            : null,
                      ),
                      child: _avatarImage == null
                          ? Icon(
                        Icons.camera_alt,
                        size: 40,
                        color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                      )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Добавить аватар',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: widget.isDarkTheme ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Имя пользователя',
                      hintText: 'Минимум 3 символа',
                      hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                      labelStyle: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.green, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                    onChanged: (_) => _validateForm(),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _bioController,
                    maxLength: 150,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Описание профиля',
                      hintText: 'Расскажите о себе (опционально)',
                      hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                      labelStyle: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.green, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Пароль',
                      hintText: 'Минимум 6 символов',
                      hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                      labelStyle: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.green, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                    onChanged: (_) => _validateForm(),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: !_isConfirmPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Подтвердите пароль',
                      hintText: 'Повторите пароль',
                      hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                      labelStyle: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.green, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      errorText: _passwordError,
                      errorStyle: const TextStyle(color: Colors.red),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                          });
                        },
                      ),
                    ),
                    style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
                    onChanged: (_) => _validateForm(),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _passwordError == null && _usernameController.text.length >= 3 ? _navigateToChatList : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: _passwordError == null && _usernameController.text.length >= 3
                          ? (widget.isDarkTheme ? Colors.white : Colors.black)
                          : (widget.isDarkTheme ? Colors.white24 : Colors.black26),
                      foregroundColor: _passwordError == null && _usernameController.text.length >= 3
                          ? (widget.isDarkTheme ? Colors.black : Colors.white)
                          : (widget.isDarkTheme ? Colors.white54 : Colors.black54),
                    ),
                    child: Text(
                      'Создать профиль',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}