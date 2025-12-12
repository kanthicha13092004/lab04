import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MovieGridPage(),
    );
  }
}

/// โมเดลข้อมูลหนัง
class Movie {
  final String id;
  final String title;
  final String genre;
  final double price;
  final String imageUrl;
  final String rating;
  final String duration;

  Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.duration,
  });
}

/// List ข้อมูลหนัง (ใช้รูปภาพจาก Placeholder services)
final List<Movie> sampleMovies = [
  Movie(
    id: '1',
    title: 'Aquaman',
    genre: 'Action',
    price: 200,
    imageUrl: 'https://postercinema.eu/cdn/shop/files/aquaman-and-the-lost-kingdom_gv6faecr_c519c7ee-ba1d-4754-8edc-86acbca33bd7.jpg?v=1706648946&width=493',
    rating: 'PG-13',
    duration: '143 min',
  ),
  Movie(
    id: '2',
    title: 'The Avengers',
    genre: 'Action/Adventure',
    price: 220,
    imageUrl: 'https://wallpapers.com/images/high/cool-avengers-infinity-war-for-square-monitors-8yilboxe55q2ljt7.webp',
    rating: 'PG-13',
    duration: '149 min',
  ),
  Movie(
    id: '3',
    title: 'Inception',
    genre: 'Sci-Fi/Thriller',
    price: 180,
    imageUrl: 'https://squarecatvinyl.com/cdn/shop/products/ab67616d0000b273a883e26f90ab617c91b90e56.jpg?v=1675200511&width=493',
    rating: 'PG-13',
    duration: '148 min',
  ),
  Movie(
    id: '4',
    title: 'The Dark Knight',
    genre: 'Action/Crime',
    price: 200,
    imageUrl: 'https://m.media-amazon.com/images/I/51bsjerr5zL._AC_SY450_.jpg',
    rating: 'PG-13',
    duration: '152 min',
  ),
  Movie(
    id: '5',
    title: 'Interstellar',
    genre: 'Sci-Fi/Drama',
    price: 220,
    imageUrl: 'https://pbs.twimg.com/media/EmUeXUZVcAA5v6j?format=jpg&name=small',
    rating: 'PG-13',
    duration: '169 min',
  ),
  Movie(
    id: '6',
    title: 'Avatar',
    genre: 'Sci-Fi/Adventure',
    price: 250,
    imageUrl: 'https://i.ebayimg.com/images/g/9cAAAOSwy8xir7bm/s-l1600.webp',
    rating: 'PG-13',
    duration: '162 min',
  ),
];

class MovieGridPage extends StatefulWidget {
  const MovieGridPage({super.key});

  @override
  State<MovieGridPage> createState() => _MovieGridPageState();
}

class _MovieGridPageState extends State<MovieGridPage> {
  Movie? _selectedMovie;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine layout based on screen width
        final double maxWidth = constraints.maxWidth;
        final bool isNarrow = maxWidth < 600;
        final bool isMedium = maxWidth >= 600 && maxWidth < 900;
        final bool isWide = maxWidth >= 900;

        int crossAxisCount;
        if (isNarrow) {
          crossAxisCount = 1;
        } else if (isMedium) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 3;
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('🎬 Movie Ticket Booking'),
          ),
          body: isWide && _selectedMovie != null
              ? _buildWideLayoutWithDetail(crossAxisCount)
              : _buildGridOnly(crossAxisCount),
        );
      },
    );
  }

  /// Grid view เพียงอย่างเดียว
  Widget _buildGridOnly(int crossAxisCount) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: sampleMovies.length,
      itemBuilder: (context, index) {
        final movie = sampleMovies[index];
        return _MovieCard(
          movie: movie,
          onTap: () {
            setState(() {
              _selectedMovie = movie;
            });
            // สำหรับจอแคบ: แสดง detail dialog
            if (MediaQuery.of(context).size.width < 900) {
              _showMovieDetail(context, movie);
            }
          },
        );
      },
    );
  }

  /// Wide layout: Grid + Sidebar Detail
  Widget _buildWideLayoutWithDetail(int crossAxisCount) {
    return Row(
      children: [
        // Grid panel ซ้าย (60% ของหน้าจอ)
        Expanded(
          flex: 3,
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: sampleMovies.length,
            itemBuilder: (context, index) {
              final movie = sampleMovies[index];
              final bool isSelected = _selectedMovie?.id == movie.id;

              return Stack(
                children: [
                  _MovieCard(
                    movie: movie,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedMovie = movie;
                      });
                    },
                  ),
                  if (isSelected)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary,
                            width: 3,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),

        // Divider
        const VerticalDivider(width: 1),

        // Detail panel ขวา (40% ของหน้าจอ)
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: _MovieDetailPanel(movie: _selectedMovie!),
          ),
        ),
      ],
    );
  }

  /// แสดง dialog สำหรับจอแคบ
  void _showMovieDetail(BuildContext context, Movie movie) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: _MovieDetailPanel(movie: movie),
          ),
        ),
      ),
    );
  }
}

/// Widget การ์ดหนัง (แสดงรูปภาพ ชื่อ ประเภท ราคา)
class _MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final bool isSelected;

  const _MovieCard({
    required this.movie,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: isSelected ? 8 : 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปภาพ
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.grey[200],
                child: Image.network(
                  movie.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.image_not_supported),
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                ),
              ),
            ),

            // ข้อมูลด้านล่างรูป
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ชื่อหนัง
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),

                  // ประเภท
                  Chip(
                    label: Text(movie.genre),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(height: 8),

                  // ราคา
                  Text(
                    '${movie.price.toStringAsFixed(0)} ฿',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget แสดงรายละเอียดหนัง (ใช้ใน Sidebar หรือ Dialog)
class _MovieDetailPanel extends StatelessWidget {
  final Movie movie;

  const _MovieDetailPanel({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ชื่อ
        Text(
          movie.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),

        // รูปภาพขนาดใหญ่
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            movie.imageUrl,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.image_not_supported),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),

        // ประเภท ระดับและราคา
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(label: Text(movie.genre)),
                const SizedBox(width: 8),
                Chip(label: Text(movie.rating)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.timer, size: 16),
                const SizedBox(width: 4),
                Text(
                  movie.duration,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(width: 16),
                Text(
                  '${movie.price.toStringAsFixed(0)} ฿',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),

        // คำอธิบาย
        Text(
          'Movie Synopsis',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'An extraordinary journey awaits you in ${movie.title}. Experience an unforgettable '
          'cinematic adventure featuring stunning visuals and captivating storytelling. '
          'Rated ${movie.rating} | Duration: ${movie.duration} | Genre: ${movie.genre}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),

        // ปุ่ม Book Tickets
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('🎟️ Booking tickets for: ${movie.title}'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text('🎟️ Book Tickets'),
          ),
        ),
      ],
    );
  }
}