import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/model.dart';
import 'package:placeholder_app/service.dart';

part 'post_bloc.freezed.dart';
part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostService service;

  PostBloc(this.service) : super(PostStateInitial()) {
    on<_PostsFetched>(_onPostFetched);
    on<_PostsRefresh>(_onPostRefresh);
    on<_PostsRetry>(_onPostRetry);
  }

  Future<void> _onPostFetched(PostEvent event, Emitter<PostState> emit) async {
    await state.when(
      initial: () async {
        emit(PostState.loading());
        await _init(emit);
      },
      loading: (posts, page) async {},
      success: (posts, page, hasReachedMax) async {
        if (hasReachedMax) return;

        emit(PostState.loading(page: page, posts: posts));

        await _more(emit, posts, page);
      },
      error: (posts, page, error) async =>
          emit(PostState.error(page: page, error: error)),
    );
  }

  Future<void> _onPostRefresh(PostEvent event, Emitter<PostState> emit) async {}
  Future<void> _onPostRetry(PostEvent event, Emitter<PostState> emit) async {}

  Future<void> _init(Emitter<PostState> emit) async {
    final result = await service.get(1);

    result.when(
      success: (data) => emit(PostState.success(posts: data, page: 1)),
      failure: (error) => emit(PostState.error(page: 1, error: error)),
    );
  }

  Future<void> _more(
    Emitter<PostState> emit,
    List<Post> currentPosts,
    int currentPage,
  ) async {
    final result = await service.get(currentPage + 1);

    result.when(
      success: (data) {
        if (currentPage == 10) {
          emit(
            PostState.success(
              posts: currentPosts,
              page: currentPage,
              hasReachedMax: true,
            ),
          );
        } else {
          emit(
            PostState.success(
              posts: [...currentPosts, ...data],
              page: currentPage + 1,
            ),
          );
        }
      },
      failure: (error) =>
          emit(PostState.error(page: currentPage, error: error)),
    );
  }
}
