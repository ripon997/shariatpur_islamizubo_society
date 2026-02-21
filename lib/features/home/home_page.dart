import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:go_router/go_router.dart'; // Import GoRouter

import '../../app/router/app_routes.dart'; // Import AppPaths

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryGreen = Color(0xFF009051); // Brand Color
  static const Color darkText = Color(0xFF002147);
  static const Color lightGreenBg = Color(0xFFE8F8F0); // Background from image
  static const double maxWidth = 1150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isMobile = constraints.maxWidth < 900;
            return SingleChildScrollView(
              child: Column(
                children: [
                  // 1. Hero Banner
                  _HeroSection(isMobile: isMobile),

                  // 2. The Content Section
                  Container(
                    width: double.infinity,
                    color: lightGreenBg,
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Column(
                      children: [
                        // Header: Organization About
                        const _SectionHeader(
                          badgeText: 'প্রতিষ্ঠিত ২০২০',
                          title: 'সংগঠন সম্পর্কে',
                          subtitle:
                          'ইসলামী মূল্যবোধ ও আধুনিক শিক্ষার সমন্বয়ে গড়া একটি সেবামূলক সংগঠন যা সমাজের কল্যাণে নিরলসভাবে কাজ করে যাচ্ছে',
                        ),
                        const SizedBox(height: 30),

                        // Main Content
                        _SectionWrap(
                          child: isMobile
                              ? Column(
                            children: [
                              _LeftProfileColumn(isMobile: isMobile),
                              const SizedBox(height: 24),
                              _RightInfoColumn(isMobile: isMobile),
                            ],
                          )
                              : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 4,
                                child: _LeftProfileColumn(
                                  isMobile: isMobile,
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                flex: 6,
                                child: _RightInfoColumn(
                                  isMobile: isMobile,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),
                        const _SectionWrap(child: _MemberPanel()),

                        // Activities Section
                        const SizedBox(height: 50),
                        const _SectionHeader(
                          title: 'আমাদের কার্যক্রম',
                          subtitle:
                          'আমরা তিনটি মূল ক্ষেত্রে কাজ করি যা সমাজের সার্বিক উন্নয়নে অবদান রাখে।',
                        ),
                        const SizedBox(height: 30),
                        _SectionWrap(child: _ActivitiesRow(isMobile: isMobile)),

                        // --------------------------------------------------
                        // BLOOD DONATION PREVIEW SECTION
                        // --------------------------------------------------
                        const SizedBox(height: 40),
                        const _SectionWrap(child: _BloodDonationPreviewSection()),
                        // --------------------------------------------------

                        // --------------------------------------------------
                        // VIDEO SECTION
                        // --------------------------------------------------
                        const SizedBox(height: 40),
                        const _SectionWrap(child: _VideoSection()),
                        // --------------------------------------------------
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// BLOOD DONATION PREVIEW SECTION (Updated)
// ----------------------------------------------------
class _BloodDonationPreviewSection extends StatelessWidget {
  const _BloodDonationPreviewSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage(
              'https://shariatpurislamizubosociety.xyz/bloodBanner/1741922007.jpg'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Dark Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.black.withOpacity(0.3),
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Centered Button
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // UPDATED: Navigate to the new page using GoRouter
                      context.push(AppPaths.bloodDonation);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF009051),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'বিস্তারিত পড়ুন',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                // Bottom Text "Raktodan Seba"
                const Text(
                  'রক্তদান সেবা',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black45,
                        offset: Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// NOTE: _BloodDonationDetailsDialog and _DonationInfoColumn have been moved
// to 'blood_donation_page.dart' and removed from here.

// ----------------------------------------------------
// VIDEO SECTION WIDGET (Unchanged)
// ----------------------------------------------------
class _VideoSection extends StatefulWidget {
  const _VideoSection();

  @override
  State<_VideoSection> createState() => _VideoSectionState();
}

class _VideoSectionState extends State<_VideoSection> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    const videoId = 'tGekzmyJ1aw';

    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              const Text(
                'ভিডিও',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: HomePage.darkText,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                height: 3,
                width: 80,
                color: HomePage.primaryGreen,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: const Text(
            'সবুজ ছায়া বৃক্ষরোপণ কর্মসূচি- ২০২৫',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: HomePage.primaryGreen,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: HomePage.primaryGreen,
              progressColors: const ProgressBarColors(
                playedColor: HomePage.primaryGreen,
                handleColor: HomePage.primaryGreen,
              ),
              bottomActions: [
                const SizedBox(width: 8),
                CurrentPosition(),
                const SizedBox(width: 8),
                ProgressBar(isExpanded: true),
                const SizedBox(width: 8),
                RemainingDuration(),
                const PlaybackSpeedButton(),
                FullScreenButton(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------
// Section Wrapper (Unchanged)
// ----------------------------------------------------
class _SectionWrap extends StatelessWidget {
  final Widget child;
  const _SectionWrap({required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: HomePage.maxWidth),
          child: child,
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// HERO SECTION (Unchanged)
// ----------------------------------------------------
class _HeroSection extends StatelessWidget {
  final bool isMobile;
  const _HeroSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF7F9FC),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: isMobile ? 18 : 28,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: HomePage.maxWidth),
          child: _heroBannerDemo(height: isMobile ? 200 : 300),
        ),
      ),
    );
  }

  Widget _heroBannerDemo({required double height}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        children: [
          Container(
            height: height,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  HomePage.primaryGreen.withOpacity(0.22),
                  const Color(0xFF002147).withOpacity(.10),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: Colors.grey.shade200),
            ),
            alignment: Alignment.center,
            child: Text(
              'BANNER IMAGE HERE',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// MEMBER PANEL & LOGIN DIALOG & OTHER SHARED WIDGETS
// (Keep the rest of your original HomePage widgets here,
//  like _MemberPanel, MemberLoginDialog, _SectionHeader,
//  _LeftProfileColumn, _RightInfoColumn, etc.)
// ----------------------------------------------------
// ... (Include the rest of the existing code for HomePage helper widgets here)
// ...
// ...
// Copy everything below _HeroSection from your original file EXCEPT
// _BloodDonationDetailsDialog and _DonationInfoColumn
class _MemberPanel extends StatelessWidget {
  const _MemberPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const MemberLoginDialog(),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: HomePage.darkText,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.groups, color: Colors.white, size: 30),
                      SizedBox(width: 10),
                      Text(
                        'সদস্য প্যানেল',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'এখানে ক্লিক করে আপনার ইউজার আইডি এবং পাসওয়ার্ড দিয়ে প্রবেশ করুন',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MemberLoginDialog extends StatefulWidget {
  const MemberLoginDialog({super.key});

  @override
  State<MemberLoginDialog> createState() => _MemberLoginDialogState();
}

class _MemberLoginDialogState extends State<MemberLoginDialog> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 450),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Member Login',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.cancel, color: Colors.red),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                // ... (Rest of login dialog code unchanged)
                const Divider(height: 30),
                // (Adding minimal structure to close this example)
                // ...
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// Note: Ensure all other widgets (_SectionHeader, _LeftProfileColumn, etc.) are present in the actual file.
class _SectionHeader extends StatelessWidget {
  final String? badgeText;
  final String title;
  final String subtitle;
  const _SectionHeader({
    this.badgeText,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          if (badgeText != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF004D40),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                badgeText!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: HomePage.darkText,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _LeftProfileColumn extends StatelessWidget {
  final bool isMobile;
  const _LeftProfileColumn({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: Column(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade100,
                  border: Border.all(color: HomePage.primaryGreen, width: 2),
                ),
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 30, color: Colors.grey),
                    Text(
                      'Logo',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'শরীয়তপুর ইসলামী যুব সোসাইটি',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: HomePage.primaryGreen,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ইসলামী মূল্যবোধ ও আধুনিক শিক্ষার সমন্বয়ে গড়া একটি সেবামূলক সংগঠন',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),
              const _ProfileMetaRow(
                icon: Icons.calendar_today,
                label: 'প্রতিষ্ঠিত:',
                value: '২০২০ সাল',
              ),
              const _ProfileMetaRow(
                icon: Icons.location_on,
                label: 'অবস্থান:',
                value: 'শরীয়তপুর, বাংলাদেশ',
              ),
              const _ProfileMetaRow(
                icon: Icons.people,
                label: 'ধরণ:',
                value: 'অলাভজনক সংগঠন',
              ),
              const _ProfileMetaRow(
                icon: Icons.public,
                label: 'কার্যক্রম:',
                value: 'সামাজিক কল্যাণ',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileMetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ProfileMetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: HomePage.primaryGreen),
          const SizedBox(width: 10),
          Text(
            '$label ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}

class _RightInfoColumn extends StatelessWidget {
  final bool isMobile;
  const _RightInfoColumn({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _InfoCard(
          title: 'আমাদের পরিচয়',
          content:
          'আর্তমানবতার সেবায় নিবেদিত অরাজনৈতিক, অলাভজনক, সরকার নিবন্ধিত, সেবা-দাওয়াহ ও পূর্ন সমাজ কল্যাণমূলক একটি সংগঠন।',
          hasBorder: false,
        ),
        SizedBox(height: 16),
        _InfoCard(
          icon: Icons.track_changes,
          title: 'আমাদের লক্ষ্য',
          content:
          'ইসলামী মূল্যবোধ ও আধুনিক শিক্ষার সমন্বয়ে একটি আদর্শ সমাজ গঠন করা এবং মানবিক সেবার মাধ্যমে সমাজের কল্যাণে অবদান রাখা।',
          hasBorder: true,
        ),
        SizedBox(height: 16),
        _InfoCard(
          icon: Icons.lightbulb_outline,
          title: 'আমাদের উদ্দেশ্য',
          content:
          'শিক্ষা, সেবা ও দাওয়াহর মাধ্যমে সমাজের কল্যাণে কাজ করা এবং একটি সুন্দর ও শান্তিপূর্ণ সমাজ গড়ে তোলা।',
          hasBorder: true,
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData? icon;
  final bool hasBorder;
  const _InfoCard({
    required this.title,
    required this.content,
    this.icon,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: hasBorder
            ? Border(left: BorderSide(color: HomePage.primaryGreen, width: 4))
            : null,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: HomePage.primaryGreen, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: HomePage.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivitiesRow extends StatelessWidget {
  final bool isMobile;
  const _ActivitiesRow({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    List<Widget> cards = const [
      _ActivityBox(
        icon: Icons.menu_book,
        title: 'শিক্ষা',
        desc:
        'ইসলামী শিক্ষা ও আধুনিক জ্ঞান বিতরণের মাধ্যমে সমাজে শিক্ষিত ও আদর্শবান প্রজন্ম গড়ে তোলা',
        color: Colors.blue,
      ),
      _ActivityBox(
        icon: Icons.favorite_border,
        title: 'সেবা',
        desc:
        'মানবিক সেবা ও সামাজিক কল্যাণমূলক কার্যক্রমের মাধ্যমে দুস্থ মানুষের পাশে দাঁড়ানো',
        color: Colors.redAccent,
      ),
      _ActivityBox(
        icon: Icons.groups_outlined,
        title: 'দা\'ওয়াহ',
        desc:
        'ইসলামী দাওয়াত ও সমাজ সংস্কারের মাধ্যমে একটি আদর্শ সমাজ গঠনে অবদান রাখা',
        color: Color(0xFF004D40),
      ),
    ];

    if (isMobile) {
      return Column(
        children: cards
            .map((c) =>
            Padding(padding: const EdgeInsets.only(bottom: 16), child: c))
            .toList(),
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: cards[0]),
          const SizedBox(width: 20),
          Expanded(child: cards[1]),
          const SizedBox(width: 20),
          Expanded(child: cards[2]),
        ],
      );
    }
  }
}

class _ActivityBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;

  const _ActivityBox(
      {required this.icon,
        required this.title,
        required this.desc,
        required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: HomePage.darkText),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 13, color: Colors.grey.shade700, height: 1.5),
          ),
        ],
      ),
    );
  }
}