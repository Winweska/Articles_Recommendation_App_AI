import 'package:article_recommendation_system/features/articles/domain/entities/article.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:article_recommendation_system/features/articles/domain/usecases/get_articles_page.dart';
import '../../../../mocks.dart';

void main() {
  test('delegates to repository.getArticlesPage', () async {
    final repo = MockArticleRepository();
    final usecase = GetArticlesPageUseCase(repo);
    when(() => repo.getArticlesPage(2))
        .thenAnswer((_) async => const Right(<Article>[]));

    final res = await usecase(2);

    expect(res.isRight(), true);
    verify(() => repo.getArticlesPage(2)).called(1);
  });
}
