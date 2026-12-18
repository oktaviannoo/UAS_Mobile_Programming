class Genre {
  final int id;
  final String name;

  const Genre({required this.id, required this.name});
}

const List<Genre> movieGenres = [
  Genre(id: 0, name: 'Semua'),
  Genre(id: 28, name: 'Action'),
  Genre(id: 35, name: 'Comedy'),
  Genre(id: 18, name: 'Drama'),
  Genre(id: 27, name: 'Horror'),
  Genre(id: 10749, name: 'Romance'),
  Genre(id: 878, name: 'Sci-Fi'),
  Genre(id: 16, name: 'Animation'),
];