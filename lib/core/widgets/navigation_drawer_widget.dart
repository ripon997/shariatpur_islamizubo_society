import 'package:flutter/material.dart';

import '../../app/router/app_routes.dart';

class NavigationDrawerWidget extends StatelessWidget {
  final void Function(String path) onNavigate;
  const NavigationDrawerWidget({super.key, required this.onNavigate});

  final Color primaryGreen = const Color(0xFF009051);
  final Color darkText = const Color(0xFF1A1A1A);

  List<Map<String, dynamic>> get menuItems => const [
    {'title': 'আমাদের সম্পর্কে', 'icon': Icons.info_outline, 'path': AppPaths.about},
    {'title': 'আমাদের কার্যক্রম', 'icon': Icons.local_activity_outlined, 'path': AppPaths.activities},
    {'title': 'আজীবন ও দাতা সদস্য', 'icon': Icons.card_membership, 'path': AppPaths.lifetimeMembers},
    {'title': 'গ্যালারী', 'icon': Icons.photo_library_outlined, 'path': AppPaths.gallery},
    {'title': 'সদস্য নিবন্ধন', 'icon': Icons.app_registration, 'path': AppPaths.memberRegistration},
    {'title': 'সংবাদ', 'icon': Icons.newspaper, 'path': AppPaths.news},
    {'title': 'আমাদের টিম', 'icon': Icons.groups_outlined, 'path': AppPaths.team},
    {'title': 'অনুদান প্রকল্প', 'icon': Icons.volunteer_activism_outlined, 'path': AppPaths.donationProjects},
    {'title': 'যোগাযোগ', 'icon': Icons.contact_phone_outlined, 'path': AppPaths.contact},
    {'title': 'বিস্তারিত জানতে', 'icon': Icons.read_more, 'path': AppPaths.details},
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Image.asset(
              'assets/images/logo.jpg',
              height: 100,
              width: 100,
              fit: BoxFit.contain,
              errorBuilder: (c, e, s) =>
                  Icon(Icons.shield, size: 70, color: primaryGreen),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryGreen),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      'একাউন্ট',
                      style: TextStyle(
                          color: primaryGreen, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onNavigate(AppPaths.donate),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('দান করুন',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 0),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                return ListTile(
                  onTap: () => onNavigate(item['path'] as String),
                  dense: true,
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
                  leading: Icon(
                    item['icon'] as IconData,
                    color: Colors.grey.shade700,
                    size: 24,
                  ),
                  horizontalTitleGap: 12,
                  title: Text(
                    item['title'] as String,
                    style: TextStyle(
                      color: darkText,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                  splashColor: primaryGreen.withOpacity(0.1),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}