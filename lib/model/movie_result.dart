import 'dart:convert';

List<MovieResult> movieResultFromJson(String str) {
  final List parsed = json.decode(str);
  return List<MovieResult>.generate(
    parsed.length,
        (i) => MovieResult.fromJson(parsed[i], i),
  );
}

String movieResultToJson(List<MovieResult> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MovieResult {
  int id;
  String movie;
  int year;
  DateTime releaseDate;
  String director;
  String movieDuration;
  String fullLine;
  int totalWhoasInMovie;
  String poster;
  Video video;


  MovieResult({
    required this.id,
    required this.movie,
    required this.year,
    required this.releaseDate,
    required this.director,
    required this.movieDuration,
    required this.fullLine,
    required this.totalWhoasInMovie,
    required this.poster,
    required this.video,

  });

  factory MovieResult.fromJson(Map<String, dynamic> json, int index) => MovieResult(
    id: index,
    movie: json["movie"],
    year: json["year"],
    releaseDate: DateTime.parse(json["release_date"]),
    director: json["director"],
    movieDuration: json["movie_duration"],
    fullLine: json["full_line"],
    totalWhoasInMovie: json["total_whoas_in_movie"],
    poster: json["poster"],
    video: Video.fromJson(json["video"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "movie": movie,
    "year": year,
    "release_date": "${releaseDate.year.toString().padLeft(4, '0')}-${releaseDate.month.toString().padLeft(2, '0')}-${releaseDate.day.toString().padLeft(2, '0')}",
    "director": director,
    "movie_duration": movieDuration,
    "full_line": fullLine,
    "total_whoas_in_movie": totalWhoasInMovie,
    "poster": poster,
    "video": video.toJson(),
  };
}

class Video {
  String the480P;
  Video({
    required this.the480P,
  });
  factory Video.fromJson(Map<String, dynamic> json) => Video(
    the480P: json["480p"],
  );
  Map<String, dynamic> toJson() => {
    "480p": the480P,
  };
}

