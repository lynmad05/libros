class Book {
  final int?    id;
  final String  title;
  final String  author;
  final String  genre;
  final double  rating;
  final String? coverUrl; // URL de portada (opcional)

  const Book({
    this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.rating,
    this.coverUrl,
  });

  Book copyWith({
    int?    id,
    String? title,
    String? author,
    String? genre,
    double? rating,
    String? coverUrl,
  }) => Book(
    id:       id       ?? this.id,
    title:    title    ?? this.title,
    author:   author   ?? this.author,
    genre:    genre    ?? this.genre,
    rating:   rating   ?? this.rating,
    coverUrl: coverUrl ?? this.coverUrl,
  );

  Map<String, dynamic> toMap() => {
    'id':       id,
    'title':    title,
    'author':   author,
    'genre':    genre,
    'rating':   rating,
    'cover_url': coverUrl,
  };

  factory Book.fromMap(Map<String, dynamic> m) => Book(
    id:       m['id'],
    title:    m['title'],
    author:   m['author'],
    genre:    m['genre'],
    rating:   m['rating'],
    coverUrl: m['cover_url'],
  );
}