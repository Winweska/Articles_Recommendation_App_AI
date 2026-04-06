import 'dart:io';
import 'package:article_recommendation_system/features/articles/domain/entities/article.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:article_recommendation_system/features/articles/domain/usecases/upload_article.dart';
import '../../../../mocks.dart';

void main() {
  late MockArticleRepository repo;
  late UploadArticle usecase;

  setUpAll(() {
    registerFallbackValue(FakeFile());
  });

  setUp(() {
    repo = MockArticleRepository();
    usecase = UploadArticle(repo);
  });

  test('passes all params to repository.uploadArticle and returns Article',
      () async {
    // Arrange
    final file = FakeFile() as File;
    final params = UploadArticleParams(
      image: file,
      title: 'T',
      postedId: 'u1',
      author: 'A',
      date: '2025-01-01',
      description: 'Desc',
      tags: ['x'],
      body: 'Body',
    );

    final article = Article(
      id: '42',
      title: 'T',
      author: 'A',
      date: '2025-01-01',
      description: 'Desc',
      tags: const ['x'],
      body: 'Body',
    );

    when(() => repo.uploadArticle(
          image: any(named: 'image'),
          title: any(named: 'title'),
          author: any(named: 'author'),
          date: any(named: 'date'),
          description: any(named: 'description'),
          tags: any(named: 'tags'),
          body: any(named: 'body'),
        )).thenAnswer((_) async => Right(article));

    // Act
    final result = await usecase(params);

    // Assert
    expect(result.isRight(), true);
    result.match(
      (_) => fail('Expected Right'),
      (r) => expect(r, article),
    );

    verify(() => repo.uploadArticle(
          image: file,
          title: 'T',
          author: 'A',
          date: '2025-01-01',
          description: 'Desc',
          tags: ['x'],
          body: 'Body',
        )).called(1);

    verifyNoMoreInteractions(repo);
  });
}
