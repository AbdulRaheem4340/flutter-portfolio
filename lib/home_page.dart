import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_portfolio/launcher_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();
  final _sections = <String, GlobalKey>{
    'About': GlobalKey(),
    'Skills': GlobalKey(),
    'Experience': GlobalKey(),
    'Projects': GlobalKey(),
    'Education': GlobalKey(),
    'Contact': GlobalKey(),
  };
  bool _darkMode = true;

  Color get _background => _darkMode ? const Color(0xFF0B1020) : const Color(0xFFF7F8FC);
  Color get _surface => _darkMode ? const Color(0xFF121A2B) : Colors.white;
  Color get _surfaceAlt => _darkMode ? const Color(0xFF182338) : const Color(0xFFEEF2FA);
  Color get _text => _darkMode ? const Color(0xFFF2F5FC) : const Color(0xFF172033);
  Color get _muted => _darkMode ? const Color(0xFFA5B0C4) : const Color(0xFF647087);
  Color get _accent => const Color(0xFF6C8CFF);
  Color get _border => _darkMode ? const Color(0xFF26334A) : const Color(0xFFE1E6F0);

  final _projects = const [
    _Project('AI Interview Coach', 'Practice interviews with an AI-powered coach. The app supports voice-based interaction and structured feedback.', ['Flutter', 'Riverpod', 'Gemini', 'Hive'], 'assets/project2.jpeg', 'https://github.com/AbdulRaheem4340/AI-Interview-Coach'),
    _Project('AI Finance Coach', 'A personal finance experience for tracking expenses, managing budgets and exploring AI-assisted financial guidance.', ['Flutter', 'Riverpod', 'Hive', 'OpenRouter'], 'assets/project4.png', 'https://github.com/AbdulRaheem4340/finance-coach-flutter'),
    _Project('OneThing', 'A focus application built around individual sessions and shared focus rooms, with a custom interface and real-time synchronization.', ['Flutter', 'GetX', 'Firebase', 'CustomPainter'], 'assets/project3.jpeg', 'https://github.com/AbdulRaheem4340/OneThing'),
    _Project('Hostel Finder', 'A hostel discovery platform connecting students with hostel listings and owners through map-based browsing.', ['Flutter', 'GetX', 'Firebase', 'OpenStreetMap'], 'assets/project1.jpeg', 'https://github.com/AbdulRaheem4340/hoster-finder'),
    _Project('Quiz Master', 'A quiz application with user authentication, quiz categories and leaderboard functionality.', ['Flutter', 'GetX', 'Firebase Auth', 'Firestore'], 'assets/project5.png', 'https://github.com/AbdulRaheem4340/quiz-master'),
    _Project('Chat App', 'A messaging interface integrated with an AI tool API to deliver conversational responses.', ['Flutter', 'Dart', 'AI API'], 'assets/project6.jpeg', 'https://github.com/AbdulRaheem4340/chat_app'),
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _goTo(String section) {
    final context = _sections[section]?.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 650), curve: Curves.easeInOutCubic);
    }
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760;
    return Scaffold(
      backgroundColor: _background,
      body: SelectionArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: _background.withValues(alpha: 0.96),
              toolbarHeight: 76,
              titleSpacing: 24,
              title: GestureDetector(
                onTap: () => _scrollController.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.easeOut),
                child: RichText(text: TextSpan(style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _text, letterSpacing: -0.6), children: [const TextSpan(text: 'Abdul Raheem'), TextSpan(text: '.', style: TextStyle(color: _accent))])),
              ),
              actions: [
                if (!compact)
                  ..._sections.keys.map((name) => TextButton(onPressed: () => _goTo(name), child: Text(name, style: TextStyle(color: _muted, fontWeight: FontWeight.w600)))),
                IconButton(
                  tooltip: _darkMode ? 'Switch to light theme' : 'Switch to dark theme',
                  onPressed: () => setState(() => _darkMode = !_darkMode),
                  icon: Icon(_darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined, color: _text),
                ),
                const SizedBox(width: 16),
              ],
              bottom: PreferredSize(preferredSize: Size.fromHeight(1), child: Container(height: 1, color: _border)),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  _hero(compact),
                  _section('About', _about()),
                  _section('Skills', _skills()),
                  _section('Experience', _experience()),
                  _section('Projects', _projectGrid(compact)),
                  _section('Education', _education()),
                  _section('Contact', _contact()),
                  _footer(),
                ],
              ),
            ),
          ],
        ),
      ),
      drawer: compact ? Drawer(backgroundColor: _surface, child: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        Text('Explore', style: TextStyle(color: _text, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ..._sections.keys.map((name) => ListTile(title: Text(name, style: TextStyle(color: _text)), onTap: () { Navigator.pop(context); _goTo(name); })),
      ]))) : null,
    );
  }

  Widget _hero(bool compact) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(compact ? 24 : 40, compact ? 76 : 112, compact ? 24 : 40, compact ? 84 : 120),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [_background, _surfaceAlt.withValues(alpha: 0.8), _background]),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8), decoration: BoxDecoration(color: _accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(30), border: Border.all(color: _accent.withValues(alpha: 0.28))), child: Text('FLUTTER DEVELOPER  •  PAKISTAN', style: TextStyle(color: _accent, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.1))),
            const SizedBox(height: 28),
            Text('Building useful\ndigital experiences.', style: TextStyle(color: _text, fontSize: compact ? 44 : 72, height: 1.04, fontWeight: FontWeight.w800, letterSpacing: compact ? -2 : -3.5)),
            const SizedBox(height: 24),
            ConstrainedBox(constraints: const BoxConstraints(maxWidth: 680), child: Text('I’m Abdul Raheem, a Flutter Developer focused on building responsive mobile and web applications with thoughtful UI, reliable data integration and practical functionality.', style: TextStyle(color: _muted, fontSize: compact ? 16 : 19, height: 1.75))),
            const SizedBox(height: 34),
            Wrap(spacing: 14, runSpacing: 12, children: [
              FilledButton.icon(onPressed: () => _goTo('Projects'), icon: const Icon(Icons.arrow_outward, size: 18), label: const Text('Explore my work'), style: FilledButton.styleFrom(backgroundColor: _accent, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
              OutlinedButton.icon(onPressed: () => _goTo('Contact'), icon: const Icon(Icons.mail_outline, size: 18), label: const Text('Get in touch'), style: OutlinedButton.styleFrom(foregroundColor: _text, side: BorderSide(color: _border), padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
            ]),
            const SizedBox(height: 48),
            Wrap(spacing: 28, runSpacing: 14, children: const [
              _HeroMetric(value: 'Flutter', label: 'Primary framework'),
              _HeroMetric(value: 'Firebase', label: 'Backend integration'),
              _HeroMetric(value: 'GetX + Riverpod', label: 'State management'),
            ]),
          ]).animate().fadeIn(duration: 650.ms).slideY(begin: 0.04, end: 0),
        ),
      ),
    );
  }

  Widget _section(String name, Widget child) {
    return Container(
      key: _sections[name],
      width: double.infinity,
      color: name == 'Skills' || name == 'Projects' ? _surfaceAlt.withValues(alpha: _darkMode ? 0.48 : 0.7) : _background,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 76),
      child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1120), child: child)),
    );
  }

  Widget _sectionHeading(String eyebrow, String title, String description) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(eyebrow.toUpperCase(), style: TextStyle(color: _accent, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
      const SizedBox(height: 12),
      Text(title, style: TextStyle(color: _text, fontSize: 34, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
      const SizedBox(height: 12),
      ConstrainedBox(constraints: const BoxConstraints(maxWidth: 700), child: Text(description, style: TextStyle(color: _muted, fontSize: 16, height: 1.7))),
    ]);
  }

  Widget _about() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _sectionHeading('A little about me', 'Focused on building, learning and improving.', 'I enjoy turning ideas into working applications and paying attention to the details that make products easier to use.'),
    const SizedBox(height: 28),
    Container(padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: _surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: _border)), child: Text('I’m a Data Science student and Flutter Developer. My work includes building application interfaces, connecting data-driven features and integrating services with Flutter and Firebase. Through personal projects and team-based internship work, I have gained experience with different application flows, state-management approaches and responsive layouts. I value clear code, consistent UI and solving real user problems.', style: TextStyle(color: _muted, fontSize: 16, height: 1.85))),
  ]);

  Widget _skills() {
    final groups = <String, List<String>>{
      'Development': ['Flutter', 'Dart', 'Responsive UI', 'Custom Widgets'],
      'State management': ['GetX', 'Riverpod', 'Provider', 'BLoC'],
      'Backend & integration': ['Firebase', 'Cloud Firestore', 'REST APIs', 'Dio'],
      'Tools & storage': ['Git', 'GitHub', 'Hive', 'SharedPreferences'],
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionHeading('Technical toolkit', 'Tools I work with.', 'A practical toolkit for developing and integrating Flutter applications.'),
      const SizedBox(height: 30),
      LayoutBuilder(builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760 ? 2 : 1;
        final cardWidth = columns == 2
            ? (constraints.maxWidth - 16) / 2
            : constraints.maxWidth;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: groups.entries.toList().asMap().entries.map((item) {
            final index = item.key;
            final entry = item.value;
            return SizedBox(
              width: cardWidth,
              child: _HoverLift(
                radius: 18,
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: _surface,
                    border: Border.all(color: _border),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(entry.key, style: TextStyle(
                        color: _text,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      )),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: entry.value.map(_chip).toList(),
                      ),
                    ],
                  ),
                ),
              ).animate()
                .fadeIn(duration: 450.ms, delay: (index * 90).ms)
                .slideY(begin: 0.035, end: 0, curve: Curves.easeOutCubic),
            );
          }).toList(),
        );
      }),
    ]);
  }

  Widget _chip(String label) => _HoverChip(
    label: label,
    background: _accent.withValues(alpha: 0.10),
    foreground: _darkMode
        ? const Color(0xFFC5D1FF)
        : const Color(0xFF3855B5),
    borderColor: _accent.withValues(alpha: 0.10),
  );

  Widget _experience() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _sectionHeading('Professional experience', 'Learning through real product work.', 'Contributing to Flutter applications as part of a collaborative development team.'),
    const SizedBox(height: 30),
    _experienceCard('Flutter Developer Intern', 'October 2026 — January 2027', 'Four-member development team', [
      'Developing Flutter applications from the ground up as part of a team.',
      'Working across UI development and backend/data integration using Flutter and Firebase.',
      'Contributing to three application projects: DevNix Attendance App, Tailor App and DevNix Gym.',
    ], 'Internship'),
    const SizedBox(height: 18),
    _experienceCard('DevNix Gym — Assigned modules', 'Project contribution', 'Members, Check-in & Gym Setup', [
      'Owner app: gym profile and setup, branches, member management, membership plans, renewals, attendance and QR check-in, lockers and documents.',
      'Member app: membership details, check-in QR and history, locker, documents, profile and activity-related screens.',
      'Super admin: gym onboarding, platform users, roles and permissions, features, security and audit-related modules.',
    ], 'Project detail'),
    const SizedBox(height: 18),
    _experienceCard('Other internship projects', 'October 2026 — January 2027', 'Application development', [
      'DevNix Attendance App — contributed to the first application project.',
      'Tailor App — contributed to the second application project, which has been completed.',
    ], 'Projects'),
  ]);

  Widget _experienceCard(String title, String period, String subtitle, List<String> points, String tag) {
    return Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: _surface, border: Border.all(color: _border), borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(alignment: WrapAlignment.spaceBetween, runSpacing: 10, children: [
        Text(title, style: TextStyle(color: _text, fontSize: 19, fontWeight: FontWeight.w800)),
        Text(tag, style: TextStyle(color: _accent, fontSize: 12, fontWeight: FontWeight.w700)),
      ]),
      const SizedBox(height: 8),
      Text('$subtitle  •  $period', style: TextStyle(color: _muted, fontSize: 13, fontWeight: FontWeight.w600)),
      const SizedBox(height: 16),
      ...points.map((point) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.check_circle_outline, size: 17, color: _accent), const SizedBox(width: 10), Expanded(child: Text(point, style: TextStyle(color: _muted, height: 1.6)))]))),
    ]));
  }

  Widget _projectGrid(bool compact) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _sectionHeading('Selected work', 'Projects built to solve problems.', 'A selection of Flutter applications exploring productivity, AI-assisted workflows, discovery and communication.'),
    const SizedBox(height: 30),
    LayoutBuilder(builder: (context, constraints) {
      final count = constraints.maxWidth > 850 ? 2 : 1;
      return GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: _projects.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: count, crossAxisSpacing: 18, mainAxisSpacing: 18, mainAxisExtent: compact ? 430 : 470), itemBuilder: (context, index) => _projectCard(_projects[index])
        .animate()
        .fadeIn(duration: 500.ms, delay: (index * 80).ms)
        .slideY(begin: 0.035, end: 0, curve: Curves.easeOutCubic));
    }),
  ]);

  Widget _projectCard(_Project project) => _HoverLift(\n    radius: 18,\n    child: Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: _surface, border: Border.all(color: _border), borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 5, child: Container(width: double.infinity, color: _surfaceAlt, child: Image.asset(project.image, fit: BoxFit.cover, alignment: Alignment.topCenter, errorBuilder: (_, __, ___) => Center(child: Icon(Icons.phone_iphone, size: 48, color: _muted))))),
      Expanded(flex: 6, child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(project.title, style: TextStyle(color: _text, fontSize: 19, fontWeight: FontWeight.w800)),
        const SizedBox(height: 9),
        Expanded(child: Text(project.description, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: _muted, height: 1.55, fontSize: 13))),
        const SizedBox(height: 12),
        Wrap(spacing: 6, runSpacing: 6, children: project.stack.map(_chip).toList()),
        const Spacer(),
        TextButton.icon(onPressed: () => _open(project.url), icon: const Icon(Icons.open_in_new, size: 16), label: const Text('View source code'), style: TextButton.styleFrom(foregroundColor: _accent, padding: EdgeInsets.zero)),
      ]))),
    ]),
  ));\n\n  Widget _education() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _sectionHeading('Education', 'Building a strong technical foundation.', 'Academic study alongside practical Flutter development.'),
    const SizedBox(height: 24),
    Container(width: double.infinity, padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: _surface, border: Border.all(color: _border), borderRadius: BorderRadius.circular(18)), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(color: _accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.school_outlined, color: _accent)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Data Science', style: TextStyle(color: _text, fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        Text('Undergraduate student  •  6th semester', style: TextStyle(color: _muted, height: 1.5)),
      ])),
    ])),
  ]);

  Widget _contact() => Container(padding: const EdgeInsets.all(30), decoration: BoxDecoration(color: _surface, border: Border.all(color: _border), borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _sectionHeading('Contact', 'Have a project or opportunity?', 'I’m interested in connecting with teams working on useful Flutter applications.'),
    const SizedBox(height: 26),
    Wrap(spacing: 12, runSpacing: 12, children: [
      _contactButton(Icons.email_outlined, 'Email', () => LaunchHelpers.openEmail()),
      _contactButton(Icons.code, 'GitHub', () => _open(LaunchHelpers.github)),
      _contactButton(Icons.work_outline, 'LinkedIn', () => _open(LaunchHelpers.linkedIn)),
    ]),
    const SizedBox(height: 18),
    Text(LaunchHelpers.email, style: TextStyle(color: _muted, fontSize: 13)),
  ]));

  Widget _contactButton(IconData icon, String label, VoidCallback onTap) => OutlinedButton.icon(onPressed: onTap, icon: Icon(icon, size: 17), label: Text(label), style: OutlinedButton.styleFrom(foregroundColor: _text, side: BorderSide(color: _border), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))));

  Widget _footer() => Container(width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28), decoration: BoxDecoration(border: Border(top: BorderSide(color: _border))), child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1120), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text('© 2026 Abdul Raheem', style: TextStyle(color: _muted, fontSize: 12)),
    Text('Designed & built with Flutter', style: TextStyle(color: _muted, fontSize: 12)),
  ]))));
}

class _HoverLift extends StatefulWidget {
  final Widget child;
  final double radius;

  const _HoverLift({required this.child, this.radius = 16});

  @override
  State<_HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<_HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 190),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ]
              : const [],
        ),
        child: widget.child,
      ),
    );
  }
}

class _HoverChip extends StatefulWidget {
  final String label;
  final Color background;
  final Color foreground;
  final Color borderColor;

  const _HoverChip({
    required this.label,
    required this.background,
    required this.foreground,
    required this.borderColor,
  });

  @override
  State<_HoverChip> createState() => _HoverChipState();
}

class _HoverChipState extends State<_HoverChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: _hovered
              ? widget.background.withValues(alpha: 0.22)
              : widget.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: widget.borderColor),
        ),
        child: Text(
          widget.label,
          softWrap: true,
          style: TextStyle(
            color: widget.foreground,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _Project {
  final String title;
  final String description;
  final List<String> stack;
  final String image;
  final String url;
  const _Project(this.title, this.description, this.stack, this.image, this.url);
}

class _HeroMetric extends StatelessWidget {
  final String value;
  final String label;
  const _HeroMetric({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: const TextStyle(color: Color(0xFFF2F5FC), fontWeight: FontWeight.w800, fontSize: 15)),
    const SizedBox(height: 4),
    Text(label, style: const TextStyle(color: Color(0xFFA5B0C4), fontSize: 12)),
  ]);
}
