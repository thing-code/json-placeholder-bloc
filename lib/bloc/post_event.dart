part of 'post_bloc.dart';

@freezed
class PostEvent with _$PostEvent {
  const factory PostEvent.fetched() = _PostsFetched;
  const factory PostEvent.refresh() = _PostsRefresh;
  const factory PostEvent.retry() = _PostsRetry;
}