import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/search/search_screen.dart';
import '../features/chat/chat_screen.dart';
import '../features/story/story_screen.dart';
import '../features/reels/reels_screen.dart';
import '../features/notification/notification_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/admin/admin_screen.dart';
final appRouterProvider = Provider<GoRouter>((ref) => GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
  GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
  GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
  GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
  GoRoute(path: '/chat', builder: (_, __) => const ChatScreen()),
  GoRoute(path: '/stories', builder: (_, __) => const StoryScreen()),
  GoRoute(path: '/reels', builder: (_, __) => const ReelsScreen()),
  GoRoute(path: '/notifications', builder: (_, __) => const NotificationScreen()),
  GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  GoRoute(path: '/admin', builder: (_, __) => const AdminScreen()),
]));
