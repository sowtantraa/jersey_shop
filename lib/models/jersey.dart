// lib/models/jersey.dart

class Jersey {
  final String id;
  final String name;
  final String club;
  final String league;
  final double price;
  final String imageUrl;
  final String category; // 'home' | 'away' | 'third'
  final bool isNew;
  final double rating;

  const Jersey({
    required this.id,
    required this.name,
    required this.club,
    required this.league,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isNew = false,
    this.rating = 4.5,
  });
}
