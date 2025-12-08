class Artist {
  final String id;
  final String name;
  final String imgURL;

  Artist({required this.id, required this.name, required this.imgURL});

  factory Artist.fromJson(Map<String, dynamic> json) {
    final images = json['images'] as List?;
    final imgURL = images != null && images.isNotEmpty ? images[0]['url'] as String : '';
    return Artist(
      id: json['id'] as String,
      name: json['name'] as String,
      imgURL: imgURL,
    );
  }
}