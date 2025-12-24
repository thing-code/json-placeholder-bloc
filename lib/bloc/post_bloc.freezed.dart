// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostEvent()';
}


}

/// @nodoc
class $PostEventCopyWith<$Res>  {
$PostEventCopyWith(PostEvent _, $Res Function(PostEvent) __);
}


/// Adds pattern-matching-related methods to [PostEvent].
extension PostEventPatterns on PostEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PostsFetched value)?  fetched,TResult Function( _PostsRefresh value)?  refresh,TResult Function( _PostsRetry value)?  retry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostsFetched() when fetched != null:
return fetched(_that);case _PostsRefresh() when refresh != null:
return refresh(_that);case _PostsRetry() when retry != null:
return retry(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PostsFetched value)  fetched,required TResult Function( _PostsRefresh value)  refresh,required TResult Function( _PostsRetry value)  retry,}){
final _that = this;
switch (_that) {
case _PostsFetched():
return fetched(_that);case _PostsRefresh():
return refresh(_that);case _PostsRetry():
return retry(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PostsFetched value)?  fetched,TResult? Function( _PostsRefresh value)?  refresh,TResult? Function( _PostsRetry value)?  retry,}){
final _that = this;
switch (_that) {
case _PostsFetched() when fetched != null:
return fetched(_that);case _PostsRefresh() when refresh != null:
return refresh(_that);case _PostsRetry() when retry != null:
return retry(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function()?  refresh,TResult Function()?  retry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostsFetched() when fetched != null:
return fetched();case _PostsRefresh() when refresh != null:
return refresh();case _PostsRetry() when retry != null:
return retry();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function()  refresh,required TResult Function()  retry,}) {final _that = this;
switch (_that) {
case _PostsFetched():
return fetched();case _PostsRefresh():
return refresh();case _PostsRetry():
return retry();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function()?  refresh,TResult? Function()?  retry,}) {final _that = this;
switch (_that) {
case _PostsFetched() when fetched != null:
return fetched();case _PostsRefresh() when refresh != null:
return refresh();case _PostsRetry() when retry != null:
return retry();case _:
  return null;

}
}

}

/// @nodoc


class _PostsFetched implements PostEvent {
  const _PostsFetched();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostsFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostEvent.fetched()';
}


}




/// @nodoc


class _PostsRefresh implements PostEvent {
  const _PostsRefresh();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostsRefresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostEvent.refresh()';
}


}




/// @nodoc


class _PostsRetry implements PostEvent {
  const _PostsRetry();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostsRetry);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostEvent.retry()';
}


}




/// @nodoc
mixin _$PostState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostState()';
}


}

/// @nodoc
class $PostStateCopyWith<$Res>  {
$PostStateCopyWith(PostState _, $Res Function(PostState) __);
}


/// Adds pattern-matching-related methods to [PostState].
extension PostStatePatterns on PostState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PostStateInitial value)?  initial,TResult Function( PostStateLoading value)?  loading,TResult Function( PostStateSuccess value)?  success,TResult Function( PostStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PostStateInitial() when initial != null:
return initial(_that);case PostStateLoading() when loading != null:
return loading(_that);case PostStateSuccess() when success != null:
return success(_that);case PostStateError() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PostStateInitial value)  initial,required TResult Function( PostStateLoading value)  loading,required TResult Function( PostStateSuccess value)  success,required TResult Function( PostStateError value)  error,}){
final _that = this;
switch (_that) {
case PostStateInitial():
return initial(_that);case PostStateLoading():
return loading(_that);case PostStateSuccess():
return success(_that);case PostStateError():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PostStateInitial value)?  initial,TResult? Function( PostStateLoading value)?  loading,TResult? Function( PostStateSuccess value)?  success,TResult? Function( PostStateError value)?  error,}){
final _that = this;
switch (_that) {
case PostStateInitial() when initial != null:
return initial(_that);case PostStateLoading() when loading != null:
return loading(_that);case PostStateSuccess() when success != null:
return success(_that);case PostStateError() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( List<Post> posts,  int page)?  loading,TResult Function( List<Post> posts,  int page,  bool hasReachedMax)?  success,TResult Function( List<Post> posts,  int page,  Object error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PostStateInitial() when initial != null:
return initial();case PostStateLoading() when loading != null:
return loading(_that.posts,_that.page);case PostStateSuccess() when success != null:
return success(_that.posts,_that.page,_that.hasReachedMax);case PostStateError() when error != null:
return error(_that.posts,_that.page,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( List<Post> posts,  int page)  loading,required TResult Function( List<Post> posts,  int page,  bool hasReachedMax)  success,required TResult Function( List<Post> posts,  int page,  Object error)  error,}) {final _that = this;
switch (_that) {
case PostStateInitial():
return initial();case PostStateLoading():
return loading(_that.posts,_that.page);case PostStateSuccess():
return success(_that.posts,_that.page,_that.hasReachedMax);case PostStateError():
return error(_that.posts,_that.page,_that.error);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( List<Post> posts,  int page)?  loading,TResult? Function( List<Post> posts,  int page,  bool hasReachedMax)?  success,TResult? Function( List<Post> posts,  int page,  Object error)?  error,}) {final _that = this;
switch (_that) {
case PostStateInitial() when initial != null:
return initial();case PostStateLoading() when loading != null:
return loading(_that.posts,_that.page);case PostStateSuccess() when success != null:
return success(_that.posts,_that.page,_that.hasReachedMax);case PostStateError() when error != null:
return error(_that.posts,_that.page,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class PostStateInitial implements PostState {
  const PostStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostState.initial()';
}


}




/// @nodoc


class PostStateLoading implements PostState {
  const PostStateLoading({final  List<Post> posts = const [], this.page = 1}): _posts = posts;
  

 final  List<Post> _posts;
@JsonKey() List<Post> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}

@JsonKey() final  int page;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostStateLoadingCopyWith<PostStateLoading> get copyWith => _$PostStateLoadingCopyWithImpl<PostStateLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostStateLoading&&const DeepCollectionEquality().equals(other._posts, _posts)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_posts),page);

@override
String toString() {
  return 'PostState.loading(posts: $posts, page: $page)';
}


}

/// @nodoc
abstract mixin class $PostStateLoadingCopyWith<$Res> implements $PostStateCopyWith<$Res> {
  factory $PostStateLoadingCopyWith(PostStateLoading value, $Res Function(PostStateLoading) _then) = _$PostStateLoadingCopyWithImpl;
@useResult
$Res call({
 List<Post> posts, int page
});




}
/// @nodoc
class _$PostStateLoadingCopyWithImpl<$Res>
    implements $PostStateLoadingCopyWith<$Res> {
  _$PostStateLoadingCopyWithImpl(this._self, this._then);

  final PostStateLoading _self;
  final $Res Function(PostStateLoading) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? posts = null,Object? page = null,}) {
  return _then(PostStateLoading(
posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<Post>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PostStateSuccess implements PostState {
  const PostStateSuccess({required final  List<Post> posts, required this.page, this.hasReachedMax = false}): _posts = posts;
  

 final  List<Post> _posts;
 List<Post> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}

 final  int page;
@JsonKey() final  bool hasReachedMax;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostStateSuccessCopyWith<PostStateSuccess> get copyWith => _$PostStateSuccessCopyWithImpl<PostStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostStateSuccess&&const DeepCollectionEquality().equals(other._posts, _posts)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_posts),page,hasReachedMax);

@override
String toString() {
  return 'PostState.success(posts: $posts, page: $page, hasReachedMax: $hasReachedMax)';
}


}

/// @nodoc
abstract mixin class $PostStateSuccessCopyWith<$Res> implements $PostStateCopyWith<$Res> {
  factory $PostStateSuccessCopyWith(PostStateSuccess value, $Res Function(PostStateSuccess) _then) = _$PostStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<Post> posts, int page, bool hasReachedMax
});




}
/// @nodoc
class _$PostStateSuccessCopyWithImpl<$Res>
    implements $PostStateSuccessCopyWith<$Res> {
  _$PostStateSuccessCopyWithImpl(this._self, this._then);

  final PostStateSuccess _self;
  final $Res Function(PostStateSuccess) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? posts = null,Object? page = null,Object? hasReachedMax = null,}) {
  return _then(PostStateSuccess(
posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<Post>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PostStateError implements PostState {
  const PostStateError({final  List<Post> posts = const [], required this.page, required this.error}): _posts = posts;
  

 final  List<Post> _posts;
@JsonKey() List<Post> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}

 final  int page;
 final  Object error;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostStateErrorCopyWith<PostStateError> get copyWith => _$PostStateErrorCopyWithImpl<PostStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostStateError&&const DeepCollectionEquality().equals(other._posts, _posts)&&(identical(other.page, page) || other.page == page)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_posts),page,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'PostState.error(posts: $posts, page: $page, error: $error)';
}


}

/// @nodoc
abstract mixin class $PostStateErrorCopyWith<$Res> implements $PostStateCopyWith<$Res> {
  factory $PostStateErrorCopyWith(PostStateError value, $Res Function(PostStateError) _then) = _$PostStateErrorCopyWithImpl;
@useResult
$Res call({
 List<Post> posts, int page, Object error
});




}
/// @nodoc
class _$PostStateErrorCopyWithImpl<$Res>
    implements $PostStateErrorCopyWith<$Res> {
  _$PostStateErrorCopyWithImpl(this._self, this._then);

  final PostStateError _self;
  final $Res Function(PostStateError) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? posts = null,Object? page = null,Object? error = null,}) {
  return _then(PostStateError(
posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<Post>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error ,
  ));
}


}

// dart format on
