import 'package:flutter/material.dart';


class TweenExample extends StatefulWidget {
  @override
  _TweenExampleState createState() => _TweenExampleState();
}

class _TweenExampleState extends State<TweenExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(duration: Duration(seconds: 2), vsync: this);
    _animation = Tween<double>(begin: 0, end: 300).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Tween Animation")),
        body: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Center(
              child: Container(
                width: _animation.value,
                height: _animation.value,
                color: Colors.purple,
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _start,
          child: Icon(Icons.play_arrow),
        ),
      ),
    );
  }
}
