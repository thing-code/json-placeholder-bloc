part of 'post_bloc.dart';

@freezed
sealed class PostState with _$PostState {
  const factory PostState.initial() = PostStateInitial;
  const factory PostState.loading({
    @Default([]) List<Post> posts,
    @Default(1) int page,
  }) = PostStateLoading;
  const factory PostState.success({
    required List<Post> posts,
    required int page,
    @Default(false) bool hasReachedMax,
  }) = PostStateSuccess;
  const factory PostState.error({
    @Default([]) List<Post> posts,
    required int page,
    required Object error,
  }) = PostStateError;
}
