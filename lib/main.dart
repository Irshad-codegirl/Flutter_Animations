import 'package:flutter/material.dart';
import 'package:testone/screens/heroAnimation.dart';
import 'package:testone/screens/aniContainer.dart';
import 'package:testone/screens/fadeAnimation.dart';
import 'package:testone/screens/slideAnimation.dart';
import 'package:testone/screens/tweenAnimatioon.dart';


void main() {
  runApp(const JazzCashApp());
}

class JazzCashApp extends StatelessWidget {
  const JazzCashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'JazzCash Payment App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: const Color(0xFFFF6B35),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B35),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF6B35),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B35),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: AnimationPlaygroundscreen(),
    );
  }
}

class AnimationPlaygroundscreen extends StatefulWidget {
  @override
  State<AnimationPlaygroundscreen> createState() =>
      _AnimationPlaygroundscreenState();
}

class _AnimationPlaygroundscreenState extends State<AnimationPlaygroundscreen> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    "Fade Animation",
    "Scale Animation",
    "Slide Animation",
    "Rotation Animation",
    "Color Change",
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            _titles[_selectedIndex],
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Center(child: _buildAnimation(_selectedIndex)),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.black, // 🔹 Background Black
          selectedItemColor: Colors.white, // 🔹 Selected icon/text white
          unselectedItemColor: Colors.white70,
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.visibility),
              label: "Fade",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.zoom_in), label: "Scale"),
            BottomNavigationBarItem(
              icon: Icon(Icons.arrow_forward),
              label: "Slide",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.rotate_right),
              label: "Rotate",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.color_lens),
              label: "Color",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimation(int index) {
    switch (index) {
      case 0:
        return FadeExample();
      case 1:
        return ScaleExample();
      case 2:
        return SlideExample();
      case 3:
        return RotationExample();
      case 4:
        return ColorChangeExample();
      default:
        return FadeExample();
    }
  }
}

//  Fade Animation
class FadeExample extends StatefulWidget {
  @override
  _FadeExampleState createState() => _FadeExampleState();
}

class _FadeExampleState extends State<FadeExample> {
  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(seconds: 1),
          child: Container(width: 150, height: 150, color: Colors.blue),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, // 🔹 Background black
            foregroundColor: Colors.white, // 🔹 Text (and icon) white
          ),
          onPressed: () => setState(() => _opacity = _opacity == 1 ? 0 : 1),
          child: const Text("Toggle Fade"),
        ),
      ],
    );
  }
}

// 2️⃣ Scale Animation
class ScaleExample extends StatefulWidget {
  @override
  _ScaleExampleState createState() => _ScaleExampleState();
}

class _ScaleExampleState extends State<ScaleExample> {
  double _size = 100;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: Duration(seconds: 1),
          width: _size,
          height: _size,
          color: Colors.green,
        ),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, // 🔹 Background black
            foregroundColor: Colors.white, // 🔹 Text (and icon) white
          ),
          onPressed: () => setState(() => _size = _size == 100 ? 200 : 100),
          child: Text("Toggle Scale"),
        ),
      ],
    );
  }
}

// 3️⃣ Slide Animation
class SlideExample extends StatefulWidget {
  @override
  _SlideExampleState createState() => _SlideExampleState();
}

class _SlideExampleState extends State<SlideExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _offset = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SlideTransition(
          position: _offset,
          child: Container(width: 150, height: 150, color: Colors.orange),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, // 🔹 Background black
            foregroundColor: Colors.white, // 🔹 Text (and icon) white
          ),
          onPressed: () {
            if (_controller.status == AnimationStatus.completed) {
              _controller.reverse();
            } else {
              _controller.forward();
            }
          },
          child: Text("Toggle Slide"),
        ),
      ],
    );
  }
}

// 4️⃣ Rotation Animation
class RotationExample extends StatefulWidget {
  @override
  _RotationExampleState createState() => _RotationExampleState();
}

class _RotationExampleState extends State<RotationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RotationTransition(
          turns: _controller,
          child: Container(width: 150, height: 150, color: Colors.purple),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, // 🔹 Background black
            foregroundColor: Colors.white, // 🔹 Text (and icon) white
          ),
          onPressed: () {
            if (_controller.isAnimating) {
              _controller.stop();
            } else {
              _controller.repeat();
            }
          },
          child: Text("Toggle Rotate"),
        ),
      ],
    );
  }
}

// 5️⃣ Color Change Animation
class ColorChangeExample extends StatefulWidget {
  @override
  _ColorChangeExampleState createState() => _ColorChangeExampleState();
}

class _ColorChangeExampleState extends State<ColorChangeExample> {
  Color _color = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: Duration(seconds: 1),
          width: 150,
          height: 150,
          color: _color,
        ),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, // 🔹 Background black
            foregroundColor: Colors.white, // 🔹 Text (and icon) white
          ),
          onPressed: () => setState(
            () => _color = _color == Colors.red ? Colors.blue : Colors.red,
          ),
          child: Text("Toggle Color"),
        ),
      ],
    );
  }
}
