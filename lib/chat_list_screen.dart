import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'blob_decoration.dart';

// Константы цветов для удобной настройки
const Color darkBackgroundColor = Color(0xFF131315); // Фон тёмной темы
const Color lightBackgroundColor = Colors.white; // Фон светлой темы
const Color darkPrimaryColor = Colors.white; // Основной текст/иконки в тёмной теме
const Color lightPrimaryColor = Colors.black; // Основной текст/иконки в светлой теме
const Color secondaryColor = Color(0xFFB0BEC5); // Вторичный цвет (серый)
const Color accentColor = Color(0xFF00C853); // Акцентный цвет (зелёный)
const Color darkHeaderColor = Color(0xFF2A343A); // Фон заголовка шторки в тёмной теме
const Color lightHeaderColor = Color(0xFFF5F5F5); // Фон заголовка шторки в светлой теме

class ChatListScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback onToggleTheme;

  const ChatListScreen({
    Key? key,
    required this.isDarkTheme,
    required this.onToggleTheme,
  }) : super(key: key);

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _listOpacity;
  late Animation<Offset> _listOffset;
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, String>> _chats = List.generate(
    10,
        (index) => {
      'name': 'Чат $index',
      'message': 'Сообщение $index',
      'time': '15:4$index',
    },
  );

  @override
  void initState() {
    super.initState();
    print("ChatListScreen initialized with ${widget.isDarkTheme ? 'dark' : 'light'} theme");

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _listOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeInOut),
      ),
    );

    _listOffset = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeInOut),
      ),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant ChatListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkTheme != widget.isDarkTheme) {
      print("ChatListScreen theme changed to ${widget.isDarkTheme ? 'dark' : 'light'}");
      setState(() {}); // Обновляем UI при смене темы
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _deleteChat(int index) {
    setState(() {
      _chats.removeAt(index);
    });
  }

  void _openMenu(BuildContext context, int index) async {
    final result = await showModalBottomSheet(
      context: context,
      backgroundColor: widget.isDarkTheme ? darkBackgroundColor : lightBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.push_pin, color: widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor),
            title: Text(
              'Закрепить',
              style: GoogleFonts.roboto(color: widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor),
            ),
            onTap: () => Navigator.pop(context, 'pin'),
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: Text(
              'Удалить',
              style: GoogleFonts.roboto(color: widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor),
            ),
            onTap: () => Navigator.pop(context, 'delete'),
          ),
          ListTile(
            leading: Icon(Icons.notifications_off, color: widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor),
            title: Text(
              'Отключить уведомления',
              style: GoogleFonts.roboto(color: widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor),
            ),
            onTap: () => Navigator.pop(context, 'mute'),
          ),
        ],
      ),
    );
    if (result == 'delete') _deleteChat(index);
  }

  void _createNewChat() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.isDarkTheme ? darkBackgroundColor : lightBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final primaryColor = widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.person_add, color: primaryColor),
              title: Text(
                'Новый чат',
                style: GoogleFonts.roboto(color: primaryColor),
              ),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.group_add, color: primaryColor),
              title: Text(
                'Новая группа',
                style: GoogleFonts.roboto(color: primaryColor),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    print("Building ChatListScreen with ${widget.isDarkTheme ? 'dark' : 'light'} theme");
    final primaryColor = widget.isDarkTheme ? darkPrimaryColor : lightPrimaryColor;
    final backgroundColor = widget.isDarkTheme ? darkBackgroundColor : lightBackgroundColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: primaryColor,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        titleSpacing: 0,
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Поиск чата',
            hintStyle: GoogleFonts.roboto(color: secondaryColor),
            border: InputBorder.none,
          ),
          style: GoogleFonts.roboto(color: primaryColor),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.settings,
              color: primaryColor,
            ),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: backgroundColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: widget.isDarkTheme ? darkHeaderColor : lightHeaderColor,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: widget.isDarkTheme ? Colors.white12 : Colors.black12,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Имя пользователя',
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '+7 (999) 913-15-84',
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            color: secondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      widget.isDarkTheme ? Icons.wb_sunny : Icons.nightlight_round,
                      color: primaryColor,
                    ),
                    onPressed: widget.onToggleTheme, // Вызов метода переключения темы
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.person, color: primaryColor),
              title: Text('Мой профиль', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.group_add, color: primaryColor),
              title: Text('Создать группу', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.contacts, color: primaryColor),
              title: Text('Контакты', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.call, color: primaryColor),
              title: Text('Звонки', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.star, color: primaryColor),
              title: Text('Избранное', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person_add, color: primaryColor),
              title: Text('Пригласить друга', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings, color: primaryColor),
              title: Text('Настройки', style: GoogleFonts.roboto(color: primaryColor)),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          BlobDecoration(isDarkTheme: widget.isDarkTheme),
          SafeArea(
            child: FadeTransition(
              opacity: _listOpacity,
              child: SlideTransition(
                position: _listOffset,
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: _chats.length,
                  itemBuilder: (context, index) {
                    final chat = _chats[index];
                    return Dismissible(
                      key: Key(chat['name']!),
                      onDismissed: (_) => _deleteChat(index),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        child: const Padding(
                          padding: EdgeInsets.only(right: 16),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: widget.isDarkTheme ? Colors.white12 : Colors.black12,
                          child: Text(
                            chat['name']![0],
                            style: TextStyle(color: secondaryColor),
                          ),
                        ),
                        title: Text(
                          chat['name']!,
                          style: GoogleFonts.roboto(color: primaryColor),
                        ),
                        subtitle: Text(
                          chat['message']!,
                          style: GoogleFonts.roboto(color: secondaryColor),
                        ),
                        trailing: Text(
                          chat['time']!,
                          style: GoogleFonts.roboto(color: secondaryColor),
                        ),
                        onTap: () {},
                        onLongPress: () => _openMenu(context, index),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewChat,
        backgroundColor: primaryColor,
        child: Icon(Icons.add, color: accentColor),
      ),
    );
  }
}