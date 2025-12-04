import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiTheoryGenerator {
  static const _proxyUrl = 'https://my-proxy-server.image-proxy-gateway.workers.dev/';

  /// Returns a creative prompt string for normal or chaos mode
  static String getPrompt(bool chaos) {
    if (chaos) {
      return 'Generate an extremely absurd, long, creative, funny conspiracy theory. Format it well for viral sharing. It should be surreal, over-the-top, and use elements like shadowy organizations, random celebrities, cosmic forces, and tech from the 90s/2000s.';
    } else {
      return 'Generate a short, humorous conspiracy theory using a mix of cosmic forces, locations, obscure events, weird foods, shadowy organizations, and playful absurd logic.';
    }
  }

  /// Calls Gemini (via proxy server) to generate a conspiracy theory
  static Future<String> generate(String prompt) async {
    final url = Uri.parse(_proxyUrl);
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({"prompt": prompt});
    final response = await http.post(url, headers: headers, body: body);
    if (response.statusCode == 200) {
      // Try to parse for only the text body if the proxy API wraps
      final data = jsonDecode(response.body);
      // Supports different proxy returns; adjust if just a "text" or "result" key is present
      if (data is Map<String, dynamic>) {
        if (data.containsKey('text')) return data['text'];
        if (data.containsKey('result')) return data['result'];
        // Try 'choices' (OpenAI style)
        if (data['choices'] is List && data['choices'].isNotEmpty) {
          return data['choices'][0]['text'] ?? data['choices'][0].toString();
        }
      }
      // Fallback: just use raw text for now
      return response.body.toString();
    }
    throw Exception('Failed to get theory from Gemini.');
  }
}
