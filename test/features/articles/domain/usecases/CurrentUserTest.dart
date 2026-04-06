import 'package:article_recommendation_system/core/common/entities/user.dart';
import 'package:article_recommendation_system/core/usecase/usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:article_recommendation_system/features/articles/domain/usecases/current_user.dart';
import '../../../../mocks.dart';

void main() {
  group('CurrentUser usecase', () {
    late MockUserTagRepository repo;
    late CurrentUser usecase;

    setUp(() {
      repo = MockUserTagRepository();
      usecase = CurrentUser(repo);
    });

    test('delegates to userTagRepository.currentUser and returns the user',
        () async {
      // ARRANGE
      final fakeUser = User(
        id: 'u1',
        email: 'john@example.com',
        name: 'John',
      );

      when(() => repo.currentUser()).thenAnswer((_) async => Right(fakeUser));

      // ACT
      final res = await usecase(NoParams());

      // ASSERT
      expect(res.isRight(), true);
      res.match(
        (failure) => fail('Expected Right, got Left: $failure'),
        (user) {
          expect(user.id, 'u1');
          expect(user.email, 'john@example.com');
          expect(user.name, 'John');
        },
      );

      // ASSERT
      verify(() => repo.currentUser()).called(1);
      verifyNoMoreInteractions(repo);
    });
  });
}
