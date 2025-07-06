import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'modern_text_animation.dart';
import 'login_screen.dart';
import 'blob_decoration.dart';

class WelcomeScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback onCallback;

  const WelcomeScreen({Key? key, required this.isDarkTheme, required this.onCallback}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _buttonController;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoScale;
  late Animation<Offset> _logoOffset;
  late Animation<double> _buttonOpacity;
  late Animation<Offset> _buttonOffset;

  @override
  void initState() {
    super.initState();

    // Контроллер для анимации логотипа
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Прозрачность логотипа
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
      ),
    );

    // Масштаб логотипа
    _logoScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    // Смещение логотипа
    _logoOffset = Tween<Offset>(begin: const Offset(0, -0.5), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    // Контроллер для анимации кнопки
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Прозрачность кнопки
    _buttonOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _buttonController,
        curve: Curves.easeInOut,
      ),
    );

    // Смещение кнопки
    _buttonOffset = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _buttonController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Запуск анимаций
    _logoController.forward().then((_) {
      _buttonController.forward();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkTheme ? const Color(0xFF131315) : Colors.white,
      body: Stack(
        children: [
          // Декоративные кляксы (вне SafeArea)
          BlobDecoration(isDarkTheme: widget.isDarkTheme),
          // Контент в SafeArea
          SafeArea(
            child: Stack(
              children: [
                // Иконка переключения темы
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
                // Текст Pulsar Messenger
                Positioned(
                  top: 580,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: ModernTextAnimation(
                      text: 'Pulsar Messenger',
                      style: GoogleFonts.roboto(
                        fontSize: 32,
                        fontWeight: FontWeight.w300,
                        color: widget.isDarkTheme ? Colors.white : Colors.black,
                      ),
                      duration: const Duration(milliseconds: 1500),
                      startDelay: const Duration(milliseconds: 1200),
                    ),
                  ),
                ),
                // Логотип
                Positioned(
                  top: 320,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Hero(
                      tag: 'logo',
                      child: FadeTransition(
                        opacity: _logoOpacity,
                        child: SlideTransition(
                          position: _logoOffset,
                          child: ScaleTransition(
                            scale: _logoScale,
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
                    ),
                  ),
                ),
                // Текст Connect. Chat. Share.
                Positioned(
                  top: 690,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FadeTransition(
                      opacity: _buttonOpacity,
                      child: SlideTransition(
                        position: _buttonOffset,
                        child: Text(
                          'Connect. Chat. Share.',
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w300,
                            color: widget.isDarkTheme ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Кнопка Начать
                Positioned(
                  bottom: 80,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FadeTransition(
                      opacity: _buttonOpacity,
                      child: SlideTransition(
                        position: _buttonOffset,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(
                                  isDarkTheme: widget.isDarkTheme,
                                  onCallback: widget.onCallback,
                                ),
                                transitionDuration: const Duration(milliseconds: 1500),
                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                  final fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
                                    CurvedAnimation(
                                      parent: animation,
                                      curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
                                    ),
                                  );
                                  final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
                                    CurvedAnimation(
                                      parent: animation,
                                      curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
                                    ),
                                  );
                                  return Stack(
                                    children: [
                                      FadeTransition(
                                        opacity: fadeOut,
                                        child: Container(
                                          color: widget.isDarkTheme ? Colors.black : Colors.white,
                                          child: const SizedBox.expand(),
                                        ),
                                      ),
                                      FadeTransition(
                                        opacity: fadeIn,
                                        child: child,
                                      ),
                                    ],
                                  );
                                },
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            backgroundColor: widget.isDarkTheme ? Colors.white : Colors.green,
                            foregroundColor: widget.isDarkTheme ? Colors.black : Colors.white,
                          ),
                          child: const Text(
                            'Начать',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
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