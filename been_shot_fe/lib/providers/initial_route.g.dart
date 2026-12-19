// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initial_route.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InitialRoute)
final initialRouteProvider = InitialRouteProvider._();

final class InitialRouteProvider
    extends $AsyncNotifierProvider<InitialRoute, String> {
  InitialRouteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialRouteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialRouteHash();

  @$internal
  @override
  InitialRoute create() => InitialRoute();
}

String _$initialRouteHash() => r'e99eae66c156c8c86c1e80e403f6a4b2a0749668';

abstract class _$InitialRoute extends $AsyncNotifier<String> {
  FutureOr<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String>, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String>, String>,
              AsyncValue<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
