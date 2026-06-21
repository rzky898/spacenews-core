import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../widgets/news_card.dart';
import '../detail_screen.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  final _newsService = NewsService();
  late Future<List<Article>> _futureArticles;

  @override
  void initState() {
    super.initState();
    _futureArticles = _newsService.fetchArticles();
  }

  Future<void> _refresh() async {
    setState(() {
      _futureArticles = _newsService.fetchArticles();
    });
    await _futureArticles;
  }

  void _openDetail(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailScreen(article: article)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SpaceNews Core'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Article>>(
          future: _futureArticles,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                  child: Text('Gagal memuat berita: ${snapshot.error}'));
            }
            final articles = snapshot.data ?? [];
            if (articles.isEmpty) {
              return const Center(child: Text('Belum ada berita.'));
            }

            final headline = articles.first;
            final rest = articles.skip(1).toList();

            return ListView(
              children: [
                // Banner Headline News
                GestureDetector(
                  onTap: () => _openDetail(headline),
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.indigo,
                      image: headline.imageUrl.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(headline.imageUrl),
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(
                                Colors.black.withOpacity(0.35),
                                BlendMode.darken,
                              ),
                            )
                          : null,
                    ),
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      headline.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Kumpulan berita lainnya, dimuat secara dinamis dari API.
                ...rest.map(
                  (a) => NewsCard(article: a, onTap: () => _openDetail(a)),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      ),
    );
  }
}
