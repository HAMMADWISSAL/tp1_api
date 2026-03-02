class Emoji {
  final String name;
  final String category;
  final String group;
  final List<String> htmlCode; // API returns array like ["&#128512;"]
  final List<String> unicode; // API returns array like ["U+1F600"]

  Emoji({
    required this.name,
    required this.category,
    required this.group,
    required this.htmlCode,
    required this.unicode,
  });

  // Convert JSON to Emoji object
  factory Emoji.fromJson(Map<String, dynamic> json) => Emoji(
        name: json['name'] ?? '',
        category: json['category'] ?? '',
        group: json['group'] ?? '',
        htmlCode: (json['htmlCode'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
        unicode: (json['unicode'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      );

  // Convert Emoji object to JSON
  Map<String, dynamic> toJson() => {
        'name': name,
        'category': category,
        'group': group,
        'htmlCode': htmlCode,
        'unicode': unicode,
      };

  // Helper to get a displayable emoji character.
  // Prefer `unicode` array (e.g. "U+1F600"), else fall back to parsing decimal from htmlCode ("&#128512;").
  String get emojiChar {
    try {
      if (unicode.isNotEmpty) {
        final u = unicode.first.replaceAll('U+', '').replaceAll('u+', '');
        final codePoint = int.parse(u, radix: 16);
        return String.fromCharCode(codePoint);
      }
      if (htmlCode.isNotEmpty) {
        final s = htmlCode.first; // e.g. "&#128512;"
        final match = RegExp(r'\d+').firstMatch(s);
        if (match != null) {
          final cp = int.parse(match.group(0)!);
          return String.fromCharCode(cp);
        }
      }
    } catch (_) {}
    return '?';
  }
}
