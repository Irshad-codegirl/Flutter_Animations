import 'package:flutter/material.dart';



class SlideExample extends StatefulWidget {
  @override
  _SlideExampleState createState() => _SlideExampleState();
}

class _SlideExampleState extends State<SlideExample> {
  bool _isMoved = false;

  void _slide() {
    setState(() {
      _isMoved = !_isMoved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Slide Animation")),
        body: Stack(
          children: [
            AnimatedPositioned(
              duration: Duration(seconds: 1),
              left: _isMoved ? 200 : 50,
              top: _isMoved ? 400 : 50,
              child: Container(width: 100, height: 100, color: Colors.orange),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _slide,
          child: Icon(Icons.swap_horiz),
        ),
      ),
    );
  }
}
