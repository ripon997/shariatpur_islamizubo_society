import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/custom_header.dart';
import '../../core/widgets/navigation_drawer_widget.dart';
import '../router/app_routes.dart';

class AppShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const AppShell({super.key, required this.navigationShell});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final Color primaryGreen = const Color(0xFF009051);

  void _go(String path) {
    // close drawer if open
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
    context.go(path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      endDrawer: NavigationDrawerWidget(onNavigate: _go),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'হোম',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library_outlined),
            activeIcon: Icon(Icons.photo_library),
            label: 'গ্যালারী',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.volunteer_activism_outlined),
            activeIcon: Icon(Icons.volunteer_activism),
            label: 'দান করুন',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'প্রোফাইল',
          ),
        ],
        currentIndex: widget.navigationShell.currentIndex,
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          widget.navigationShell.goBranch(
            index,
            initialLocation: index == widget.navigationShell.currentIndex,
          );
        },
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                CustomHeader(
                  scaffoldKey: _scaffoldKey,
                  onNavigate: _go,
                ),
                Expanded(child: widget.navigationShell),
              ],
            ),

            // Right-middle small "দান করুন" button (slightly below center)
            Align(
              alignment: const Alignment(1.0, 0.6), // 👈 vertical slightly down
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _SideDonateButton(
                  color: primaryGreen,
                  onTap: () => _go(AppPaths.donate),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideDonateButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color color;

  const _SideDonateButton({
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(22),
      color: color,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Padding(
                padding: EdgeInsets.only(top: 2), // icon slightly lower
                child: Icon(
                  Icons.volunteer_activism,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              SizedBox(width: 8),
              // Text(
              //   'দান করুন',
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontWeight: FontWeight.w700,
              //     fontSize: 13,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
