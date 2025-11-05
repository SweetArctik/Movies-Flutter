import '../models/movie.dart';

// Datos mock; puedes reemplazar rutas por imágenes en assets/images.
const movies = <Movie>[
  Movie(
    id: 'her',
    title: 'HER',
    year: 2013,
    type: 'Drama',
    duration: '2h 6min',
    director: 'Spike Jonze',
    plot:
        'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
    rating: 4.5,
    genres: ['Drama', 'Romance', 'Thriller', 'Sci‑Fi'],
    cast: [
      Cast(
        name: 'Joaquin Phoenix',
        role: 'Theodore',
        avatarAsset: 'assets/images/cast_phoenix.jpg',
      ),
      Cast(
        name: 'Spike Jonze',
        role: 'Director',
        avatarAsset: 'assets/images/cast_jonze.jpg',
      ),
      Cast(
        name: 'Scarlett Johansson',
        role: 'Samantha (voice)',
        avatarAsset: 'assets/images/cast_scarlett.jpg',
      ),
      Cast(
        name: 'Rooney Mara',
        role: 'Catherine',
        avatarAsset: 'assets/images/cast_mara.jpg',
      ),
    ],
    posterAsset: 'assets/images/her.jpg',
    backdropAsset: 'assets/images/her_backdrop.jpg',
  ),
  Movie(
    id: 'irishman',
    title: 'The Irishman',
    year: 2019,
    type: 'Crime',
    duration: '3h 29min',
    director: 'Martin Scorsese',
    plot:
        'Hitman Frank Sheeran looks back at the secrets he kept as a loyal member of the Bufalino crime family.',
    rating: 4.0,
    genres: ['Crime', 'Drama'],
    cast: [
      Cast(
        name: 'Robert De Niro',
        role: 'Frank Sheeran',
        avatarAsset: 'assets/images/cast_deniro.jpg',
      ),
      Cast(
        name: 'Al Pacino',
        role: 'Jimmy Hoffa',
        avatarAsset: 'assets/images/cast_pacino.jpg',
      ),
      Cast(
        name: 'Joe Pesci',
        role: 'Russell Bufalino',
        avatarAsset: 'assets/images/cast_pesci.jpg',
      ),
    ],
    posterAsset: 'assets/images/irishman_poster.jpg',
    backdropAsset: 'assets/images/irishman_backdrop.jpg',
  ),
  Movie(
    id: 'interstellar',
    title: 'Interstellar',
    year: 2014,
    type: 'Sci‑Fi',
    duration: '2h 49min',
    director: 'Christopher Nolan',
    plot:
        'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
    rating: 4.6,
    genres: ['Sci‑Fi', 'Drama'],
    cast: [
      Cast(
        name: 'Matthew McConaughey',
        role: 'Cooper',
        avatarAsset: 'assets/images/cast_mcconaughey.jpg',
      ),
      Cast(
        name: 'Anne Hathaway',
        role: 'Brand',
        avatarAsset: 'assets/images/cast_hathaway.jpg',
      ),
    ],
    posterAsset: 'assets/images/interstellar.jpg',
    backdropAsset: 'assets/images/interstellar_backdrop.jpg',
  ),
  Movie(
    id: 'inception',
    title: 'Inception',
    year: 2010,
    type: 'Sci‑Fi',
    duration: '2h 28min',
    director: 'Christopher Nolan',
    plot:
        'A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.',
    rating: 4.7,
    genres: ['Sci‑Fi', 'Thriller'],
    cast: [
      Cast(
        name: 'Leonardo DiCaprio',
        role: 'Cobb',
        avatarAsset: 'assets/images/cast_dicaprio.jpg',
      ),
    ],
    posterAsset: 'assets/images/inception_poster.jpg',
    backdropAsset: 'assets/images/inception_backdrop.jpg',
  ),
  Movie(
    id: 'parasite',
    title: 'Parasite',
    year: 2019,
    type: 'Drama',
    duration: '2h 12min',
    director: 'Bong Joon-ho',
    plot:
        'Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy and the destitute.',
    rating: 4.6,
    genres: ['Drama', 'Thriller'],
    cast: [
      Cast(
        name: 'Song Kang-ho',
        role: 'Ki-taek',
        avatarAsset: 'assets/images/cast_song.jpg',
      ),
    ],
    posterAsset: 'assets/images/parasite.jpg',
    backdropAsset: 'assets/images/parasite_backdrop.jpg',
  ),
  Movie(
    id: 'blade_runner_2049',
    title: 'Blade Runner 2049',
    year: 2017,
    type: 'Sci‑Fi',
    duration: '2h 44min',
    director: 'Denis Villeneuve',
    plot:
        'Young blade runner K\'s discovery of a long-buried secret leads him to former blade runner Rick Deckard.',
    rating: 4.3,
    genres: ['Sci‑Fi', 'Drama'],
    cast: [
      Cast(
        name: 'Ryan Gosling',
        role: 'K',
        avatarAsset: 'assets/images/cast_gosling.jpg',
      ),
    ],
    posterAsset: 'assets/images/br2049_poster.jpg',
    backdropAsset: 'assets/images/br2049_backdrop.jpg',
  ),
  Movie(
    id: 'whiplash',
    title: 'Whiplash',
    year: 2014,
    type: 'Drama',
    duration: '1h 47min',
    director: 'Damien Chazelle',
    plot:
        'A promising young drummer enrolls at a cut-throat music conservatory.',
    rating: 4.5,
    genres: ['Drama'],
    cast: [
      Cast(
        name: 'Miles Teller',
        role: 'Andrew',
        avatarAsset: 'assets/images/cast_teller.jpg',
      ),
    ],
    posterAsset: 'assets/images/whiplash_poster.jpg',
    backdropAsset: 'assets/images/whiplash_backdrop.jpg',
  ),
  Movie(
    id: 'dune',
    title: 'Dune',
    year: 2021,
    type: 'Sci‑Fi',
    duration: '2h 35min',
    director: 'Denis Villeneuve',
    plot:
        'Paul Atreides leads nomadic tribes in a battle against the ruler of the galaxy.',
    rating: 4.2,
    genres: ['Sci‑Fi'],
    cast: [
      Cast(
        name: 'Timothée Chalamet',
        role: 'Paul',
        avatarAsset: 'assets/images/cast_chalamet.jpg',
      ),
    ],
    posterAsset: 'assets/images/dune.jpg',
    backdropAsset: 'assets/images/dune_backdrop.jpg',
  ),
  Movie(
    id: 'mad_max_fury_road',
    title: 'Mad Max: Fury Road',
    year: 2015,
    type: 'Action',
    duration: '2h',
    director: 'George Miller',
    plot: 'In a post-apocalyptic wasteland, Max helps a rebellious woman.',
    rating: 4.4,
    genres: ['Action'],
    cast: [
      Cast(
        name: 'Tom Hardy',
        role: 'Max',
        avatarAsset: 'assets/images/cast_hardy.jpg',
      ),
    ],
    posterAsset: 'assets/images/madmax_poster.jpg',
    backdropAsset: 'assets/images/madmax_backdrop.jpg',
  ),
];

// Utilidad: todos los títulos
const allMovies = movies;
