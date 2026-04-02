import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

class StorageManager {
  static const _key = 'canvas_data';

  static Future<void> saveElements(List<GraphicElement> elements) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(elements.map((e) => e.toJson()).toList());
    await prefs.setString(_key, encodedData);
  }

  static Future<List<GraphicElement>> loadElements() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_key);
    
    if (encodedData == null) return [];

    final List<dynamic> decodedData = jsonDecode(encodedData);
    List<GraphicElement> elements = [];
    
    for (var item in decodedData) {
      if (item['type'] == 'circle') {
        elements.add(RenderedCircle.fromJson(item));
      } else if (item['type'] == 'square') {
        elements.add(RenderedSquare.fromJson(item));
      }
    }
    return elements;
  }
}