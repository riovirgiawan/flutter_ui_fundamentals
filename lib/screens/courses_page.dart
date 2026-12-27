import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/change_notifier_demo.dart';
import '../widgets/course_card.dart';
import '../widgets/error_view.dart';
import '../widgets/favorite_summary.dart';
import '../widgets/value_notifier_demo.dart';
import 'add_course_page.dart';
import 'course_detail_page.dart';

const String _studentName = 'Gede Rio Virgiawan Saputra';
const String _studentId = '2415051015';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  bool showDetail = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (!mounted) return;
      final provider = context.read<CourseProvider>();
      if (provider.courses.isEmpty && !provider.isLoading) {
        provider.loadCourses();
      }
    });
  }

  void openCourseDetail(Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailPage(course: course),
      ),
    );
  }

  void toggleDetail() {
    setState(() {
      showDetail = !showDetail;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final provider = context.watch<CourseProvider>();

          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.error != null) {
            return ErrorView(
              message: provider.error!,
              onRetry: provider.loadCourses,
            );
          }

          if (provider.courses.isEmpty) {
            return const Center(
              child: Text('Belum ada data mata kuliah.'),
            );
          }

          final bool expanded = constraints.maxWidth >= 840;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daftar Course',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '$_studentId - $_studentName',
                ),
                const SizedBox(height: 16),

                const FavoriteSummary(),

                const SizedBox(height: 16),

                ElevatedButton.icon(
                  onPressed: toggleDetail,
                  icon: Icon(
                    showDetail
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  label: Text(
                    showDetail
                        ? 'Sembunyikan Detail'
                        : 'Tampilkan Detail',
                  ),
                ),

                const SizedBox(height: 16),

                if (!expanded)
                  Column(
                    children: provider.courses.map((course) {
                      return Column(
                        children: [
                          CourseCard(
                            course: course,
                            onTap: () => openCourseDetail(course),
                          ),
                          if (showDetail)
                            Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  'Detail: ${course.title} memiliki '
                                  '${course.credits} SKS dan status '
                                  '${course.status}.',
                                ),
                              ),
                            ),
                        ],
                      );
                    }).toList(),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.courses.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.5,
                    ),
                    itemBuilder: (context, index) {
                      final course = provider.courses[index];

                      return CourseCard(
                        course: course,
                        onTap: () => openCourseDetail(course),
                      );
                    },
                  ),

                const SizedBox(height: 24),
                const Divider(),

                Card(
                  child: ExpansionTile(
                    title: const Text(
                      'Eksperimen State Management',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text(
                      'Buka untuk melihat latihan ValueNotifier dan Provider',
                    ),
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: ValueNotifierDemo(),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: ChangeNotifierDemo(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddCoursePage(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Course'),
      ),
    );
  }
}

