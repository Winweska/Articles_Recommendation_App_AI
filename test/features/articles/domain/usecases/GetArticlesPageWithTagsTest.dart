import 'package:article_recommendation_system/features/articles/domain/entities/article.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:article_recommendation_system/features/articles/domain/usecases/get_articles_with_tags.dart';
import '../../../../mocks.dart';

void main() {
  test('delegates to repository.getArticlesByPageWithTags', () async {
    final repo = MockArticleRepository();
    final usecase = GetArticlesPageWithTagsUseCase(repo);
    final tags = ['dart'];
    when(() => repo.getArticlesByPageWithTags(3, tags: tags))
        .thenAnswer((_) async => const Right(<Article>[]));

    final res = await usecase(3, tags);

    expect(res.isRight(), true);
    verify(() => repo.getArticlesByPageWithTags(3, tags: tags)).called(1);
  });
}
