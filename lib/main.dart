import 'package:flutter/material.dart';

// --- IMPORT CÁC MÀN HÌNH ---
// Đảm bảo bạn vẫn giữ nguyên các import này
import 'screens/bt1_change_color.dart';
import 'screens/bt2_courses.dart';
import 'screens/bt3_timer.dart';
import 'screens/bt4_counter.dart';
import 'screens/bt5_login.dart';
import 'screens/bt6_register.dart';
import 'screens/bt7_shop.dart';
import 'screens/bt8_news_list.dart';
import 'screens/bt9_travel_ui.dart';
import 'screens/bt10_booking_list.dart';
import 'screens/bt11_login.dart';
import 'screens/bt12_simple_ui.dart';
import 'screens/bt13_classroom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài Tập Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const MainApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  // 1. DANH SÁCH MÀN HÌNH
  final List<Widget> _screens = [
    const BT12SimpleUI(),
    const BT13Classroom(),
    const BT1ChangeColor(),
    const BT2Courses(),
    const BT3Timer(),
    const BT4Counter(),
    const BT5Login(),
    const BT6Register(),
    const BT7Shop(),
    const BT8NewsList(),
    const BT9TravelUI(),
    const BT10BookingList(),
    const BT11Login(),
  ];

  // 2. DANH SÁCH TIÊU ĐỀ
  final List<String> _titles = [
    ' Giao Diện Đơn Giản',
    ' Quản Lý Lớp Học',
    ' Change Color',
    ' List Class',
    ' Timer Counter',
    ' Counter',
    ' Login',
    ' Register',
    ' Shop',
    ' News',
    ' Travel UI',
    ' Booking List',
    ' Login/Profile',
  ];

  // 3. DANH SÁCH ICON
  final List<IconData> _icons = [
    Icons.class_,
    Icons.favorite,
    Icons.palette,
    Icons.school,
    Icons.schedule,
    Icons.add_box,
    Icons.login,
    Icons.person_add,
    Icons.shopping_cart,
    Icons.newspaper,
    Icons.travel_explore,
    Icons.hotel,
    Icons.person,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Đóng Drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex]), centerTitle: true),

      // --- MENU BÊN TRÁI (DRAWER) ---
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text(
                "Bài Tập Tổng Hợp",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("MSSV: 22T1020151 - Nguyễn Gia Huy"),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.flutter_dash, size: 40, color: Colors.blue),
              ),
              decoration: const BoxDecoration(
                color: Colors.blue,
                image: DecorationImage(
                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1557683316-973673baf926?q=80&w=500",
                  ),
                  fit: BoxFit.cover,
                  opacity: 0.7,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _titles.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedIndex;
                  return ListTile(
                    leading: Icon(
                      _icons[index],
                      color: isSelected ? Colors.blue : Colors.grey[700],
                    ),
                    title: Text(
                      _titles[index],
                      style: TextStyle(
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected ? Colors.blue : Colors.black87,
                      ),
                    ),
                    tileColor: isSelected ? Colors.blue.withOpacity(0.1) : null,
                    onTap: () => _onItemTapped(index),
                  );
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.red),
              title: const Text(
                'Thoát ứng dụng',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Đóng menu trước
                // Chuyển sang màn hình Cảm ơn
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ThankYouPage()),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}

// --- MÀN HÌNH XIN CẢM ƠN (Đã sửa nút Menu) ---
class ThankYouPage extends StatelessWidget {
  const ThankYouPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.sentiment_satisfied_alt,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            const Text(
              "Xin Cảm Ơn!",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Hẹn gặp lại bạn lần sau.",
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 40),

            // --- NÚT BẤM ĐÃ ĐƯỢC SỬA ĐỔI ---
            ElevatedButton.icon(
              onPressed: () {
                // Quay lại màn hình trước đó (MainApp/Menu quản lý bài tập)
                Navigator.pop(context);
              },
              icon: const Icon(Icons.menu), // Đổi icon thành Menu
              label: const Text("Menu"), // Đổi chữ thành Menu
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
