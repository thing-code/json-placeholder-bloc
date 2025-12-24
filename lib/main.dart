import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:placeholder_app/bloc/post_bloc.dart';
import 'package:placeholder_app/config.dart';
import 'package:placeholder_app/model.dart';
import 'package:placeholder_app/service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDependency();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PostBloc(di<PostService>())..add(PostEvent.fetched()),
      child: PostListView(),
    );
  }
}

class PostListView extends StatefulWidget {
  const PostListView({super.key});

  @override
  State<PostListView> createState() => _PostListViewState();
}

class _PostListViewState extends State<PostListView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<PostBloc>().add(const PostEvent.fetched());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('JSON Placeholder')),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          return switch (state) {
            PostStateInitial() => _buildLoading([]),
            PostStateLoading(:var posts) => _buildLoading(posts),
            PostStateError(:var posts, :var error) => _buildErrorState(
              posts,
              error.toString(),
            ),
            PostStateSuccess(:var posts) => _buildSuccessState(posts),
          };
        },
      ),
    );
  }

  Widget _buildLoading(List<Post> posts) {
    if (posts.isNotEmpty) {
      return _buildListView(posts: posts);
    }
    return Center(child: CircularProgressIndicator());
  }

  Widget _buildSuccessState(List<Post> posts) {
    if (posts.isNotEmpty) {
      return _buildListView(posts: posts);
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'No posts available',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(List<Post> posts, String error) {
    if (posts.isNotEmpty) {
      return _buildListView(posts: posts, error: error);
    }

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16,
          children: [
            Icon(Icons.close, size: 48, color: Colors.red),
            Text(
              "An Error Has Occured.",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            Text(error, textAlign: TextAlign.center),
            FilledButton.tonal(
              onPressed: () => context.read<PostBloc>().add(PostEvent.retry()),
              child: Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView({required List<Post> posts, String? error}) {
    Widget? errorWidget() {
      if (error == null) return null;
      return Center(child: Text(error));
    }

    return Column(
      spacing: 16,
      children: [
        ?errorWidget(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async =>
                context.read<PostBloc>().add(PostEvent.refresh()),
            child: ListView.separated(
              controller: _scrollController,
              physics: AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16),
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemCount: posts.length + 1,
              itemBuilder: (context, index) {
                if (index >= posts.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final post = posts[index];

                return Card(
                  margin: EdgeInsets.zero,
                  color: Colors.deepPurple.shade200,
                  child: ListTile(
                    title: Text(
                      post.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(post.body),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

final di = GetIt.instance;

void initDependency() {
  di.registerLazySingleton<Dio>(() => ApiClient.create());
  di.registerLazySingleton<PostService>(() => PostService(di()));
}
