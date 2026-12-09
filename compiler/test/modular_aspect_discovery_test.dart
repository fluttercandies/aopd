// Copyright 2026 AOPD contributors. All rights reserved.
// Use of this source code is governed by the MIT license in the LICENSE file.

// Regression guard for resident/multi-entry compilation. Aspect annotations
// must survive one modular pass so a later delta can discover the same advice
// and weave newly compiled call sites.

import 'package:kernel/ast.dart';

import '../transformer/aop_transformer.dart';
import '_harness.dart';

void main() {
  final Uri annotationsFile = Uri.parse('file:///annotations.dart');

  final Library aspectAnnotationLibrary = Library(
    Uri.parse('package:aopd/src/annotations/aspect.dart'),
    fileUri: annotationsFile,
  );
  final Class aspectAnnotationClass = Class(
    name: 'Aspect',
    fileUri: annotationsFile,
  );
  aspectAnnotationLibrary.addClass(aspectAnnotationClass);
  final Constructor aspectConstructor = Constructor(
    FunctionNode(EmptyStatement()),
    name: Name(''),
    fileUri: annotationsFile,
  );
  aspectAnnotationClass.addConstructor(aspectConstructor);

  final Library callAnnotationLibrary = Library(
    Uri.parse('package:aopd/src/annotations/call.dart'),
    fileUri: annotationsFile,
  );
  final Class callAnnotationClass = Class(
    name: 'Call',
    fileUri: annotationsFile,
  );
  callAnnotationLibrary.addClass(callAnnotationClass);
  final Constructor callConstructor = Constructor(
    FunctionNode(EmptyStatement()),
    name: Name(''),
    fileUri: annotationsFile,
  );
  callAnnotationClass.addConstructor(callConstructor);

  final Uri adviceFile = Uri.parse('file:///advice.dart');
  final Library adviceLibrary = Library(
    Uri.parse('package:t/advice.dart'),
    fileUri: adviceFile,
  );
  final Class adviceClass = Class(name: 'ExampleAspect', fileUri: adviceFile);
  adviceClass.annotations = <Expression>[
    ConstructorInvocation(aspectConstructor, Arguments.empty()),
  ];
  adviceLibrary.addClass(adviceClass);
  final Procedure advice = Procedure(
    Name('intercept'),
    ProcedureKind.Method,
    FunctionNode(EmptyStatement()),
    isStatic: true,
    fileUri: adviceFile,
  );
  advice.annotations = <Expression>[
    ConstructorInvocation(
      callConstructor,
      Arguments(
        ExpressionList(
          StringLiteral('package:t/target.dart'),
          StringLiteral('Target'),
          StringLiteral('+run'),
        ),
      ),
    ),
  ];
  adviceClass.addProcedure(advice);

  final Library firstDelta = Library(
    Uri.parse('package:t/first.dart'),
    fileUri: Uri.parse('file:///first.dart'),
  );
  final Library secondDelta = Library(
    Uri.parse('package:t/second.dart'),
    fileUri: Uri.parse('file:///second.dart'),
  );
  final Component component = Component(
    libraries: <Library>[
      aspectAnnotationLibrary,
      callAnnotationLibrary,
      adviceLibrary,
      firstDelta,
      secondDelta,
    ],
  );
  final AopWrapperTransformer transformer = AopWrapperTransformer();

  group('aspect discovery survives modular passes', () {
    transformer.transformAspects(
      component,
      librariesToTransform: <Library>[firstDelta],
      logger: (_) {},
    );
    check(
      advice.annotations.length == 1,
      'first pass retains the advice annotation',
    );
    check(
      transformer.aopItemInfoList.length == 1,
      'first pass discovers the advice',
    );

    transformer.transformAspects(
      component,
      librariesToTransform: <Library>[secondDelta],
      logger: (_) {},
    );
    check(
      advice.annotations.length == 1,
      'second pass still retains the advice annotation',
    );
    check(
      transformer.aopItemInfoList.length == 1,
      'second pass rediscovers the advice for the new delta',
    );
  });

  finish();
}
