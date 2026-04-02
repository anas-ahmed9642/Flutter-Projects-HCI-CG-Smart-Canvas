import 'package:flutter/material.dart';


abstract class GraphicElement {
  Offset position;
  Color color;

  GraphicElement(this.position, this.color);

  void draw(Canvas canvas);
  Map<String, dynamic> toJson(); 
}


class RenderedCircle extends GraphicElement {
  double radius;

  RenderedCircle(Offset position, Color color, this.radius) : super(position, color);

  @override
  void draw(Canvas canvas) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    canvas.drawCircle(position, radius, paint);
  }

  @override
  Map<String, dynamic> toJson() => {
    'type': 'circle',
    'x': position.dx,
    'y': position.dy,
    'color': color.value,
    'radius': radius,
  };

  static RenderedCircle fromJson(Map<String, dynamic> json) {
    return RenderedCircle(
      Offset(json['x'], json['y']), Color(json['color']), json['radius'],
    );
  }
}


class RenderedSquare extends GraphicElement {
  double size;

  RenderedSquare(Offset position, Color color, this.size) : super(position, color);

  @override
  void draw(Canvas canvas) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromCenter(center: position, width: size, height: size), 
      paint
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'type': 'square',
    'x': position.dx,
    'y': position.dy,
    'color': color.value,
    'size': size,
  };

  static RenderedSquare fromJson(Map<String, dynamic> json) {
    return RenderedSquare(
      Offset(json['x'], json['y']), Color(json['color']), json['size'],
    );
  }
}