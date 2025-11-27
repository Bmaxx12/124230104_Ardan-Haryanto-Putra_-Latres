import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/apiService.dart';
import '../models/articleModel.dart';
import '../models/blogModel.dart';
import '../models/reportModel.dart';

class DetailPage extends StatefulWidget {
  final String menuType;
  final int itemId;

  const DetailPage({
    super.key,
    required this.menuType,
    required this.itemId,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final ApiController _apiController = ApiController();
  bool _isLoading = true;
  String _errorMessage = '';

  dynamic _item;

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      dynamic item;

      if (widget.menuType == 'articles') {
        item = await _apiController.fetchArticleDetail(widget.itemId);
      } else if (widget.menuType == 'blogs') {
        item = await _apiController.fetchBlogDetail(widget.itemId);
      } else {
        item = await _apiController.fetchReportDetail(widget.itemId);
      }

      setState(() {
        _item = item;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not launch URL'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getTitle() {
    switch (widget.menuType) {
      case 'articles':
        return 'News Detail';
      case 'blogs':
        return 'Blog Detail';
      case 'reports':
        return 'Report Detail';
      default:
        return 'Detail';
    }
  }

  String _formatDate(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading detail',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          _errorMessage,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _fetchDetail,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[700],
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
              : _buildDetailContent(),
      floatingActionButton: _item != null
          ? FloatingActionButton.extended(
              onPressed: () {
                String url = '';
                if (_item is ArticleModel) {
                  url = _item.url;
                } else if (_item is BlogModel) {
                  url = _item.url;
                } else if (_item is ReportModel) {
                  url = _item.url;
                }
                if (url.isNotEmpty) {
                  _launchURL(url);
                }
              },
              backgroundColor: Colors.blue[700],
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open Web'),
            )
          : null,
    );
  }

  Widget _buildDetailContent() {
    if (_item == null) {
      return const Center(child: Text('No data available'));
    }

    String title = '';
    String imageUrl = '';
    String newsSite = '';
    String summary = '';
    String publishedAt = '';

    if (_item is ArticleModel) {
      title = _item.title;
      imageUrl = _item.imageUrl;
      newsSite = _item.newsSite;
      summary = _item.summary;
      publishedAt = _item.publishedAt;
    } else if (_item is BlogModel) {
      title = _item.title;
      imageUrl = _item.imageUrl;
      newsSite = _item.newsSite;
      summary = _item.summary;
      publishedAt = _item.publishedAt;
    } else if (_item is ReportModel) {
      title = _item.title;
      imageUrl = _item.imageUrl;
      newsSite = _item.newsSite;
      summary = _item.summary;
      publishedAt = _item.publishedAt;
    }

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true, // TITLE DI TENGAH
            title: Text(
              _getTitle(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white, // TITLE MENJADI PUTIH
              ),
            ),
            background: imageUrl.isNotEmpty
                ? Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 64,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.7),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(
                        Icons.image,
                        size: 64,
                        color: Colors.grey,
                      ),
                    ),
                  ),
          ),
        ),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        newsSite,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.calendar_today,
                        size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      _formatDate(publishedAt),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  height: 1,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 20),

                Text(
                  summary,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
