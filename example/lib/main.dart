import 'package:example/aop/aspects/aspects.dart';
import 'package:example/app/aopd_showcase_app.dart';
import 'package:flutter/material.dart';

void main() {
  ensureExampleAspectsLinked();
  runApp(const AopdShowcaseApp());
}
