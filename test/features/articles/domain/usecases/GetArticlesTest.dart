import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:article_recommendation_system/features/articles/domain/entities/article.dart';
import 'package:article_recommendation_system/features/articles/domain/usecases/download_articles.dart';
import 'package:article_recommendation_system/core/error/failures.dart';

import '../../../../mocks.dart';

void main() {
  late MockArticleRepository repo;
  late GetArticlesUseCase usecase;

  setUp(() {
    repo = MockArticleRepository();
    usecase = GetArticlesUseCase(repo);
  });

  test('calls getAllArticles when tags are null', () async {
    final articles = [
      Article(
          id: '1',
          title: 't',
          author: 'a',
          date: '2024-01-01',
          description: 'd',
          tags: [],
          body: 'b')
    ];

    when(() => repo.getAllArticles()).thenAnswer((_) async => Right(articles));

    final result = await usecase();

    expect(result.isRight(), true);
    result.match(
      (l) => fail('expected Right'),
      (r) => expect(r, articles),
    );
    verify(() => repo.getAllArticles()).called(1);
    verifyNever(() => repo.getArticlesByTags(any()));
  });

  test('calls getArticlesByTags when tags are not empty', () async {
    final tags = ['flutter', 'ai'];
    when(() => repo.getArticlesByTags(tags))
        .thenAnswer((_) async => const Right(<Article>[]));

    final result = await usecase(tags: tags);

    expect(result.isRight(), true);
    verify(() => repo.getArticlesByTags(tags)).called(1);
    verifyNever(() => repo.getAllArticles());
  });

  test('propagates Failure', () async {
    when(() => repo.getAllArticles())
        .thenAnswer((_) async => Left(Failure("Error fetching articles")));

    final result = await usecase();

    expect(result.isLeft(), true);
  });
}
