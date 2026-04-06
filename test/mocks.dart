import 'dart:io';
import 'package:mocktail/mocktail.dart';
import 'package:article_recommendation_system/features/articles/domain/repositories/article_repository.dart';
import 'package:article_recommendation_system/features/articles/domain/repositories/user_tag_repository.dart';

class MockArticleRepository extends Mock implements ArticleRepository {}

class MockUserTagRepository extends Mock implements UserTagRepository {}

class FakeFile extends Fake implements File {}
