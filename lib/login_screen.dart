import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_creation_screen.dart';
import 'blob_decoration.dart';
import 'gradient_outline_input_border.dart';
import 'chat_list_screen.dart';

class LoginScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback onCallback;

  const LoginScreen({Key? key, required this.isDarkTheme, required this.onCallback}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScale;
  late Animation<double> _logoOffset;
  late Animation<double> _contentOpacity;
  late AnimationController _gradientController;
  late Animation<double> _gradientAnimation;
  final FocusNode _phoneFocusNode = FocusNode();
  final FocusNode _codeFocusNode = FocusNode();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  bool _isCodeValid = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1900),
      vsync: this,
    );

    _logoScale = Tween<double>(begin: 0.8, end: 0.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Cubic(-3.5, -90.2, 0, 2.5),
      ),
    );

    _logoOffset = Tween<double>(begin: 320.0, end: 70.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _contentOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );

    _gradientController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    _gradientAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gradientController, curve: Curves.linear),
    );

    _phoneFocusNode.addListener(() {
      setState(() {
        if (_phoneFocusNode.hasFocus) {
          _gradientController.repeat();
        } else {
          _gradientController.stop();
          _gradientController.reset();
        }
      });
    });

    _codeFocusNode.addListener(() {
      setState(() {
        if (_codeFocusNode.hasFocus) {
          _gradientController.repeat();
        } else {
          _gradientController.stop();
          _gradientController.reset();
        }
      });
    });

    _codeController.addListener(() {
      setState(() {
        _isCodeValid = _codeController.text == '123456';
      });
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _gradientController.dispose();
    _phoneFocusNode.dispose();
    _codeFocusNode.dispose();
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkTheme ? const Color(0xFF131315) : Colors.white,
      body: Stack(
        children: [
          BlobDecoration(isDarkTheme: widget.isDarkTheme),
          SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: 40,
                  right: 16,
                  child: IconButton(
                    icon: Icon(
                      widget.isDarkTheme ? Icons.wb_sunny : Icons.nightlight_round,
                      color: widget.isDarkTheme ? Colors.white : Colors.black,
                      size: 30,
                    ),
                    onPressed: widget.onCallback,
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Positioned(
                      top: _logoOffset.value,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Hero(
                          tag: 'logo',
                          child: Transform.scale(
                            scale: _logoScale.value,
                            child: ClipOval(
                              child: Image.asset(
                                widget.isDarkTheme ? 'assets/images/while_logo.jpg' : 'assets/images/black_logo.jpg',
                                width: 200,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Positioned.fill(
                  top: 220,
                  child: FadeTransition(
                    opacity: _contentOpacity,
                    child: Column(
                      children: [
                        Text(
                          'Номер телефона',
                          style: GoogleFonts.roboto(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                            color: widget.isDarkTheme ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Введите номер телефона для регистрации',
                          style: GoogleFonts.roboto(
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            color: widget.isDarkTheme ? Colors.white70 : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Row(
                            children: [
                              Expanded(
                                child: AnimatedBuilder(
                                  animation: _gradientAnimation,
                                  builder: (context, child) {
                                    return TextField(
                                      controller: _phoneController,
                                      focusNode: _phoneFocusNode,
                                      keyboardType: TextInputType.phone,
                                      decoration: InputDecoration(
                                        hintText: '+7 (999) 999-99-99',
                                        hintStyle: TextStyle(
                                          color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                                          ),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        focusedBorder: GradientOutlineInputBorder(
                                          isFocused: _phoneFocusNode.hasFocus,
                                          borderRadius: BorderRadius.circular(12),
                                          borderWidth: 2.0,
                                          gradientColors: const [
                                            Colors.white,
                                            Colors.black,
                                            Colors.black,
                                            Colors.white,
                                          ],
                                          animation: _gradientAnimation,
                                        ),
                                      ),
                                      style: TextStyle(
                                        color: widget.isDarkTheme ? Colors.white : Colors.black,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              ElevatedButton(
                                onPressed: () {
                                  print('Отправка кода на ${_phoneController.text}');
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: widget.isDarkTheme ? Colors.white : Colors.black,
                                ),
                                child: Text(
                                  'Проверить',
                                  style: TextStyle(color: widget.isDarkTheme ? Colors.black : Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: AnimatedBuilder(
                            animation: _gradientAnimation,
                            builder: (context, child) {
                              return TextField(
                                controller: _codeController,
                                focusNode: _codeFocusNode,
                                keyboardType: TextInputType.number,
                                maxLength: 6,
                                decoration: InputDecoration(
                                  hintText: 'Введите код',
                                  hintStyle: TextStyle(
                                    color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: widget.isDarkTheme ? Colors.white54 : Colors.black54,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  focusedBorder: GradientOutlineInputBorder(
                                    isFocused: _codeFocusNode.hasFocus,
                                    borderRadius: BorderRadius.circular(12),
                                    borderWidth: 2.0,
                                    gradientColors: const [
                                      Colors.white,
                                      Colors.black,
                                      Colors.black,
                                      Colors.white,
                                    ],
                                    animation: _gradientAnimation,
                                  ),
                                ),
                                style: TextStyle(
                                  color: widget.isDarkTheme ? Colors.white : Colors.black,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 324),
                        IconButton(
                          onPressed: _isCodeValid
                              ? () {
                            if (_phoneController.text == 'new') {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) =>
                                      ProfileCreationScreen(
                                        isDarkTheme: widget.isDarkTheme,
                                        onToggleTheme: widget.onCallback,
                                      ),
                                  transitionDuration: const Duration(milliseconds: 200),
                                  transitionsBuilder: (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                      child,
                                      ) {
                                    final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
                                      CurvedAnimation(
                                        parent: _controller,
                                        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
                                      ),
                                    );
                                    return FadeTransition(
                                      opacity: fadeIn,
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            } else {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) => ChatListScreen(
                                    isDarkTheme: widget.isDarkTheme,
                                    onToggleTheme: widget.onCallback,
                                  ),
                                  transitionDuration: const Duration(milliseconds: 200),
                                  transitionsBuilder: (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                      child,
                                      ) {
                                    final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
                                      CurvedAnimation(
                                        parent: _controller,
                                        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
                                      ),
                                    );
                                    return FadeTransition(
                                      opacity: fadeIn,
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            }
                          }
                              : null,
                          icon: Icon(
                            Icons.arrow_forward,
                            color: _isCodeValid
                                ? (widget.isDarkTheme ? Colors.white : Colors.black)
                                : (widget.isDarkTheme ? Colors.white30 : Colors.black38),
                            size: 17,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: _isCodeValid
                                ? Colors.green
                                : (widget.isDarkTheme ? Colors.white12 : Colors.black12),
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(20),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}