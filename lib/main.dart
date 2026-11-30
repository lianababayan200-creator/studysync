import 'package:flutter/material.dart';

void main() => runApp(const StudySyncApp());

const purple = Color(0xFF5548E8);
const ink = Color(0xFF17213A);
const muted = Color(0xFF7C879D);
const pale = Color(0xFFF5F6FC);
const line = Color(0xFFE8EAF2);

class StudySyncApp extends StatefulWidget {
  const StudySyncApp({super.key});
  @override
  State<StudySyncApp> createState() => _StudySyncAppState();
}

class _StudySyncAppState extends State<StudySyncApp> {
  int tab = 0;
  final List<StudyTask> tasks = [
    StudyTask('Homework 1-3', 'Mathematics', 'Sep 20, 2026', true),
    StudyTask('Homework 4-6', 'Mathematics', 'Sep 26, 2026', false),
    StudyTask('Essay', 'English', 'Sep 30, 2026', false),
    StudyTask('Lab report', 'Informatics', 'Oct 5, 2026', false),
  ];
  void addTask(StudyTask task) => setState(() => tasks.add(task));
  void toggleTask(int i, bool value) => setState(() => tasks[i].done = value);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudySync',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pale,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: pale, foregroundColor: ink, elevation: 0,
          centerTitle: false, titleTextStyle: TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w800),
        ),
      ),
      home: Builder(builder: (navContext) => WelcomeScreen(onStart: () => Navigator.push(navContext, MaterialPageRoute(builder: (_) => LoginScreen(onLogin: () {
        Navigator.pushReplacement(navContext, MaterialPageRoute(builder: (_) => MainShell(tasks: tasks, onAdd: addTask, onToggle: toggleTask)));
      }))))),
    );
  }
}

class StudyTask {
  String title, subject, due;
  bool done;
  StudyTask(this.title, this.subject, this.due, this.done);
}

class SubjectData {
  final String name;
  final String count;
  final Color color;
  final IconData icon;
  final int percent;
  const SubjectData(this.name, this.count, this.color, this.icon, this.percent);
}
const subjects = [
  SubjectData('Mathematics', '3 assignments', Color(0xFF6657E9), Icons.functions, 75),
  SubjectData('Informatics', '2 assignments', Color(0xFF19A47B), Icons.code, 60),
  SubjectData('English', '1 assignment', Color(0xFF2785E8), Icons.menu_book, 80),
  SubjectData('Physics', '0 assignments', Color(0xFFFFA12E), Icons.hub, 50),
  SubjectData('Armenian Language', '2 assignments', Color(0xFFD94BA8), Icons.auto_stories, 70),
];

class MainShell extends StatefulWidget {
  final List<StudyTask> tasks;
  final void Function(StudyTask) onAdd;
  final void Function(int, bool) onToggle;
  const MainShell({super.key, required this.tasks, required this.onAdd, required this.onToggle});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int selected = 0;
  void go(int index) => setState(() => selected = index);
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(tasks: widget.tasks, onTab: go),
      SubjectsScreen(tasks: widget.tasks),
      CalendarScreen(),
      ProgressScreen(tasks: widget.tasks),
      ProfileScreen(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: selected, children: pages)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selected,
        onTap: go,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: purple,
        unselectedItemColor: muted,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), activeIcon: Icon(Icons.menu_book), label: 'Subjects'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), activeIcon: Icon(Icons.calendar_month), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.query_stats_outlined), activeIcon: Icon(Icons.query_stats), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), activeIcon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
      floatingActionButton: selected == 1 || selected == 0
          ? FloatingActionButton(backgroundColor: purple, foregroundColor: Colors.white, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NewAssignmentScreen(onSave: (t) { widget.onAdd(t); go(0); }))), child: const Icon(Icons.add))
          : null,
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onStart;
  const WelcomeScreen({super.key, required this.onStart});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(padding: const EdgeInsets.all(26), child: Column(
      children: [
        const Spacer(),
        const Icon(Icons.school_rounded, size: 76, color: purple),
        const SizedBox(height: 12),
        const BrandTitle(),
        const SizedBox(height: 10),
        const Text('Your study journey,\\nall in one place', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 16, height: 1.5)),
        const SizedBox(height: 30),
        Container(height: 180, width: double.infinity, decoration: BoxDecoration(color: const Color(0xFFECEAFF), borderRadius: BorderRadius.circular(28)), child: const Center(child: Icon(Icons.menu_book_rounded, size: 112, color: Color(0xFF7A70E9)))),
        const Spacer(),
        PrimaryButton(label: 'Get Started', onTap: onStart),
        const SizedBox(height: 12),
        OutlinedButton(onPressed: onStart, style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52), side: const BorderSide(color: purple), foregroundColor: purple), child: const Text('Log In')),
      ],
    ))),
  );
}

class BrandTitle extends StatelessWidget {
  const BrandTitle({super.key});
  @override
  Widget build(BuildContext context) => const Text.rich(TextSpan(children: [
    TextSpan(text: 'Study', style: TextStyle(color: ink)),
    TextSpan(text: 'Sync', style: TextStyle(color: purple)),
  ]), style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: -1));
}

class LoginScreen extends StatelessWidget {
  final VoidCallback onLogin;
  const LoginScreen({super.key, required this.onLogin});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(leading: const BackButton()),
    body: SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(26, 10, 26, 24), children: [
      const SizedBox(height: 26), const Center(child: BrandTitle()),
      const SizedBox(height: 8), const Center(child: Text('Log in to continue', style: TextStyle(color: muted))),
      const SizedBox(height: 38), const InputField(label: 'Email address', icon: Icons.mail_outline, hint: 'name@example.com'),
      const SizedBox(height: 14), const InputField(label: 'Password', icon: Icons.lock_outline, hint: 'Enter your password', obscure: true),
      Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () {}, child: const Text('Forgot password?', style: TextStyle(color: purple)))),
      const SizedBox(height: 12), PrimaryButton(label: 'Log In', onTap: onLogin),
      const SizedBox(height: 18), const Center(child: Text('or', style: TextStyle(color: muted))),
      const SizedBox(height: 14), Row(children: [
        Expanded(child: OutlinedButton.icon(onPressed: onLogin, icon: const Icon(Icons.g_mobiledata, size: 25), label: const Text('Google'))),
        const SizedBox(width: 12), Expanded(child: OutlinedButton.icon(onPressed: onLogin, icon: const Icon(Icons.apple), label: const Text('Apple'))),
      ]),
      const SizedBox(height: 28), Center(child: TextButton(onPressed: onLogin, child: const Text("Don't have an account?  Sign Up"))),
    ])),
  );
}

class HomeScreen extends StatelessWidget {
  final List<StudyTask> tasks;
  final ValueChanged<int> onTab;
  const HomeScreen({super.key, required this.tasks, required this.onTab});
  @override
  Widget build(BuildContext context) {
    final upcoming = tasks.where((t) => !t.done).take(3).toList();
    return ListView(padding: const EdgeInsets.all(20), children: [
      Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Hello, Liana 👋', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink)),
        SizedBox(height: 4), Text("Keep going, you're doing great!", style: TextStyle(color: muted)),
      ])), CircleAvatar(backgroundColor: const Color(0xFFECEAFF), child: const Icon(Icons.person, color: purple))]),
      const SizedBox(height: 22),
      Row(children: [
        QuickTile(icon: Icons.menu_book, label: 'Subjects', color: const Color(0xFF3D8CEB), onTap: () => onTab(1)),
        QuickTile(icon: Icons.assignment_outlined, label: 'Assignments', color: purple, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssignmentsScreen(tasks: tasks)))),
        QuickTile(icon: Icons.calendar_month, label: 'Calendar', color: const Color(0xFF3988E8), onTap: () => onTab(2)),
        QuickTile(icon: Icons.query_stats, label: 'Progress', color: const Color(0xFF20A67D), onTap: () => onTab(3)),
      ]),
      const SizedBox(height: 28),
      SectionHeading(title: 'Upcoming assignments', action: 'View all', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssignmentsScreen(tasks: tasks)))),
      const SizedBox(height: 12),
      if (upcoming.isEmpty) const EmptyState(text: 'You are all caught up!'),
      ...upcoming.map((t) => TaskCard(task: t, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssignmentsScreen(tasks: tasks))))),
      const SizedBox(height: 20),
      SectionHeading(title: 'Your study overview', action: 'Details', onTap: () => onTab(3)),
      const SizedBox(height: 12),
      const OverviewCard(),
    ]);
  }
}

class QuickTile extends StatelessWidget {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const QuickTile({super.key, required this.icon, required this.label, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Expanded(child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Column(children: [
    Container(height: 54, width: 54, decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: color, size: 27)),
    const SizedBox(height: 7), Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: ink)),
  ])));
}

class SubjectsScreen extends StatelessWidget {
  final List<StudyTask> tasks;
  const SubjectsScreen({super.key, required this.tasks});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeading('Subjects'),
    const SizedBox(height: 18),
    ...subjects.map((s) => SubjectCard(subject: s, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectDetailScreen(subject: s, tasks: tasks))))),
  ]);
}

class SubjectCard extends StatelessWidget {
  final SubjectData subject; final VoidCallback onTap;
  const SubjectCard({super.key, required this.subject, required this.onTap});
  @override
  Widget build(BuildContext context) => CardSurface(child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    leading: IconBadge(icon: subject.icon, color: subject.color, size: 48),
    title: Text(subject.name, style: const TextStyle(fontWeight: FontWeight.w800, color: ink)),
    subtitle: Text(subject.count, style: const TextStyle(color: muted, fontSize: 12)),
    trailing: const Icon(Icons.chevron_right, color: muted), onTap: onTap,
  ));
}

class AssignmentsScreen extends StatefulWidget {
  final List<StudyTask> tasks;
  const AssignmentsScreen({super.key, required this.tasks});
  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}
class _AssignmentsScreenState extends State<AssignmentsScreen> {
  int filter = 0;
  @override
  Widget build(BuildContext context) {
    final filtered = widget.tasks.where((t) => filter == 0 || (filter == 1 ? t.done : !t.done)).toList();
    return Scaffold(appBar: AppBar(title: const Text('Assignments'), leading: const BackButton(), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))]),
      body: Column(children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: SegmentedButton<int>(
          segments: const [ButtonSegment(value: 0, label: Text('All')), ButtonSegment(value: 1, label: Text('Completed')), ButtonSegment(value: 2, label: Text('Not completed'))],
          selected: {filter}, onSelectionChanged: (v) => setState(() => filter = v.first),
        )),
        Expanded(child: ListView(padding: const EdgeInsets.all(20), children: [
          ...filtered.map((t) => CardSurface(child: CheckboxListTile(
            value: t.done, onChanged: (v) => setState(() => t.done = v ?? false),
            activeColor: const Color(0xFF35A978), controlAffinity: ListTileControlAffinity.leading,
            title: Text(t.title, style: TextStyle(fontWeight: FontWeight.w700, color: ink, decoration: t.done ? TextDecoration.lineThrough : null)),
            subtitle: Text('${t.subject}  •  ${t.due}', style: const TextStyle(color: muted, fontSize: 12)),
          ))),
          if (filtered.isEmpty) const EmptyState(text: 'No assignments in this category'),
        ])),
      ]),
      floatingActionButton: FloatingActionButton(backgroundColor: purple, foregroundColor: Colors.white, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NewAssignmentScreen(onSave: (t) => setState(() => widget.tasks.add(t))))), child: const Icon(Icons.add)),
    );
  }
}

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}
class _CalendarScreenState extends State<CalendarScreen> {
  int selected = 24;
  @override
  Widget build(BuildContext context) {
    const days = ['Su','Mo','Tu','We','Th','Fr','Sa'];
    return ListView(padding: const EdgeInsets.all(20), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const PageHeading('September 2026'),
        Row(children: [IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)), IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right))]),
      ]),
      Row(children: days.map((d) => Expanded(child: Center(child: Text(d, style: const TextStyle(color: muted, fontWeight: FontWeight.w700, fontSize: 12))))).toList()),
      const SizedBox(height: 12),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 35, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 7, crossAxisSpacing: 4), itemBuilder: (context, i) {
        final day = i < 2 ? 0 : i - 1;
        if (day == 0 || day > 30) return const SizedBox();
        return InkWell(onTap: () => setState(() => selected = day), child: CircleAvatar(radius: 18, backgroundColor: selected == day ? purple : Colors.transparent, child: Text('$day', style: TextStyle(color: selected == day ? Colors.white : ink, fontWeight: selected == day ? FontWeight.bold : FontWeight.normal))));
      }),
      const SizedBox(height: 22), const SectionHeading(title: 'Upcoming'),
      const SizedBox(height: 10),
      const EventCard(date: 'Sep 24', time: '10:00 - 11:30', title: 'Math Exam', color: purple),
      const EventCard(date: 'Sep 26', time: '09:00 - 10:30', title: 'English (Class)', color: Color(0xFF3189E8)),
      const EventCard(date: 'Sep 28', time: '12:00 - 14:00', title: 'Physics (Event)', color: Color(0xFF21A67D)),
    ]);
  }
}

class NewAssignmentScreen extends StatefulWidget {
  final ValueChanged<StudyTask> onSave;
  const NewAssignmentScreen({super.key, required this.onSave});
  @override
  State<NewAssignmentScreen> createState() => _NewAssignmentScreenState();
}
class _NewAssignmentScreenState extends State<NewAssignmentScreen> {
  final title = TextEditingController();
  final description = TextEditingController();
  String subject = 'Mathematics';
  bool reminder = true;
  @override
  void dispose() { title.dispose(); description.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('New Assignment'), leading: const BackButton()),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const FieldLabel('Title'), TextField(controller: title, decoration: fieldDecoration('Assignment name', Icons.title)),
      const SizedBox(height: 18), const FieldLabel('Subject'),
      DropdownButtonFormField<String>(value: subject, decoration: fieldDecoration('Select subject'), items: subjects.map((s) => DropdownMenuItem(value: s.name, child: Text(s.name))).toList(), onChanged: (v) => setState(() => subject = v ?? subject)),
      const SizedBox(height: 18), const FieldLabel('Description'), TextField(controller: description, maxLines: 4, decoration: fieldDecoration('Add description (optional)')),
      const SizedBox(height: 18), const FieldLabel('Due date'),
      TextField(readOnly: true, decoration: fieldDecoration('25.09.2026', Icons.calendar_today), onTap: () async { await showDatePicker(context: context, firstDate: DateTime(2025), lastDate: DateTime(2030), initialDate: DateTime(2026,9,25)); }),
      const SizedBox(height: 18), SwitchListTile(contentPadding: EdgeInsets.zero, value: reminder, activeColor: purple, onChanged: (v) => setState(() => reminder = v), title: const Text('Reminder', style: TextStyle(fontWeight: FontWeight.w700, color: ink))),
      const Text('1 day before', style: TextStyle(color: muted)), const SizedBox(height: 24),
      PrimaryButton(label: 'Save', onTap: () {
        if (title.text.trim().isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter an assignment name'))); return; }
        widget.onSave(StudyTask(title.text.trim(), subject, 'Sep 25, 2026', false));
        Navigator.pop(context);
      }),
    ]),
  );
}

class ProgressScreen extends StatelessWidget {
  final List<StudyTask> tasks;
  const ProgressScreen({super.key, required this.tasks});
  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((t) => t.done).length;
    final total = tasks.length;
    final percent = total == 0 ? 0 : (completed / total * 100).round();
    return ListView(padding: const EdgeInsets.all(20), children: [
      const PageHeading('Academic Progress'), const SizedBox(height: 18),
      CardSurface(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
        Row(children: [
          Expanded(child: Column(children: [
            SizedBox(height: 124, width: 124, child: Stack(fit: StackFit.expand, children: [
              CircularProgressIndicator(value: percent / 100, strokeWidth: 12, backgroundColor: const Color(0xFFE9EAF2), color: const Color(0xFF26B69B)),
              Center(child: Text('$percent%', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink))),
            ])),
            const SizedBox(height: 10), const Text('Overall Progress', style: TextStyle(fontWeight: FontWeight.w700, color: ink)),
          ])),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            StatLine(label: 'Completed', value: '$completed'),
            StatLine(label: 'Remaining', value: '${total - completed}'),
            StatLine(label: 'Total', value: '$total'),
          ])),
        ]),
      ]))),
      const SizedBox(height: 22), const Text('Progress by subject', style: TextStyle(fontWeight: FontWeight.w800, color: ink, fontSize: 16)),
      const SizedBox(height: 12),
      ...subjects.take(4).map((s) => Padding(padding: const EdgeInsets.only(bottom: 15), child: Row(children: [
        IconBadge(icon: s.icon, color: s.color, size: 32), const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(s.name, style: const TextStyle(color: ink, fontWeight: FontWeight.w600)), Text('${s.percent}%', style: const TextStyle(color: muted, fontSize: 12))]),
          const SizedBox(height: 7), ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: s.percent / 100, minHeight: 7, backgroundColor: line, color: s.color)),
        ])),
      ]))),
    ]);
  }
}

class SubjectDetailScreen extends StatelessWidget {
  final SubjectData subject; final List<StudyTask> tasks;
  const SubjectDetailScreen({super.key, required this.subject, required this.tasks});
  @override
  Widget build(BuildContext context) {
    final list = tasks.where((t) => t.subject == subject.name).toList();
    return Scaffold(appBar: AppBar(title: Text(subject.name), leading: const BackButton()), body: ListView(padding: const EdgeInsets.all(20), children: [
      CardSurface(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
        Row(children: [IconBadge(icon: subject.icon, color: subject.color, size: 52), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(subject.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: ink)), Text('${list.length} assignments', style: const TextStyle(color: muted))]))]),
        const SizedBox(height: 20), Row(children: [Expanded(child: StatBox(value: '${list.length}', label: 'Total')), Expanded(child: StatBox(value: '${list.where((t) => t.done).length}', label: 'Completed')), Expanded(child: StatBox(value: '${list.where((t) => !t.done).length}', label: 'Remaining'))]),
      ]))),
      const SizedBox(height: 20), const Text('Recent assignments', style: TextStyle(fontWeight: FontWeight.w800, color: ink)),
      const SizedBox(height: 10), ...list.map((t) => TaskCard(task: t, onTap: () {})),
      const SizedBox(height: 12), OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssignmentsScreen(tasks: tasks))), child: const Text('View all assignments')),
    ]));
  }
}

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Event Details'), leading: const BackButton()), body: ListView(padding: const EdgeInsets.all(20), children: [
    CardSurface(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const IconBadge(icon: Icons.functions, color: purple, size: 48), const SizedBox(width: 12), const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Math Exam', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)), Text('Mathematics', style: TextStyle(color: muted))])]),
      const Divider(height: 28), const DetailLine(icon: Icons.calendar_today, text: 'Sep 24, 2026'), const DetailLine(icon: Icons.access_time, text: '10:00 - 11:30'), const DetailLine(icon: Icons.location_on_outlined, text: 'Room 315'),
      const Divider(height: 28), const Text('Notes', style: TextStyle(fontWeight: FontWeight.w800, color: ink)), const SizedBox(height: 8), const Text('Bring a calculator and your notebook.', style: TextStyle(color: muted)),
    ]))),
    const SizedBox(height: 20), PrimaryButton(label: 'Add to Calendar', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Event added to your calendar')))),
  ]));
  }



class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifications = true;
  String themeName = 'System';
  String userName = 'Liana Babayan';
  String userEmail = 'liana@example.com';

  void openPage(String title, IconData icon, String description) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => ProfileOptionScreen(
        title: title,
        icon: icon,
        description: description,
        initialName: userName,
        initialEmail: userEmail,
        onSaveProfile: (name, email) => setState(() {
          userName = name;
          userEmail = email;
        }),
      ),
    ));
  }

  Future<void> chooseTheme() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (sheetContext) => SafeArea(child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Choose theme', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
          const SizedBox(height: 12),
          for (final option in ['System', 'Light', 'Dark'])
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(option == 'System' ? Icons.settings_brightness : option == 'Light' ? Icons.light_mode : Icons.dark_mode, color: purple),
              title: Text(option),
              trailing: themeName == option ? const Icon(Icons.check_circle, color: purple) : null,
              onTap: () => Navigator.pop(sheetContext, option),
            ),
        ]),
      )),
    );
    if (choice != null) setState(() => themeName = choice);
  }

  Future<void> confirmLogout() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Log Out?'),
        content: const Text('Are you sure you want to log out of StudySync?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: purple),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
    if (yes == true && mounted) {
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
    children: [
      Row(children: [
        const CircleAvatar(radius: 29, backgroundColor: Color(0xFFECEAFF),
          child: Icon(Icons.person, color: purple, size: 34)),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(userName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
          const SizedBox(height: 3),
          Text(userEmail, style: const TextStyle(color: muted, fontSize: 12)),
        ])),
      ]),
      const SizedBox(height: 25),
      CardSurface(child: ListTile(
        leading: const Icon(Icons.person_outline, color: ink),
        title: const Text('Personal Information', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () => openPage('Personal Information', Icons.person_outline, 'Update your name and email address.'),
      )),
      CardSurface(child: ListTile(
        leading: const Icon(Icons.shield_outlined, color: ink),
        title: const Text('Account & Security', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () => openPage('Account & Security', Icons.shield_outlined, 'Manage your password and account security settings.'),
      )),
      CardSurface(child: SwitchListTile(
        secondary: const Icon(Icons.notifications_none, color: ink),
        title: const Text('Notifications', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        value: notifications,
        activeColor: purple,
        onChanged: (value) => setState(() => notifications = value),
      )),
      CardSurface(child: ListTile(
        leading: const Icon(Icons.dark_mode_outlined, color: ink),
        title: const Text('Theme', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        subtitle: Text(themeName, style: const TextStyle(color: muted, fontSize: 11)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: chooseTheme,
      )),
      CardSurface(child: ListTile(
        leading: const Icon(Icons.help_outline, color: ink),
        title: const Text('Help', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: () => openPage('Help', Icons.help_outline, 'For help with StudySync, contact support@studysync.app.'),
      )),
      CardSurface(child: ListTile(
        leading: const Icon(Icons.logout, color: ink),
        title: const Text('Log Out', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: confirmLogout,
      )),
    ],
  );
}

class ProfileOptionScreen extends StatefulWidget {
  final String title;
  final IconData icon;
  final String description;
  final String initialName;
  final String initialEmail;
  final void Function(String, String) onSaveProfile;
  const ProfileOptionScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    required this.initialName,
    required this.initialEmail,
    required this.onSaveProfile,
  });
  @override
  State<ProfileOptionScreen> createState() => _ProfileOptionScreenState();
}

class _ProfileOptionScreenState extends State<ProfileOptionScreen> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    emailController = TextEditingController(text: widget.initialEmail);
  }
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPersonal = widget.title == 'Personal Information';
    final isSecurity = widget.title == 'Account & Security';
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), leading: const BackButton()),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        CardSurface(child: Padding(padding: const EdgeInsets.all(18), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              IconBadge(icon: widget.icon, color: purple, size: 48),
              const SizedBox(width: 12),
              Expanded(child: Text(widget.title, style: const TextStyle(color: ink, fontSize: 18, fontWeight: FontWeight.w800))),
            ]),
            const SizedBox(height: 15),
            Text(widget.description, style: const TextStyle(color: muted, height: 1.45)),
          ],
        ))),
        if (isPersonal) ...[
          const SizedBox(height: 18),
          const FieldLabel('Full name'),
          TextField(controller: nameController, decoration: fieldDecoration('Full name', Icons.person_outline)),
          const SizedBox(height: 16),
          const FieldLabel('Email address'),
          TextField(controller: emailController, keyboardType: TextInputType.emailAddress, decoration: fieldDecoration('Email address', Icons.mail_outline)),
          const SizedBox(height: 22),
          PrimaryButton(label: 'Save Changes', onTap: () {
            final name = nameController.text.trim();
            final email = emailController.text.trim();
            if (name.isEmpty || !email.contains('@')) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid name and email')));
              return;
            }
            widget.onSaveProfile(name, email);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Personal information saved')));
            Navigator.pop(context);
          }),
        ] else if (isSecurity) ...[
          const SizedBox(height: 18),
          const FieldLabel('New password'),
          TextField(controller: passwordController, obscureText: true, decoration: fieldDecoration('Enter new password', Icons.lock_outline)),
          const SizedBox(height: 22),
          PrimaryButton(label: 'Update Password', onTap: () {
            if (passwordController.text.trim().length < 6) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password must be at least 6 characters')));
            } else {
              passwordController.clear();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password updated (demo)')));
            }
          }),
        ] else if (widget.title == 'Help') ...[
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => showDialog(context: context, builder: (d) => AlertDialog(
              title: const Text('StudySync Help'),
              content: const Text('This is a demo application. You can explore subjects, assignments, calendar events and your academic progress.'),
              actions: [TextButton(onPressed: () => Navigator.pop(d), child: const Text('OK'))],
            )),
            icon: const Icon(Icons.info_outline), label: const Text('About StudySync'),
          ),
        ],
      ]),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    const Icon(Icons.emoji_events, color: Color(0xFFFFB52E), size: 110),
    const SizedBox(height: 20), const Text('Great job!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 10), const Text('This week you completed\\n5 assignments.', textAlign: TextAlign.center, style: TextStyle(color: muted, height: 1.5)),
    const SizedBox(height: 28), const OverviewCard(), const SizedBox(height: 24),
    PrimaryButton(label: 'View Details', onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const _SuccessProgressWrapper()))),
  ]))));
}
class _SuccessProgressWrapper extends StatelessWidget {
  const _SuccessProgressWrapper();
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Academic Progress')), body: const ProgressScreen(tasks: []));
}

class InputField extends StatelessWidget {
  final String label, hint; final IconData icon; final bool obscure;
  const InputField({super.key, required this.label, required this.icon, required this.hint, this.obscure = false});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(color: ink, fontWeight: FontWeight.w700)), const SizedBox(height: 7),
    TextField(obscureText: obscure, decoration: InputDecoration(prefixIcon: Icon(icon, color: muted), hintText: hint, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: line)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: line)))),
  ]);
}
class PrimaryButton extends StatelessWidget {
  final String label; final VoidCallback onTap;
  const PrimaryButton({super.key, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 52, child: FilledButton(onPressed: onTap, style: FilledButton.styleFrom(backgroundColor: purple, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800))));
}
class PageHeading extends StatelessWidget {
  final String title;
  const PageHeading(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink));
}
class SectionHeading extends StatelessWidget {
  final String title; final String? action; final VoidCallback? onTap;
  const SectionHeading({super.key, required this.title, this.action, this.onTap});
  @override
  Widget build(BuildContext context) => Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: ink))), if (action != null) TextButton(onPressed: onTap, child: Text(action!, style: const TextStyle(color: purple)))]);
}
class CardSurface extends StatelessWidget {
  final Widget child;
  const CardSurface({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: line.withOpacity(.8))), child: child);
}
class IconBadge extends StatelessWidget {
  final IconData icon; final Color color; final double size;
  const IconBadge({super.key, required this.icon, required this.color, this.size = 44});
  @override
  Widget build(BuildContext context) => Container(width: size, height: size, decoration: BoxDecoration(color: color.withOpacity(.13), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: color, size: size * .55));
}
class TaskCard extends StatelessWidget {
  final StudyTask task; final VoidCallback onTap;
  const TaskCard({super.key, required this.task, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final s = subjects.firstWhere((x) => x.name == task.subject, orElse: () => subjects.first);
    return CardSurface(child: ListTile(onTap: onTap, leading: IconBadge(icon: s.icon, color: s.color), title: Text(task.title, style: const TextStyle(color: ink, fontWeight: FontWeight.w800)), subtitle: Text('${task.subject}  •  ${task.due}', style: const TextStyle(color: muted, fontSize: 12)), trailing: const Icon(Icons.chevron_right, color: muted)));
  }
}
class EventCard extends StatelessWidget {
  final String date, time, title; final Color color;
  const EventCard({super.key, required this.date, required this.time, required this.title, required this.color});
  @override
  Widget build(BuildContext context) => CardSurface(child: ListTile(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EventDetailScreen())), leading: Container(width: 4, height: 48, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))), title: Text(date, style: const TextStyle(fontWeight: FontWeight.w800, color: ink)), subtitle: Text('$time  •  $title', style: const TextStyle(color: muted, fontSize: 12)), trailing: const Icon(Icons.chevron_right, color: muted)));
}
class OverviewCard extends StatelessWidget {
  const OverviewCard({super.key});
  @override
  Widget build(BuildContext context) => CardSurface(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
    Row(children: [const Expanded(child: Text('Completed assignments', style: TextStyle(color: muted))), Text('5', style: const TextStyle(color: Color(0xFF20A67D), fontWeight: FontWeight.w900, fontSize: 18))]),
    const Divider(height: 22), const Row(children: [Expanded(child: Text('Time Spent', style: TextStyle(color: muted))), Text('7 hours', style: TextStyle(color: purple, fontWeight: FontWeight.w900))]),
    const SizedBox(height: 18), const Row(children: [Expanded(child: Text('Progress', style: TextStyle(color: muted))), Text('68%', style: TextStyle(color: purple, fontWeight: FontWeight.w900))]),
    const SizedBox(height: 8), const ClipRRect(borderRadius: BorderRadius.all(Radius.circular(8)), child: LinearProgressIndicator(value: .68, minHeight: 8, backgroundColor: line, color: purple)),
  ])));
}
class StatLine extends StatelessWidget {
  final String label, value;
  const StatLine({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 13), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: muted, fontSize: 12)), Text(value, style: const TextStyle(color: ink, fontSize: 19, fontWeight: FontWeight.w900))]));
}
class StatBox extends StatelessWidget {
  final String value, label;
  const StatBox({super.key, required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(children: [Text(value, style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 20)), Text(label, style: const TextStyle(color: muted, fontSize: 11))]);
}
class DetailLine extends StatelessWidget {
  final IconData icon; final String text;
  const DetailLine({super.key, required this.icon, required this.text});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 17), child: Row(children: [Icon(icon, color: muted, size: 20), const SizedBox(width: 12), Text(text, style: const TextStyle(color: ink, fontWeight: FontWeight.w600))]));
}
class EmptyState extends StatelessWidget {
  final String text;
  const EmptyState({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(30), child: Center(child: Text(text, style: const TextStyle(color: muted))));
}
class FieldLabel extends StatelessWidget {
  final String text;
  const FieldLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(text, style: const TextStyle(color: ink, fontWeight: FontWeight.w800)));
}
InputDecoration fieldDecoration(String hint, [IconData? icon]) => InputDecoration(hintText: hint, prefixIcon: icon == null ? null : Icon(icon, color: muted), filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16), border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: line)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: line)));
