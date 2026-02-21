import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Import your pages
import '../../features/donation/donate_page.dart';
import '../../features/gallery/gallery_page.dart';
import '../../features/home/home_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/simple_page.dart';
import '../shell/app_shell.dart';
// Import the new page
import '../../features/blood_donation/blood_donation.dart';

class AppPaths {
  static const String home = '/';
  static const String gallery = '/gallery';
  static const String donate = '/donate';
  static const String profile = '/profile';

  // New Path for Blood Donation
  static const String bloodDonation = '/blood-donation';

  // Drawer/Header pages
  static const String about = '/about';
  static const String activities = '/activities';
  static const String lifetimeMembers = '/lifetime-members';
  static const String memberRegistration = '/member-registration';
  static const String news = '/news';
  static const String team = '/team';
  static const String donationProjects = '/donation-projects';
  static const String contact = '/contact';
  static const String details = '/details';
}

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppPaths.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.home,
                pageBuilder: (context, state) =>
                const NoTransitionPage(child: HomePage()),
                routes: [
                  // New Route for Blood Donation Page
                  GoRoute(
                    path: 'blood-donation', // Note: no leading slash here
                    builder: (context, state) => const BloodDonationPage(),
                  ),

                  // Other sub-routes
                  GoRoute(
                    path: 'about',
                    builder: (context, state) =>
                    const SimplePage(title: 'আমাদের সম্পর্কে'),
                  ),
                  GoRoute(
                    path: 'activities',
                    builder: (context, state) =>
                    const SimplePage(title: 'আমাদের কার্যক্রম'),
                  ),
                  GoRoute(
                    path: 'lifetime-members',
                    builder: (context, state) =>
                    const SimplePage(title: 'আজীবন ও দাতা সদস্য'),
                  ),
                  GoRoute(
                    path: 'member-registration',
                    builder: (context, state) =>
                    const SimplePage(title: 'সদস্য নিবন্ধন'),
                  ),
                  GoRoute(
                    path: 'news',
                    builder: (context, state) =>
                    const SimplePage(title: 'সংবাদ'),
                  ),
                  GoRoute(
                    path: 'team',
                    builder: (context, state) =>
                    const SimplePage(title: 'আমাদের টিম'),
                  ),
                  GoRoute(
                    path: 'donation-projects',
                    builder: (context, state) =>
                    const SimplePage(title: 'অনুদান প্রকল্প'),
                  ),
                  GoRoute(
                    path: 'contact',
                    builder: (context, state) =>
                    const SimplePage(title: 'যোগাযোগ'),
                  ),
                  GoRoute(
                    path: 'details',
                    builder: (context, state) =>
                    const SimplePage(title: 'বিস্তারিত জানতে'),
                  ),
                ],
              ),
            ],
          ),

          // Branch 1: Gallery
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.gallery,
                pageBuilder: (context, state) =>
                const NoTransitionPage(child: GalleryPage()),
              ),
            ],
          ),

          // Branch 2: Donate
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.donate,
                pageBuilder: (context, state) =>
                const NoTransitionPage(child: DonatePage()),
              ),
            ],
          ),

          // Branch 3: Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.profile,
                pageBuilder: (context, state) =>
                const NoTransitionPage(child: ProfilePage()),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}