import 'dart:io';

import 'package:avatar_better/profile/profile.dart';
import 'package:avatar_better/src/tools/gradient_circle_painter.dart';
import 'package:avatar_better/src/widget/none_border_avatar.dart';
import 'package:material_ui/material_ui.dart';

class IsBorderAvatar extends StatelessWidget {
  const IsBorderAvatar({super.key, required this.widget, required this.image});

  /// [widget]: The widget for the profile.
  final Profile widget;

  /// [image]: The image picked by the user, if any.
  final File? image;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientCirclePainter(
        gradientColors: widget.gradientWidthBorder,
        withBorder: widget.widthBorder,
      ),
      child: NoneBorderAvatar(widget: widget, image: image),
    );
  }
}
