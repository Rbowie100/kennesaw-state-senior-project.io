import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/track.dart';

class SpotifyApi {
  String? _token;

  Future<String> _getToken() async {
    if (_token != null) return _token!;

    const clientId = 'cf72b6dcb97f43bfba40c07c968a429e';
    const clientSecret = '1994a11fef4840c9b63161da58aacae0';
    final auth = base64Encode(utf8.encode('$clientId:$clientSecret'));

    final response = await http.post(
      Uri.parse('https://accounts.spotify.com/api/token'),
      headers: {
        'Authorization': 'Basic $auth',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: 'grant_type=client_credentials',
    );

    if (response.statusCode == 200) {
      _token = json.decode(response.body)['access_token'];
      return _token!;
    }
    throw Exception('Failed to get token');
  }

  Future<List<Track>> searchTrack(String query) async {
    final token = await _getToken();
    final url = 'https://api.spotify.com/v1/search?q=${Uri.encodeQueryComponent(query)}&type=track&limit=30';
    final response = await http.get(Uri.parse(url), headers: {'Authorization': 'Bearer $token'});

    if (response.statusCode != 200) throw Exception('Search failed');

    final json = jsonDecode(response.body);
    final items = json['tracks']['items'] as List;
    return items.map((e) => Track.fromJson(e)).toList();
  }
}