import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/mock_movies.dart';
import '../models/movie.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';
  // 1=Mon ... 7=Sun, inicializamos al día actual
  int selectedDayIndex = DateTime.now().weekday;
  late Map<int, List<Movie>> schedule;

  @override
  void initState() {
    super.initState();
    // Programación inicial: diferentes películas por día
    schedule = {
      1: [movies[1], movies[2], movies[3], movies[4]], // Mon
      2: [movies[0], movies[5], movies[6], movies[7]], // Tue
      3: [movies[4], movies[2], movies[7], movies[0]], // Wed
      4: [movies[6], movies[3], movies[1], movies[5]], // Thu
      5: [movies[0], movies[7], movies[2], movies[4]], // Fri
      6: [movies[3], movies[4], movies[6], movies[1]], // Sat
      7: [movies[5], movies[6], movies[0], movies[3]], // Sun
    };
  }

  List<Movie> get filtered {
    final list = schedule[selectedDayIndex] ?? movies;
    if (query.isEmpty) return list;
    return list
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SearchBar(onChanged: (v) => setState(() => query = v)),
              const SizedBox(height: 12),
              Text(
                'Explore',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF667085),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Top Movies',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              _DaySelector(
                selectedIndex: selectedDayIndex,
                onChanged: (i) => setState(() => selectedDayIndex = i),
              ),
              const SizedBox(height: 12),
              _NetflixCarousel(
                movies: filtered,
                onTap: (m) => Navigator.pushNamed(
                  context,
                  DetailScreen.routeName,
                  arguments: m,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Trailers',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final movie = filtered[index];
                    return _TrailerThumb(movie: movie);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Calendario removido
}

class _SearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _SearchBar({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search',
              ),
              style: GoogleFonts.poppins(),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

class _DaySelector extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  const _DaySelector({required this.selectedIndex, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1)); // Monday
    final days = List.generate(7, (i) {
      final d = start.add(Duration(days: i));
      final labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return {'label': labels[i], 'day': d.day.toString(), 'weekday': i + 1};
    });
    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final weekday = days[index]['weekday'] as int;
          final isSelected = selectedIndex == weekday;
          return GestureDetector(
            onTap: () => onChanged(weekday),
            child: Container(
              width: 76,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFF4D7E) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 8,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    days[index]['label'] as String,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    days[index]['day'] as String,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: days.length,
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const _MovieCard({required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 16,
              offset: Offset(0, 12),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                movie.posterAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF4D7E), Color(0xFF6A00F5)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      movie.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NetflixCarousel extends StatefulWidget {
  final List<Movie> movies;
  final Function(Movie) onTap;
  const _NetflixCarousel({required this.movies, required this.onTap});

  @override
  State<_NetflixCarousel> createState() => _NetflixCarouselState();
}

class _NetflixCarouselState extends State<_NetflixCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    // Mostrar dos tarjetas tipo Netflix
    _controller = PageController(viewportFraction: 0.56);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.movies.length,
        pageSnapping: true,
        itemBuilder: (context, index) {
          final m = widget.movies[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _MovieCard(movie: m, onTap: () => widget.onTap(m)),
          );
        },
      ),
    );
  }
}

class _TrailerThumb extends StatelessWidget {
  final Movie movie;
  const _TrailerThumb({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 8,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                movie.backdropAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.grey.shade300, Colors.grey.shade500],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.play_arrow, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
