import 'package:flutter/material.dart';

void main() {
  runApp(const MyAnimatedApp());
}

class MyAnimatedApp extends StatelessWidget {
  const MyAnimatedApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animaciones Implícitas 2.0',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const AnimatedShapesDemo(),
    );
  }
}

class AnimatedShapesDemo extends StatefulWidget {
  const AnimatedShapesDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedShapesDemo> createState() => _AnimatedShapesDemoState();
}

class _AnimatedShapesDemoState extends State<AnimatedShapesDemo> {
  bool _toggled = false;

  void _animate() {
    setState(() {
      _toggled = !_toggled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Animaciones Implícitas 2.0"),
        centerTitle: true,
      ),
      body: Center(
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOutBack,
          alignment: _toggled ? Alignment.bottomRight : Alignment.topLeft,
          child: AnimatedRotation(
            duration: const Duration(milliseconds: 700),
            curve: Curves.elasticOut,
            turns: _toggled ? 1.0 : 0.0, // rota 360°
            child: AnimatedScale(
              duration: const Duration(milliseconds: 700),
              scale: _toggled ? 1.3 : 0.8,
              curve: Curves.easeInOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOutCubic,
                width: _toggled ? 200 : 120,
                height: _toggled ? 200 : 120,
                decoration: BoxDecoration(
                  color: _toggled ? Colors.orange : Colors.teal,
                  borderRadius: BorderRadius.circular(_toggled ? 100 : 12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: _toggled ? 30 : 10,
                      spreadRadius: _toggled ? 4 : 1,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _toggled ? 1.0 : 0.6,
                    duration: const Duration(milliseconds: 700),
                    child: Icon(
                      _toggled ? Icons.favorite : Icons.flutter_dash,
                      color: Colors.white,
                      size: _toggled ? 60 : 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _animate,
        label: const Text("Cambiar animación"),
        icon: const Icon(Icons.play_arrow),
      ),
    );
  }
}
