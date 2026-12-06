class Movie {
  final int id;
  final String title;
  final double voteAverage;
  final String posterPath;
  final String overview;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.voteAverage,
    required this.posterPath,
    required this.overview,
    required this.releaseDate,
  });

  // function to convert json to Movie object
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'], 
      title: json['title'], 
      voteAverage: json['vote_average'],
      posterPath: json['poster_path'] ?? "", 
      overview: json['overview'] ?? "",
      releaseDate: json['release_date'] ?? "",
    );
  }
}