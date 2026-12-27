import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:flutter_ui_fundamentals/main.dart';
import 'package:flutter_ui_fundamentals/models/course.dart';
import 'package:flutter_ui_fundamentals/providers/course_provider.dart';
import 'package:flutter_ui_fundamentals/repositories/course_repository.dart';
import 'package:flutter_ui_fundamentals/services/course_data_source.dart';

class FakeCourseDataSource implements CourseDataSource {
  final List<Course> _items = [
    Course(
      id: 1,
      code: 'MOB01',
      title: 'Git & GitHub',
      credits: 2,
      status: 'done',
    ),
    Course(
      id: 2,
      code: 'MOB02',
      title: 'Dart Fundamentals',
      credits: 2,
      status: 'done',
    ),
    Course(
      id: 3,
      code: 'MOB03',
      title: 'Flutter UI Fundamentals',
      credits: 3,
      status: 'active',
    ),
  ];

  @override
  Future<List<Course>> getCourses() async {
    return List<Course>.from(_items);
  }

  @override
  Future<Course> createCourse(Course course) async {
    final created = Course(
      id: _items.length + 1,
      code: course.code,
      title: course.title,
      credits: course.credits,
      status: course.status,
    );
    _items.add(created);
    return created;
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = Course(
        id: id,
        code: course.code,
        title: course.title,
        credits: course.credits,
        status: course.status,
      );
    }
  }

  @override
  Future<void> deleteCourse(int id) async {
    _items.removeWhere((item) => item.id == id);
  }
}

void main() {
  testWidgets('Course Explorer berhasil dibangun dengan FakeCourseDataSource',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CourseProvider(
          CourseRepository(FakeCourseDataSource()),
        )..loadCourses(),
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(MyApp), findsOneWidget);
    expect(find.text('Course Explorer v2'), findsOneWidget);
    expect(find.text('Git & GitHub'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
