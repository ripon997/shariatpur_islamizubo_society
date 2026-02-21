import 'package:flutter/material.dart';

import '../../app/router/app_routes.dart';

class CustomHeader extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final void Function(String path) onNavigate;

  const CustomHeader({
    super.key,
    required this.scaffoldKey,
    required this.onNavigate,
  });

  final Color primaryGreen = const Color(0xFF009051);
  final Color darkText = const Color(0xFF002147);

  List<_NavItem> get navItems => const [
    _NavItem('হোম', AppPaths.home),
    _NavItem('আমাদের সম্পর্কে', AppPaths.about),
    _NavItem('আমাদের কার্যক্রম', AppPaths.activities),
    _NavItem('আজীবন ও দাতা সদস্য', AppPaths.lifetimeMembers),
    _NavItem('গ্যালারী', AppPaths.gallery),
    _NavItem('সদস্য নিবন্ধন', AppPaths.memberRegistration),
    _NavItem('সংবাদ', AppPaths.news),
    _NavItem('আমাদের টিম', AppPaths.team),
    _NavItem('অনুদান প্রকল্প', AppPaths.donationProjects),
    _NavItem('যোগাযোগ', AppPaths.contact),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 950;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/logo.jpg',
                    height: 60,
                    width: 60,
                    errorBuilder: (c, e, s) =>
                        Icon(Icons.shield, size: 50, color: primaryGreen),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'SHARIATPUR',
                          style: TextStyle(
                            color: primaryGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          'ISLAMI ZUBO SOCIETY',
                          style: TextStyle(
                            color: darkText,
                            fontWeight: FontWeight.w800,
                            fontSize: isMobile ? 16 : 20,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (!isMobile) ...[
                    _outlineButton('আমার একাউন্ট', onPressed: () {}),
                    const SizedBox(width: 10),
                    _fillButton('দান করুন',
                        onPressed: () => onNavigate(AppPaths.donate)),
                  ] else ...[
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(50),
                        onTap: () => scaffoldKey.currentState?.openEndDrawer(),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(Icons.menu_rounded,
                              color: primaryGreen, size: 32),
                        ),
                      ),
                    ),
                  ]
                ],
              ),
            ),
            if (!isMobile)
              Container(
                width: double.infinity,
                color: primaryGreen,
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Wrap(
                  spacing: 25,
                  runSpacing: 10,
                  children: navItems
                      .map(
                        (item) => InkWell(
                      onTap: () => onNavigate(item.path),
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )
                      .toList(),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _outlineButton(String text, {required VoidCallback onPressed}) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryGreen,
        side: BorderSide(color: primaryGreen, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _fillButton(String text, {required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

class _NavItem {
  final String title;
  final String path;
  const _NavItem(this.title, this.path);
}