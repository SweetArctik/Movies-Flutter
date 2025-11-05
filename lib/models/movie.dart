class Movie {
  final String id;
  final String title;
  final int year;
  final String type; // genre primary
  final String duration; // e.g., 2h 6min
  final String director;
  final String plot;
  final double rating; // 0..5
  final List<String> genres; // chips
  final List<Cast> cast;
  final String posterAsset; // assets/images/...
  final String backdropAsset;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.type,
    required this.duration,
    required this.director,
    required this.plot,
    required this.rating,
    required this.genres,
    required this.cast,
    required this.posterAsset,
    required this.backdropAsset,
  });
}

class Cast {
  final String name;
  final String role;
  final String avatarAsset;

  const Cast({
    required this.name,
    required this.role,
    required this.avatarAsset,
  });
}
