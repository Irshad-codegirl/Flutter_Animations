// import 'package:flutter/material.dart';

// class FadeExample extends StatefulWidget {
//   @override
//   _FadeExampleState createState() => _FadeExampleState();
// }

// class _FadeExampleState extends State<FadeExample> {
//   double _opacity = 1.0;

//   void _fade() {
//     setState(() {
//       _opacity = _opacity == 1.0 ? 0.0 : 1.0;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Fade Animation")),
//         body: Center(
//           child: AnimatedOpacity(
//             opacity: _opacity,
//             duration: Duration(seconds: 1),
//             child: Container(width: 200, height: 200, color: Colors.green),
//           ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           onPressed: _fade,
//           child: Icon(Icons.visibility),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';


class AnimationPlaygroundApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animation Playground',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PlaygroundHome(),
    );
  }
}

class PlaygroundHome extends StatefulWidget {
  @override
  _PlaygroundHomeState createState() => _PlaygroundHomeState();
}

class _PlaygroundHomeState extends State<PlaygroundHome> {
  int _index = 0; // current animation index

  final List<Widget> _animations = [
    ContainerAnimation(),
    TextFadeAnimation(),
    HeroAnimationPage1(),
    RotationAnimation(),
  ];

  final List<String> _titles = [
    "Container Animation",
    "Text Fade Animation",
    "Hero Animation",
    "Rotation Animation",
  ];

  void _nextAnimation() {
    setState(() {
      _index = (_index + 1) % _animations.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: Center(child: _animations[_index]),
      floatingActionButton: FloatingActionButton(
        onPressed: _nextAnimation,
        child: Icon(Icons.play_arrow),
      ),
    );
  }
}

//////////////////////
// Animation Widgets //
//////////////////////

// 1. Container Animation
class ContainerAnimation extends StatefulWidget {
  @override
  _ContainerAnimationState createState() => _ContainerAnimationState();
}

class _ContainerAnimationState extends State<ContainerAnimation> {
  double _width = 100;
  double _height = 100;
  Color _color = Colors.blue;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(8);

  void _changeContainer() {
    setState(() {
      _width = _width == 100 ? 200 : 100;
      _height = _height == 100 ? 200 : 100;
      _color = _color == Colors.blue ? Colors.red : Colors.blue;
      _borderRadius = _borderRadius == BorderRadius.circular(8)
          ? BorderRadius.circular(50)
          : BorderRadius.circular(8);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeContainer,
      child: AnimatedContainer(
        width: _width,
        height: _height,
        decoration: BoxDecoration(
          color: _color,
          borderRadius: _borderRadius,
        ),
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      ),
    );
  }
}

// 2. Text Fade Animation
class TextFadeAnimation extends StatefulWidget {
  @override
  _TextFadeAnimationState createState() => _TextFadeAnimationState();
}

class _TextFadeAnimationState extends State<TextFadeAnimation> {
  double _opacity = 1.0;

  void _toggleOpacity() {
    setState(() {
      _opacity = _opacity == 1.0 ? 0.0 : 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleOpacity,
      child: AnimatedOpacity(
        opacity: _opacity,
        duration: Duration(seconds: 1),
        child: Text(
          "Hello Flutter!",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// 3. Hero Animation
class HeroAnimationPage1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => HeroAnimationPage2()));
      },
      child: Hero(
        tag: "hero-image",
        child: Container(
          width: 100,
          height: 100,
          color: Colors.green,
        ),
      ),
    );
  }
}

class HeroAnimationPage2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hero Animation Page 2")),
      body: Center(
        child: Hero(
          tag: "hero-image",
          child: Container(
            width: 300,
            height: 300,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}

// 4. Rotation Animation
class RotationAnimation extends StatefulWidget {
  @override
  _RotationAnimationState createState() => _RotationAnimationState();
}

class _RotationAnimationState extends State<RotationAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2))
          ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Icon(Icons.sync, size: 100, color: Colors.purple),
    );
  }
}
