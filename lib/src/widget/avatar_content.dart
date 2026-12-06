import 'package:avatar_better/src/tools/extensions/initials.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a custom [child], an image, or the initials of [text].
///
/// While [image] is loading - and if it fails to load - the initials of [text]
/// are shown instead, so the avatar is never empty.
class AvatarContent extends StatelessWidget {
  const AvatarContent({
    super.key,
    this.image,
    this.text,
    this.style,
    this.child,
    this.fit = BoxFit.cover,
  });

  /// Image to display, clipped to a circle.
  final ImageProvider? image;

  /// Text used to build the initials shown as placeholder.
  final String? text;

  /// Style applied to the initials.
  final TextStyle? style;

  /// Custom widget displayed instead of the image and initials.
  final Widget? child;

  /// How the image is fitted inside the circle.
  final BoxFit fit;

  Widget _initials() => Text(
    initialsFromText(text),
    style: style,
    maxLines: 1,
    textAlign: TextAlign.center,
  );

  @override
  Widget build(BuildContext context) {
    if (child != null) return child!;

    final ImageProvider? provider = image;
    if (provider == null) return _initials();

    return ClipOval(
      child: Image(
        image: provider,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _initials(),
        errorBuilder: (context, error, stackTrace) => _initials(),
      ),
    );
  }
}
