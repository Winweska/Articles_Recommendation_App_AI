import 'package:flutter_test/flutter_test.dart';
import 'package:article_recommendation_system/features/articles/domain/entities/article.dart';

void main() {
  test('creates Article', () {
    final a = Article(
      id: '1',
      title: 't',
      author: 'a',
      date: '2025-01-01',
      description: 'd',
      tags: ['flutter'],
      body: 'b',
    );
    expect(a.title, 't');
    expect(a.tags, contains('flutter'));
    expect(a.date, '2025-01-01');
    expect(a.author, 'a');
    expect(a.description, 'd');
    expect(a.body, 'b');
    expect(a.id, '1');
  });
}
