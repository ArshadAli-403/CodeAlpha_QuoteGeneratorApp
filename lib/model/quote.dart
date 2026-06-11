/// Represents a single quote fetched from the Quotable API.
class Quote {
  final String id;
  final String content;
  final String author;
  final List<String> tags;

  const Quote({
    required this.id,
    required this.content,
    required this.author,
    required this.tags,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['_id'] as String? ?? '',
      content: json['content'] as String? ?? '',
      author: json['author'] as String? ?? 'Unknown',
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  @override
  String toString() => 'Quote(id: $id, author: $author)';
}
