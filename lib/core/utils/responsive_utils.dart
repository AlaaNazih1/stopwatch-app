import 'dart:math' as math;

import 'package:flutter/widgets.dart';

extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);

  bool get isCompactHeight => screenSize.height < 700;

  double widthFactor(double factor) => screenSize.width * factor;

  double responsiveValue({
    required double min,
    required double max,
    required double fraction,
  }) {
    return math.max(min, math.min(max, widthFactor(fraction)));
  }
}
