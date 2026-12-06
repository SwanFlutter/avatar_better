/// Returns up to two initials from [text].
///
/// The first character of each non-empty word is kept, so `John Doe` becomes
/// `JD`. The result is always upper-cased and never longer than two characters.
String initialsFromText(String? text) {
  if (text == null || text.trim().isEmpty) return '';

  final StringBuffer result = StringBuffer();
  for (final word in text.split(' ')) {
    final trimmed = word.trim();
    if (trimmed.isNotEmpty && result.length < 2) {
      result.write(trimmed[0]);
    }
    if (result.length == 2) break;
  }
  return result.toString().toUpperCase();
}
