import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';

class AcademicResultsScreen extends StatelessWidget {
  const AcademicResultsScreen({super.key});

  final List<Map<String, String>> marks = const [
    {'subject': 'Mathematics', 'marks': '92', 'grade': 'A+'},
    {'subject': 'Physics', 'marks': '88', 'grade': 'A'},
    {'subject': 'Chemistry', 'marks': '85', 'grade': 'A'},
    {'subject': 'English', 'marks': '78', 'grade': 'B+'},
    {'subject': 'Urdu', 'marks': '90', 'grade': 'A+'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Academic Results', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => context.go('/parent-portal'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Subject', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                        Text('Marks', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                        Text('Grade', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                      ],
                    ),
                    const Divider(height: 24),
                    Expanded(
                      child: ListView.separated(
                        itemCount: marks.length,
                        separatorBuilder: (context, index) => const Divider(height: 16),
                        itemBuilder: (context, index) {
                          final item = marks[index];
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(item['subject']!, style: const TextStyle(fontWeight: FontWeight.w500)),
                              Text(item['marks']!),
                              Text(item['grade']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                onPressed: () {},
                child: const Text('Download Report Card', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}