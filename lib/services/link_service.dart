import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;

class LinkService {
  static Future<String> fetchTitleFromUrl(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final document = html_parser.parse(response.body);
        final title = document.querySelector('title')?.text;
        
        return title ?? 'Untitled Link';
      }
    } catch (e) {
      print('Error fetching title: $e');
    }
    
    return 'Untitled Link';
  }

  static Future<String> extractDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return Future.value(uri.host);
    } catch (e) {
      return Future.value('Unknown Domain');
    }
  }
}