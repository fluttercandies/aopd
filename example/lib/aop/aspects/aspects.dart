import 'advanced_recipes_aspect.dart';
import 'arg_rewrite_aspect.dart';
import 'around_advice_aspect.dart';
import 'auto_analytics_aspect.dart';
import 'basic_annotations_aspect.dart';
import 'coverage_aspect.dart';
import 'exception_guard_aspect.dart';
import 'feature_flag_aspect.dart';
import 'framework_patch_aspect.dart';
import 'inject_class_aspect.dart';
import 'json_model_aspect.dart';
import 'network_tracing_aspect.dart';
import 'performance_aspect.dart';
import 'wildcard_coverage_aspect.dart';

export 'advanced_recipes_aspect.dart';
export 'arg_rewrite_aspect.dart';
export 'around_advice_aspect.dart';
export 'auto_analytics_aspect.dart';
export 'basic_annotations_aspect.dart';
export 'coverage_aspect.dart';
export 'exception_guard_aspect.dart';
export 'feature_flag_aspect.dart';
export 'framework_patch_aspect.dart';
export 'inject_class_aspect.dart';
export 'json_model_aspect.dart';
export 'network_tracing_aspect.dart';
export 'performance_aspect.dart';
export 'wildcard_coverage_aspect.dart';

// A barrel made only of exports is not a reliable reachability root during
// resident/multi-entry compilation: a frontend server can compile target
// libraries before it needs to resolve any exported aspect name. Type literals
// create real dependencies on every aspect library, and calling this function
// from each entrypoint makes those dependencies part of the initial component.
const List<Type> _linkedAspectTypes = <Type>[
  AdvancedRecipesAspect,
  ArgRewriteAspect,
  AroundAdviceAspect,
  AutoAnalyticsAspect,
  BasicAnnotationsAspect,
  CoverageAspect,
  ExceptionGuardAspect,
  FeatureFlagAspect,
  FrameworkPatchAspect,
  InjectClassAspect,
  JsonModelAspect,
  NetworkTracingAspect,
  PerformanceAspect,
  WildcardCoverageAspect,
];

@pragma('vm:entry-point')
void ensureExampleAspectsLinked() {
  if (_linkedAspectTypes.length != 14) {
    throw StateError('The example aspect registry is incomplete.');
  }
}
