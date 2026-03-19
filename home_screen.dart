
import 'package:flutter/material.dart';
import 'video_screen.dart';
import 'places_list_screen.dart';
import 'quiz_screen.dart';
import 'rating_screen.dart';

class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});

@override
State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectedIndex = 0;

final List<Widget> pages = const [
MainHomeContent(), // الصفحة الرئيسية (أماكن + فيديو)
QuizScreen(),
RatingScreen(),
];

void onItemTap(int index) {
setState(() {
selectedIndex = index;
});
}

@override
Widget build(BuildContext context) {
return Scaffold(
body: pages[selectedIndex],

/// ⭐ الشريط السفلي
bottomNavigationBar: BottomNavigationBar(
currentIndex: selectedIndex,
onTap: onItemTap,

items: const [
BottomNavigationBarItem(
icon: Icon(Icons.home),
label: "الرئيسية",
),
BottomNavigationBarItem(
icon: Icon(Icons.quiz),
label: "الاختبار",
),
BottomNavigationBarItem(
icon: Icon(Icons.star),
label: "التقييم",
),
],
),
);
}
}

/// ⭐ محتوى الصفحة الرئيسية فقط (فيديو + أماكن سياحية)
class MainHomeContent extends StatelessWidget {
const MainHomeContent({super.key});

@override
Widget build(BuildContext context) {
return Container(
decoration: const BoxDecoration(
image: DecorationImage(
image: AssetImage('assets/backgrounds/background1.jpg'),
fit: BoxFit.cover,
),
),

child: Column(
children: const [
Expanded(
flex: 1,
child: VideoScreen(),
),

Expanded(
flex: 1,
child: CareerListScreen(),
),
],
),
);
}
} 
