// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_form.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostForm {

 String get content; File? get photo;
/// Create a copy of PostForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostFormCopyWith<PostForm> get copyWith => _$PostFormCopyWithImpl<PostForm>(this as PostForm, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostForm;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostForm&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.photo, _this.photo) || other.photo == _this.photo));
}


@override
int get hashCode {
  final _this = this as PostForm;
  return Object.hash(runtimeType,_this.content,_this.photo);
}

@override
String toString() {
  final _this = this as PostForm;
  return 'PostForm(content: ${_this.content}, photo: ${_this.photo})';
}


}

/// @nodoc
abstract mixin class $PostFormCopyWith<$Res>  {
  factory $PostFormCopyWith(PostForm value, $Res Function(PostForm) _then) = _$PostFormCopyWithImpl;
@useResult
$Res call({
 String content, File? photo
});




}
/// @nodoc
class _$PostFormCopyWithImpl<$Res>
    implements $PostFormCopyWith<$Res> {
  _$PostFormCopyWithImpl(this._self, this._then);

  final PostForm _self;
  final $Res Function(PostForm) _then;

/// Create a copy of PostForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? photo = freezed,}) {
  return _then(PostForm(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as File?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostForm].
extension PostFormPatterns on PostForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostForm() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostForm value)  $default,){
final _that = this;
switch (_that) {
case _PostForm():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostForm value)?  $default,){
final _that = this;
switch (_that) {
case _PostForm() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String content,  File? photo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostForm() when $default != null:
return $default(_that.content,_that.photo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String content,  File? photo)  $default,) {final _that = this;
switch (_that) {
case _PostForm():
return $default(_that.content,_that.photo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String content,  File? photo)?  $default,) {final _that = this;
switch (_that) {
case _PostForm() when $default != null:
return $default(_that.content,_that.photo);case _:
  return null;

}
}

}

/// @nodoc


class _PostForm extends PostForm {
  const _PostForm({required this.content, this.photo}): super._();
  

@override final  String content;
@override final  File? photo;

/// Create a copy of PostForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostFormCopyWith<_PostForm> get copyWith => __$PostFormCopyWithImpl<_PostForm>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostForm&&(identical(other.content, content) || other.content == content)&&(identical(other.photo, photo) || other.photo == photo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,content,photo);
}

@override
String toString() {
    return 'PostForm(content: $content, photo: $photo)';
}


}

/// @nodoc
abstract mixin class _$PostFormCopyWith<$Res> implements $PostFormCopyWith<$Res> {
  factory _$PostFormCopyWith(_PostForm value, $Res Function(_PostForm) _then) = __$PostFormCopyWithImpl;
@override @useResult
$Res call({
 String content, File? photo
});




}
/// @nodoc
class __$PostFormCopyWithImpl<$Res>
    implements _$PostFormCopyWith<$Res> {
  __$PostFormCopyWithImpl(this._self, this._then);

  final _PostForm _self;
  final $Res Function(_PostForm) _then;

/// Create a copy of PostForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? photo = freezed,}) {
  return _then(_PostForm(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as File?,
  ));
}


}

// dart format on
