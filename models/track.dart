class Track {
  final String name;
  final String artists;
  final String imgURL;
  final String uri;

  Track({required this.name, required this.artists, required this.imgURL, required this.uri});

  factory Track.fromJson(Map<String, dynamic> json) {
    final artists = (json['artists'] as List).map((a) => a['name']).join(', ');
    final img = json['album']?['images']?[0]?['url'] ?? '';
    return Track(
      name: json['name'] ?? '',
      artists: artists,
      imgURL: img,
      uri: json['uri'],
    );
  }
}