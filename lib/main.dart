import 'package:flutter/material.dart';
import 'dart:math';
import 'models.dart';
import 'storage.dart';

void main() {
  runApp(const SmartCanvasApp());
}

class SmartCanvasApp extends StatelessWidget {
  const SmartCanvasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persistent Drawing Canvas',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const CanvasScreen(),
    );
  }
}

class CanvasScreen extends StatefulWidget {
  const CanvasScreen({super.key});

  @override
  State<CanvasScreen> createState() => _CanvasScreenState();
}

class _CanvasScreenState extends State<CanvasScreen> {
  List<GraphicElement> _elements = [];
  bool _isLoading = true;
  String _selectedShape = 'circle'; 

  @override
  void initState() {
    super.initState();
    _loadSavedCanvas();
  }

  Future<void> _loadSavedCanvas() async {
    final loadedElements = await StorageManager.loadElements();
    setState(() {
      _elements = loadedElements;
      _isLoading = false;
    });
  }

  void _addShape(TapDownDetails details) {
    final randomColor = Colors.primaries[Random().nextInt(Colors.primaries.length)];
    
    setState(() {
      if (_selectedShape == 'circle') {
        _elements.add(RenderedCircle(details.localPosition, randomColor, 30.0));
      } else {
        _elements.add(RenderedSquare(details.localPosition, randomColor, 60.0));
      }
    });
    StorageManager.saveElements(_elements);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Persistent Drawing Canvas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              setState(() => _elements.clear());
              StorageManager.saveElements(_elements);
            },
          )
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : GestureDetector(
              onTapDown: _addShape,
              child: CustomPaint(
                painter: CanvasPainter(_elements),
                child: Container(), 
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _selectedShape = _selectedShape == 'circle' ? 'square' : 'circle';
          });
        },
        child: Icon(_selectedShape == 'circle' ? Icons.circle : Icons.square),
      ),
    );
  }
}

class CanvasPainter extends CustomPainter {
  final List<GraphicElement> elements;

  CanvasPainter(this.elements);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = Colors.white);
    
    for (var element in elements) {
      element.draw(canvas); 
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}