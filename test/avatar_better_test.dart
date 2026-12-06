import 'dart:typed_data';

import 'package:avatar_better/avatar_better.dart';
import 'package:avatar_better/profile/profile.dart';
import 'package:avatar_better/src/tools/extensions/text_to_color.dart';
import 'package:avatar_better/src/tools/gradiant_random_tools.dart';
import 'package:avatar_better/src/widget/avatar_content.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('initials helper', () {
    test('takes the first letter of up to two words', () {
      expect(AvatarCircleExtensions.initials('John Doe'), 'JD');
      expect(AvatarCircleExtensions.initials('solo'), 'S');
      expect(AvatarCircleExtensions.initials('  extra   spaces here '), 'ES');
      expect(AvatarCircleExtensions.initials(''), '');
    });

    test('Avatar and Profile helpers agree', () {
      const text = 'Ada Lovelace';
      expect(
        AvatarCircleExtensions.initials(text),
        ProfileExtensions.initials(text),
      );
    });
  });

  group('Avatar', () {
    test('throws when randomColor and randomGradient are both enabled', () {
      expect(
        () => Avatar(text: 'x', randomColor: true, randomGradient: true),
        throwsException,
      );
    });

    test('explicit background color disables the random flags', () {
      final avatar = Avatar(
        text: 'x',
        backgroundColor: Colors.red,
        randomGradient: true,
      );

      expect(avatar.backgroundColor, Colors.red);
      expect(avatar.gradientBackgroundColor, isNull);
    });

    test('random color is derived from the text', () {
      final first = Avatar(text: 'John Doe');
      final second = Avatar(text: 'John Doe');

      expect(first.backgroundColor, second.backgroundColor);
    });

    test('falls back to a text color when random colors are disabled', () {
      final avatar = Avatar(
        text: 'John Doe',
        randomColor: false,
        randomGradient: false,
      );

      expect(avatar.backgroundColor, isNotNull);
    });

    testWidgets('renders the text initials', (tester) async {
      await tester.pumpWidget(_wrap(Avatar(text: 'John Doe', radius: 20)));

      expect(find.text('JD'), findsOneWidget);
    });
  });

  group('Profile', () {
    test('falls back to green when no color is provided', () {
      final profile = Profile(
        text: 'x',
        radius: 10,
        randomColor: false,
        randomGradient: false,
      );

      expect(profile.backgroundColor, Colors.green);
    });

    testWidgets('renders initials and the picker action', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Profile(
            text: 'Jane Doe',
            radius: 20,
            randomColor: false,
            randomGradient: false,
          ),
        ),
      );

      expect(find.text('JD'), findsOneWidget);
      expect(find.byIcon(Icons.camera), findsOneWidget);
    });
  });

  group('AvatarContent', () {
    testWidgets('shows initials when there is no image', (tester) async {
      await tester.pumpWidget(
        _wrap(const AvatarContent(text: 'John Doe', style: TextStyle())),
      );

      expect(find.text('JD'), findsOneWidget);
    });

    testWidgets('keeps the initials while the image cannot be decoded', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          AvatarContent(
            image: MemoryImage(Uint8List.fromList([1, 2, 3, 4])),
            text: 'John Doe',
            style: const TextStyle(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('JD'), findsOneWidget);
    });
  });

  group('configuration classes', () {
    test('BottomSheetStyles exposes defaults', () {
      final styles = BottomSheetStyles();

      expect(styles.elevation, 4.0);
      expect(styles.middleText, 'OR');
      expect(styles.backgroundColor, Colors.white);
    });

    test('GalleryBottom and CameraButton expose defaults', () {
      final gallery = GalleryBottom();
      final camera = CameraButton();

      expect(gallery.text, 'Browse Gallery');
      expect(gallery.color, isNotNull);
      expect(camera.text, 'Use camera');
      expect(camera.color, isNotNull);
    });
  });

  group('color and gradient tools', () {
    test('text to color is deterministic', () {
      expect(TextToColor.toColor('John'), TextToColor.toColor('John'));
      expect(TextToColor.toColor(null), TextToColor.toColor(null));
    });

    test('gradient generation is deterministic for the same name', () {
      final first = GradientRandomTools.getGradient('John');
      final second = GradientRandomTools.getGradient('John');

      expect(first.colors, second.colors);
    });

    test('text colors are vivid and spread across the hue wheel', () {
      final colors = List.generate(
        60,
        (index) => TextToColor.toColor('user $index'),
      );

      expect(colors.toSet().length, greaterThan(50));

      final hues = <int>{};
      for (final color in colors) {
        final hsl = HSLColor.fromColor(color);
        hues.add(hsl.hue.round());
        expect(hsl.saturation, greaterThanOrEqualTo(0.5));
        expect(hsl.lightness, inInclusiveRange(0.3, 0.5));
      }
      expect(hues.length, greaterThan(40));
    });

    test('gradient pool covers a wide range of palettes', () {
      final gradients = List.generate(
        120,
        (index) => GradientRandomTools.getGradient('user $index'),
      );
      final distinct = gradients.map((g) => g.colors.join(',')).toSet();

      expect(distinct.length, greaterThan(50));
    });

    test('material and mixed gradients stay deterministic', () {
      for (final name in ['John', 'Ada', 'Zagros']) {
        expect(
          GradientRandomTools.getGradient(name, material: true).colors,
          GradientRandomTools.getGradient(name, material: true).colors,
        );
        expect(
          GradientRandomTools.getGradient(name, dynamicMix: true).colors,
          GradientRandomTools.getGradient(name, dynamicMix: true).colors,
        );
      }
    });
  });
}
