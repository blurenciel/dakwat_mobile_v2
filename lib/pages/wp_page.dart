import 'package:flutter/material.dart';
import 'package:html_unescape/html_unescape.dart';
import '../services/api_service.dart';
import '../widgets/post_card.dart';
import '../widgets/shimmer_list.dart';
import '../utils/html_utils.dart';

class WPPage extends StatefulWidget {
  final String apiEndpoint;
  final String title;
  final bool showFullText;

  const WPPage({
    super.key,
    required this.apiEndpoint,
    required this.title,
    this.showFullText = false,
  });

  @override
  State<WPPage> createState() => _WPPageState();
}

class _WPPageState extends State<WPPage> with AutomaticKeepAliveClientMixin {
  List posts = [];
  bool loading = true;
  bool loadingMore = false;
  int page = 1;
  final int perPage = 5;
  final ScrollController _scrollController = ScrollController();
  final HtmlUnescape unescape = HtmlUnescape();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    fetchPosts();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !loadingMore) {
        loadMorePosts();
      }
    });
  }

  Future<void> fetchPosts({bool refresh = false}) async {
    if (refresh) page = 1;

    setState(() {
      if (refresh) loading = true;
    });

    final data = await ApiService.fetchPosts(widget.apiEndpoint, page, perPage);

    if (data != null) {
      setState(() {
        if (refresh) {
          posts = data;
        } else {
          posts.addAll(data);
        }
        loading = false;
        loadingMore = false;
      });
    } else {
      setState(() {
        loading = false;
        loadingMore = false;
      });
    }
  }

  Future<void> loadMorePosts() async {
    if (loadingMore) return;
    setState(() => loadingMore = true);
    page++;
    await fetchPosts();
  }

  Future<void> refreshPosts() async {
    await fetchPosts(refresh: true);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return loading
        ? const ShimmerList()
        : RefreshIndicator(
      onRefresh: refreshPosts,
      child: ListView.builder(
        controller: _scrollController,
        itemCount: posts.length + 1,
        itemBuilder: (context, index) {
          if (index == posts.length) {
            return loadingMore
                ? const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            )
                : const SizedBox();
          }

          final post = posts[index];
          String rawTitle = post['title']['rendered'] ?? '';
          String rawExcerpt = post['excerpt']['rendered'] ?? '';
          String title = unescape.convert(stripHtml(rawTitle));
          String excerpt = unescape.convert(stripHtml(rawExcerpt));

          String? imageUrl;
          try {
            final media = post['_embedded']['wp:featuredmedia'][0];
            final sizes = media['media_details']['sizes'];

            if (sizes['large'] != null) {
              imageUrl = sizes['large']['source_url'];
            } else if (sizes['medium_large'] != null) {
              imageUrl = sizes['medium_large']['source_url'];
            } else if (sizes['full'] != null) {
              imageUrl = sizes['full']['source_url'];
            } else {
              imageUrl = media['source_url'];
            }
          } catch (e) {
            final content = post['content']['rendered'] ?? '';
            final match = RegExp(r'<img[^>]+src="([^">]+)"')
                .firstMatch(content);
            if (match != null) {
              imageUrl = match.group(1);
            }
          }

          return PostCard(
            title: title,
            excerpt: excerpt,
            imageUrl: imageUrl,
            showFullText: widget.showFullText,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
