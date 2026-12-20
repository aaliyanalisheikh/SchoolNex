import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_colors.dart';
import 'views/onboarding/splash_screen.dart';
import 'views/onboarding/onboarding_screen.dart';
import 'views/auth/login_screen.dart';
import 'views/auth/role_selection.dart';
import 'views/admin/admin_dashboard.dart';
import 'views/admin/student_management.dart';
import 'views/finance/fee_details.dart';
import 'views/finance/student_ledger.dart';
import 'views/common/notifications_screen.dart';
import 'views/parent/parent_dashboard.dart';
import 'views/parent/attendance_view.dart';
import 'views/parent/academic_results.dart';
import 'views/common/profile_screen.dart';
import 'views/student/student_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }

  runApp(const SchoolNexApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/role-selection', builder: (context, state) => const RoleSelectionScreen()),
    GoRoute(path: '/admin-dashboard', builder: (context, state) => const AdminDashboardScreen()),
    GoRoute(path: '/students', builder: (context, state) => const StudentManagementScreen()),
    GoRoute(path: '/fee-details', builder: (context, state) => const FeeDetailsScreen()),
    GoRoute(path: '/student-ledger', builder: (context, state) => const StudentLedgerScreen()),
    GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/parent-portal', builder: (context, state) => const ParentDashboardScreen()),
    GoRoute(path: '/attendance', builder: (context, state) => const AttendanceViewScreen()),
    GoRoute(path: '/results', builder: (context, state) => const AcademicResultsScreen()),
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
    GoRoute(path: '/student-dashboard', builder: (context, state) => const StudentDashboardScreen(),
    ),
  ],
);

class SchoolNexApp extends StatelessWidget {
  const SchoolNexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SchoolNex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}