// ignore: deprecated_member_use
import 'package:flutter/material.dart';

const _night = Color(0xFF101D2A);
const _surface = Color(0xFF1A2A36);
const _surfaceRaised = Color(0xFF263844);
const _paper = Color(0xFFF5F1E8);
const _muted = Color(0xFF9AABB5);
const _clay = Color(0xFFD66A4B);
const _gold = Color(0xFFC8A35A);
const _mint = Color(0xFF85C9AE);

String _tr(bool en, String ar, String english) => en ? english : ar;

class MoyoRoom {
  const MoyoRoom({
    required this.titleAr,
    required this.titleEn,
    required this.topicAr,
    required this.topicEn,
    required this.hostAr,
    required this.hostEn,
    required this.listeners,
    required this.ambience,
    required this.members,
    this.isNew = false,
  });

  final String titleAr;
  final String titleEn;
  final String topicAr;
  final String topicEn;
  final String hostAr;
  final String hostEn;
  final int listeners;
  final String ambience;
  final List<String> members;
  final bool isNew;

  String title(bool en) => _tr(en, titleAr, titleEn);
  String topic(bool en) => _tr(en, topicAr, topicEn);
  String host(bool en) => _tr(en, hostAr, hostEn);
}

const _initialRooms = <MoyoRoom>[
  MoyoRoom(
    titleAr: 'هل نحتاج أن نكون منتجين طوال الوقت؟',
    titleEn: 'Do we need to be productive all the time?',
    topicAr: 'فلسفة الحياة',
    topicEn: 'Life & philosophy',
    hostAr: 'ليان',
    hostEn: 'Layan',
    listeners: 128,
    ambience: 'مقهى هادئ',
    members: ['ل', 'م', 'س', 'ن'],
  ),
  MoyoRoom(
    titleAr: 'نقرأ الفصل الأخير معاً',
    titleEn: 'Reading the final chapter together',
    topicAr: 'نادي الكتب',
    topicEn: 'Book club',
    hostAr: 'عمر',
    hostEn: 'Omar',
    listeners: 46,
    ambience: 'مطر خفيف',
    members: ['ع', 'ر', 'ه'],
  ),
  MoyoRoom(
    titleAr: 'أفكار صغيرة لمشاريع كبيرة',
    titleEn: 'Small ideas for ambitious projects',
    topicAr: 'تقنية',
    topicEn: 'Technology',
    hostAr: 'جود',
    hostEn: 'Joud',
    listeners: 72,
    ambience: 'بلا أجواء',
    members: ['ج', 'و', 'ي', 'د'],
  ),
  MoyoRoom(
    titleAr: 'حكايات من مدن لم نزرها',
    titleEn: 'Stories from cities we have not seen',
    topicAr: 'حكايات',
    topicEn: 'Storytelling',
    hostAr: 'سارة',
    hostEn: 'Sara',
    listeners: 31,
    ambience: 'مطر خفيف',
    members: ['س', 'ف', 'ي'],
  ),
];

class MoyoVoiceApp extends StatefulWidget {
  const MoyoVoiceApp({super.key});

  @override
  State<MoyoVoiceApp> createState() => _MoyoVoiceAppState();
}

class _MoyoVoiceAppState extends State<MoyoVoiceApp> {
  bool _english = false;
  bool _signedIn = false;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Moyo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: _night,
          colorScheme: const ColorScheme.dark(
            primary: _clay,
            secondary: _gold,
            surface: _surface,
            onSurface: _paper,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: _night,
            foregroundColor: _paper,
            surfaceTintColor: Colors.transparent,
          ),
        ),
        builder: (context, child) => Directionality(
          textDirection: _english ? TextDirection.ltr : TextDirection.rtl,
          child: child!,
        ),
        home: _signedIn
            ? _VoiceShell(
                english: _english,
                onLanguageChanged: (value) => setState(() => _english = value),
              )
            : _LoginPage(
                english: _english,
                onLanguageChanged: (value) => setState(() => _english = value),
                onContinue: () => setState(() => _signedIn = true),
              ),
      );
}

class _LoginPage extends StatefulWidget {
  const _LoginPage({
    required this.english,
    required this.onLanguageChanged,
    required this.onContinue,
  });
  final bool english;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onContinue;

  @override
  State<_LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<_LoginPage> {
  final _identity = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _identity.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(25, 12, 25, 30),
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('عربي')),
                      ButtonSegment(value: true, label: Text('EN')),
                    ],
                    selected: {en},
                    onSelectionChanged: (values) =>
                        widget.onLanguageChanged(values.first),
                    showSelectedIcon: false,
                    style: SegmentedButton.styleFrom(
                      textStyle: const TextStyle(fontSize: 11),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
                const SizedBox(height: 42),
                const _MoyoMark(size: 57),
                const SizedBox(height: 21),
                Text(
                  _tr(
                    en,
                    'صوتك يجد\nمساحته هنا.',
                    'Your voice has\na place here.',
                  ),
                  style: const TextStyle(
                    color: _paper,
                    fontSize: 34,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 11),
                Text(
                  _tr(
                    en,
                    'ادخل لتلتقي بأشخاص يشاركونك ما تحب.',
                    'Meet people who care about the things you love.',
                  ),
                  style: const TextStyle(color: _muted, fontSize: 14),
                ),
                const SizedBox(height: 34),
                Text(
                  _tr(
                    en,
                    'رقم الهاتف أو البريد الإلكتروني',
                    'Phone number or email',
                  ),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _identity,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: _tr(
                      en,
                      'أدخل رقمك أو بريدك',
                      'Enter your number or email',
                    ),
                    filled: true,
                    fillColor: _surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  _tr(en, 'كلمة المرور', 'Password'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: _tr(
                      en,
                      'أدخل كلمة المرور',
                      'Enter your password',
                    ),
                    filled: true,
                    fillColor: _surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: widget.onContinue,
                  style: FilledButton.styleFrom(
                    backgroundColor: _clay,
                    foregroundColor: _paper,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(_tr(en, 'تسجيل الدخول', 'Sign in')),
                ),
                const SizedBox(height: 7),
                TextButton(
                  onPressed: widget.onContinue,
                  child: Text(
                    _tr(en, 'إنشاء حساب جديد', 'Create an account'),
                    style: const TextStyle(
                      color: _gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  _tr(
                    en,
                    'معاينة محلية فقط · لا يتم إرسال بيانات الدخول',
                    'Local preview only · credentials are not submitted',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _muted, fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VoiceShell extends StatefulWidget {
  const _VoiceShell({required this.english, required this.onLanguageChanged});

  final bool english;
  final ValueChanged<bool> onLanguageChanged;

  @override
  State<_VoiceShell> createState() => _VoiceShellState();
}

class _VoiceShellState extends State<_VoiceShell> {
  int _tab = 0;
  String? _tribeFilter;
  final List<MoyoRoom> _rooms = List.of(_initialRooms);
  final Set<String> _joinedTribes = {};

  Future<void> _createRoom() async {
    final title = TextEditingController();
    String topic = 'نادي الكتب';
    final room = await showDialog<MoyoRoom>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: _surface,
          title: Text(
            _tr(widget.english, 'افتح غرفة جديدة', 'Start a new room'),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                autofocus: true,
                maxLength: 60,
                decoration: InputDecoration(
                  hintText: _tr(
                    widget.english,
                    'ما موضوع حديثكم؟',
                    'What will you talk about?',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: topic,
                decoration: InputDecoration(
                  labelText: _tr(widget.english, 'القبيلة', 'Tribe'),
                ),
                items: const ['نادي الكتب', 'تقنية', 'فلسفة الحياة', 'حكايات']
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text(_topicName(value, widget.english)),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setDialogState(() => topic = value!),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(_tr(widget.english, 'إلغاء', 'Cancel')),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: _clay),
              onPressed: () {
                final roomTitle = title.text.trim();
                if (roomTitle.isEmpty) return;
                Navigator.pop(
                  dialogContext,
                  MoyoRoom(
                    titleAr: widget.english ? roomTitle : roomTitle,
                    titleEn: roomTitle,
                    topicAr: topic,
                    topicEn: _topicName(topic, true),
                    hostAr: 'أنت',
                    hostEn: 'You',
                    listeners: 1,
                    ambience: 'بلا أجواء',
                    members: [widget.english ? 'Y' : 'أ'],
                    isNew: true,
                  ),
                );
              },
              child: Text(_tr(widget.english, 'إنشاء', 'Create')),
            ),
          ],
        ),
      ),
    );
    title.dispose();
    if (room == null || !mounted) return;
    setState(() {
      _rooms.insert(0, room);
      _tribeFilter = null;
      _tab = 0;
    });
  }

  void _openRoom(MoyoRoom room) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => _RoomPage(room: room, english: widget.english),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    final filteredRooms = _tribeFilter == null
        ? _rooms
        : _rooms.where((room) => room.topicAr == _tribeFilter).toList();
    final pages = [
      _ExplorePage(
        english: en,
        rooms: filteredRooms,
        selectedTribe: _tribeFilter,
        onOpenRoom: _openRoom,
        onSelectTribe: (value) => setState(() => _tribeFilter = value),
        onShowTribes: () => setState(() => _tab = 1),
      ),
      _TribesPage(
        english: en,
        rooms: _rooms,
        joinedTribes: _joinedTribes,
        onToggleMembership: (tribe) => setState(() {
          if (!_joinedTribes.add(tribe)) _joinedTribes.remove(tribe);
        }),
        onSelect: (tribe) => setState(() {
          _tribeFilter = tribe;
          _tab = 0;
        }),
      ),
      _VoiceWallPage(english: en),
      _ProfilePage(
        english: en,
        joinedTribes: _joinedTribes,
        onLanguageChanged: widget.onLanguageChanged,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _tab, children: pages),
      ),
      floatingActionButton: _tab == 0
          ? FloatingActionButton.extended(
              onPressed: _createRoom,
              backgroundColor: _clay,
              foregroundColor: _paper,
              icon: const Icon(Icons.add_rounded),
              label: Text(_tr(en, 'ابدأ غرفة', 'Start a room')),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        height: 70,
        backgroundColor: const Color(0xFF142330),
        indicatorColor: _clay.withValues(alpha: .2),
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.graphic_eq_rounded),
            label: _tr(en, 'اكتشف', 'Discover'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_2_outlined),
            label: _tr(en, 'القبائل', 'Tribes'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.waves_rounded),
            label: _tr(en, 'جدار الصوت', 'Voice wall'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            label: _tr(en, 'حسابي', 'Profile'),
          ),
        ],
      ),
    );
  }
}

class _ExplorePage extends StatefulWidget {
  const _ExplorePage({
    required this.english,
    required this.rooms,
    required this.selectedTribe,
    required this.onOpenRoom,
    required this.onSelectTribe,
    required this.onShowTribes,
  });

  final bool english;
  final List<MoyoRoom> rooms;
  final String? selectedTribe;
  final ValueChanged<MoyoRoom> onOpenRoom;
  final ValueChanged<String?> onSelectTribe;
  final VoidCallback onShowTribes;

  @override
  State<_ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<_ExplorePage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    final query = _searchController.text.trim().toLowerCase();
    final rooms = widget.rooms.where((room) {
      if (query.isEmpty) return true;
      final searchableText = [
        room.titleAr,
        room.titleEn,
        room.topicAr,
        room.topicEn,
        room.hostAr,
        room.hostEn,
      ].join(' ').toLowerCase();
      return searchableText.contains(query);
    }).toList();
    final selectedTribe = widget.selectedTribe;
    const topics = ['نادي الكتب', 'تقنية', 'فلسفة الحياة', 'حكايات'];
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 19),
            child: Row(
              children: [
                const _MoyoMark(size: 35),
                const SizedBox(width: 10),
                const Text(
                  'moyo',
                  style: TextStyle(
                    color: _paper,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                _DemoBadge(english: en),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {},
                  tooltip: _tr(en, 'الإشعارات', 'Notifications'),
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: _paper,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tr(en, 'مساحة لصوتك.', 'A space for your voice.'),
                  style: const TextStyle(
                    color: _paper,
                    fontSize: 31,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  _tr(
                    en,
                    'حديث حيّ، وأشخاص يشاركونك الاهتمام.',
                    'Live conversations with people who share your interests.',
                  ),
                  style: const TextStyle(color: _muted, fontSize: 13),
                ),
                const SizedBox(height: 7),
                Text(
                  _tr(
                    en,
                    'بيانات الغرف تجريبية؛ البث الصوتي غير موصول بعد.',
                    'Sample room data; live audio is not connected yet.',
                  ),
                  style: const TextStyle(color: _gold, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 45,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: [
                _TopicChip(
                  label: _tr(en, 'الكل', 'All'),
                  selected: selectedTribe == null,
                  onTap: () => widget.onSelectTribe(null),
                ),
                for (final topic in topics)
                  _TopicChip(
                    label: _topicName(topic, en),
                    selected: selectedTribe == topic,
                    onTap: () => widget.onSelectTribe(topic),
                  ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 13, 20, 0),
            child: TextField(
              key: const ValueKey('room-search'),
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText:
                    _tr(en, 'ابحث عن غرفة أو موضوع', 'Search rooms or topics'),
                prefixIcon: const Icon(Icons.search_rounded, color: _gold),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        tooltip: _tr(en, 'مسح البحث', 'Clear search'),
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: _surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 29, 20, 13),
            child: Row(
              children: [
                Text(
                  _tr(en, 'مساحات حيّة', 'Live rooms'),
                  style: const TextStyle(
                    color: _paper,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: widget.onShowTribes,
                  child: Text(
                    _tr(en, 'استكشف القبائل', 'Explore tribes'),
                    style: const TextStyle(color: _gold, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (rooms.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                _tr(
                  en,
                  query.isEmpty
                      ? 'لا توجد غرف في هذه القبيلة الآن.'
                      : 'لم نعثر على غرف تطابق بحثك.',
                  query.isEmpty
                      ? 'No rooms in this tribe right now.'
                      : 'No rooms match your search.',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(color: _muted),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 105),
            sliver: SliverList.separated(
              itemCount: rooms.length,
              separatorBuilder: (_, __) => const SizedBox(height: 11),
              itemBuilder: (context, index) => _RoomCard(
                room: rooms[index],
                english: en,
                onTap: () => widget.onOpenRoom(rooms[index]),
              ),
            ),
          ),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.room,
    required this.english,
    required this.onTap,
  });

  final MoyoRoom room;
  final bool english;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: _surface,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _TopicTag(label: room.topic(english)),
                    const Spacer(),
                    const Icon(Icons.graphic_eq_rounded,
                        size: 16, color: _mint),
                    const SizedBox(width: 5),
                    Text(
                      '${room.listeners}',
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  room.title(english),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _paper,
                    fontSize: 16,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _AvatarStack(members: room.members),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        _tr(
                          english,
                          'بدأها ${room.host(english)}',
                          'Hosted by ${room.host(english)}',
                        ),
                        style: const TextStyle(color: _muted, fontSize: 12),
                      ),
                    ),
                    const Icon(Icons.spa_outlined, size: 15, color: _gold),
                    const SizedBox(width: 4),
                    Text(
                      room.ambience,
                      style: const TextStyle(color: _gold, fontSize: 11),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.arrow_back_rounded,
                        size: 16, color: _paper),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
}

class _RoomPage extends StatefulWidget {
  const _RoomPage({required this.room, required this.english});
  final MoyoRoom room;
  final bool english;

  @override
  State<_RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<_RoomPage> {
  bool _isMuted = false;
  bool _handRaised = false;
  String _ambience = 'بلا أجواء';
  String? _lastWave;

  @override
  void initState() {
    super.initState();
    _ambience = widget.room.ambience;
  }

  Future<void> _showRoomActions() async {
    final en = widget.english;
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: _surface,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 18, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  _tr(en, 'خيارات الغرفة', 'Room options'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.flag_outlined, color: _clay),
              title: Text(_tr(en, 'الإبلاغ عن هذه الغرفة', 'Report this room')),
              subtitle: Text(
                _tr(
                  en,
                  'مراجعة البلاغات غير مفعّلة بعد',
                  'Report review is not connected yet',
                ),
                style: const TextStyle(color: _muted, fontSize: 11),
              ),
              onTap: () => Navigator.pop(context, 'report'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (action != 'report' || !mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _surface,
        title: Text(_tr(en, 'إبلاغ عن الغرفة', 'Report room')),
        content: Text(
          _tr(
            en,
            'هل تريد تسجيل بلاغ تجريبي عن هذه الغرفة؟ لن يُرسل إلى فريق إشراف.',
            'Submit a demo report for this room? It will not be sent to a moderation team.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_tr(en, 'إلغاء', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _clay),
            onPressed: () => Navigator.pop(context, true),
            child: Text(_tr(en, 'تأكيد', 'Confirm')),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _tr(
            en,
            'تم تسجيل البلاغ في هذه المعاينة فقط.',
            'Report recorded in this preview only.',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: _tr(en, 'رجوع', 'Back'),
        ),
        title: Text(
          _tr(en, 'غرفة صوتية', 'Voice room'),
          style: const TextStyle(fontSize: 15),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showRoomActions,
            icon: const Icon(Icons.more_horiz_rounded),
            tooltip: _tr(en, 'المزيد', 'More'),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(21, 19, 21, 20),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _DemoBadge(english: en),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.people_alt_outlined,
                        size: 15,
                        color: _muted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.room.listeners}',
                        style: const TextStyle(color: _muted, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    widget.room.title(en),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: _paper,
                      fontSize: 24,
                      height: 1.25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    _tr(
                      en,
                      '${widget.room.topic(en)} · المضيف ${widget.room.host(en)}',
                      '${widget.room.topic(en)} · hosted by ${widget.room.host(en)}',
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: _muted, fontSize: 12),
                  ),
                  const SizedBox(height: 29),
                  _Speakers(room: widget.room, english: en),
                  const SizedBox(height: 23),
                  _AmbiencePanel(
                    english: en,
                    selected: _ambience,
                    onChanged: (value) => setState(() => _ambience = value),
                  ),
                  const SizedBox(height: 17),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    child: _lastWave == null
                        ? Padding(
                            key: const ValueKey('wave-empty'),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            child: Text(
                              _tr(
                                en,
                                'أرسل موجة تفاعل دون مقاطعة الحديث',
                                'Send a wave without interrupting the conversation',
                              ),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: _muted,
                                fontSize: 12,
                              ),
                            ),
                          )
                        : _WaveDisplay(
                            key: ValueKey(_lastWave),
                            mood: _lastWave!,
                            english: en,
                          ),
                  ),
                ],
              ),
            ),
            _RoomControls(
              english: en,
              muted: _isMuted,
              handRaised: _handRaised,
              onToggleMute: () => setState(() => _isMuted = !_isMuted),
              onToggleHand: () => setState(() => _handRaised = !_handRaised),
              onWave: (mood) => setState(() => _lastWave = mood),
              onChat: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: _surface,
                builder: (_) => _RoomChatSheet(english: en),
              ),
              onLeave: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _Speakers extends StatelessWidget {
  const _Speakers({required this.room, required this.english});
  final MoyoRoom room;
  final bool english;

  @override
  Widget build(BuildContext context) {
    final names = [
      room.host(english),
      english ? 'Maya' : 'مايا',
      english ? 'Sam' : 'سام',
      english ? 'Nour' : 'نور',
    ];
    final colors = [_clay, _gold, _mint, const Color(0xFF7C91AA)];
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 18,
      runSpacing: 17,
      children: [
        for (var index = 0; index < room.members.length.clamp(1, 4); index++)
          SizedBox(
            width: 67,
            child: Column(
              children: [
                Container(
                  width: 61,
                  height: 61,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors[index].withValues(alpha: .19),
                    border: Border.all(
                      color: index == 0 ? _mint : colors[index],
                      width: index == 0 ? 2 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      room.members[index],
                      style: TextStyle(
                        color: colors[index],
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  names[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: index == 0 ? _paper : _muted,
                    fontSize: 11,
                    fontWeight:
                        index == 0 ? FontWeight.w700 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        SizedBox(
          width: 67,
          child: Column(
            children: [
              Container(
                width: 61,
                height: 61,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _surfaceRaised,
                  border: Border.all(color: _muted.withValues(alpha: .25)),
                ),
                child: const Icon(Icons.add_rounded, color: _muted),
              ),
              const SizedBox(height: 7),
              Text(
                _tr(english, 'ادعُ صديقاً', 'Invite'),
                style: const TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AmbiencePanel extends StatelessWidget {
  const _AmbiencePanel({
    required this.english,
    required this.selected,
    required this.onChanged,
  });
  final bool english;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const options = ['بلا أجواء', 'مطر خفيف', 'مقهى هادئ', 'Lo-fi'];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.spa_outlined, color: _gold, size: 17),
              const SizedBox(width: 8),
              Text(
                _tr(english, 'أجواء الغرفة', 'Room ambience'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Text(
                _tr(english, 'معاينة', 'Preview'),
                style: const TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Wrap(
            spacing: 7,
            runSpacing: 6,
            children: options
                .map(
                  (option) => ChoiceChip(
                    label: Text(_ambienceName(option, english)),
                    selected: selected == option,
                    onSelected: (_) => onChanged(option),
                    showCheckmark: false,
                    backgroundColor: _surfaceRaised,
                    selectedColor: _gold.withValues(alpha: .17),
                    side: BorderSide(
                      color: selected == option ? _gold : _surfaceRaised,
                    ),
                    labelStyle: TextStyle(
                      color: selected == option ? _gold : _muted,
                      fontSize: 10,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _RoomControls extends StatelessWidget {
  const _RoomControls({
    required this.english,
    required this.muted,
    required this.handRaised,
    required this.onToggleMute,
    required this.onToggleHand,
    required this.onWave,
    required this.onChat,
    required this.onLeave,
  });
  final bool english;
  final bool muted;
  final bool handRaised;
  final VoidCallback onToggleMute;
  final VoidCallback onToggleHand;
  final ValueChanged<String> onWave;
  final VoidCallback onChat;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 17),
        decoration: const BoxDecoration(
          color: Color(0xFF142330),
          border: Border(top: BorderSide(color: _surfaceRaised)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _RoundControl(
                  icon: muted ? Icons.mic_off_rounded : Icons.mic_rounded,
                  label: _tr(
                    english,
                    muted ? 'إلغاء الكتم' : 'كتم',
                    muted ? 'Unmute' : 'Mute',
                  ),
                  selected: muted,
                  onTap: onToggleMute,
                ),
                _RoundControl(
                  icon: handRaised
                      ? Icons.back_hand_rounded
                      : Icons.pan_tool_alt_rounded,
                  label: _tr(
                    english,
                    handRaised ? 'تم الرفع' : 'ارفع يدك',
                    handRaised ? 'Hand raised' : 'Raise hand',
                  ),
                  selected: handRaised,
                  onTap: onToggleHand,
                ),
                _MoodButton(english: english, onSelected: onWave),
                _RoundControl(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: _tr(english, 'الدردشة', 'Chat'),
                  onTap: onChat,
                ),
              ],
            ),
            const SizedBox(height: 11),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onLeave,
                icon: const Icon(Icons.call_end_rounded, size: 17),
                label: Text(_tr(english, 'مغادرة الغرفة', 'Leave room')),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _clay,
                  side: const BorderSide(color: _clay),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

class _MoodButton extends StatelessWidget {
  const _MoodButton({required this.english, required this.onSelected});
  final bool english;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
        tooltip: _tr(english, 'موجة تفاعل', 'Send a wave'),
        color: _surfaceRaised,
        onSelected: onSelected,
        itemBuilder: (_) => [
          PopupMenuItem(
            value: 'ضحكة',
            child: Text(_tr(english, '😂  ضحكة', '😂  Laugh')),
          ),
          PopupMenuItem(
            value: 'تصفيق',
            child: Text(_tr(english, '👏  تصفيق', '👏  Applause')),
          ),
          PopupMenuItem(
            value: 'حب',
            child: Text(_tr(english, '💛  دعم', '💛  Support')),
          ),
        ],
        child: _ControlBody(
          icon: Icons.waves_rounded,
          label: _tr(english, 'موجة', 'Wave'),
        ),
      );
}

class _RoundControl extends StatelessWidget {
  const _RoundControl({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: _ControlBody(icon: icon, label: label, selected: selected),
      );
}

class _ControlBody extends StatelessWidget {
  const _ControlBody({
    required this.icon,
    required this.label,
    this.selected = false,
  });
  final IconData icon;
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 65,
        child: Column(
          children: [
            Container(
              width: 47,
              height: 47,
              decoration: BoxDecoration(
                color: selected ? _clay.withValues(alpha: .18) : _surfaceRaised,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: selected ? _clay : _paper, size: 21),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: _muted, fontSize: 9),
            ),
          ],
        ),
      );
}

class _WaveDisplay extends StatelessWidget {
  const _WaveDisplay({super.key, required this.mood, required this.english});
  final String mood;
  final bool english;
  @override
  Widget build(BuildContext context) {
    final emoji = mood == 'ضحكة'
        ? '😂'
        : mood == 'تصفيق'
            ? '👏'
            : '💛';
    final caption = mood == 'ضحكة'
        ? _tr(english, 'ضحكة وصلت للغرفة', 'A laugh reached the room')
        : mood == 'تصفيق'
            ? _tr(english, 'تصفيق وصل للغرفة', 'Applause reached the room')
            : _tr(
                english,
                'موجة دعم وصلت للغرفة',
                'A wave of support reached the room',
              );
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: .72, end: 1),
      duration: const Duration(milliseconds: 300),
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 23)),
            const SizedBox(width: 9),
            Text(
              caption,
              style: const TextStyle(
                color: _mint,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomChatSheet extends StatefulWidget {
  const _RoomChatSheet({required this.english});
  final bool english;
  @override
  State<_RoomChatSheet> createState() => _RoomChatSheetState();
}

class _RoomChatSheetState extends State<_RoomChatSheet> {
  final _input = TextEditingController();
  final List<String> _messages = [];
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          17,
          16,
          17,
          12 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: 390,
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    _tr(en, 'دردشة الغرفة', 'Room chat'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const Divider(color: _surfaceRaised),
              Expanded(
                child: ListView(
                  children: [
                    _ChatLine(
                      name: _tr(en, 'ليان', 'Layan'),
                      message: _tr(
                        en,
                        'أهلاً بالجميع، نبدأ بعد لحظات.',
                        'Welcome, everyone. We will begin shortly.',
                      ),
                    ),
                    _ChatLine(
                      name: _tr(en, 'مايا', 'Maya'),
                      message: _tr(
                        en,
                        'سعيدة أنني هنا 💛',
                        'Happy to be here 💛',
                      ),
                    ),
                    for (final message in _messages)
                      _ChatLine(name: _tr(en, 'أنت', 'You'), message: message),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      decoration: InputDecoration(
                        hintText: _tr(
                          en,
                          'اكتب رسالة...',
                          'Write a message...',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: () {
                      if (_input.text.trim().isEmpty) return;
                      setState(() {
                        _messages.add(_input.text.trim());
                        _input.clear();
                      });
                    },
                    style: IconButton.styleFrom(backgroundColor: _clay),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatLine extends StatelessWidget {
  const _ChatLine({required this.name, required this.message});
  final String name;
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: _surfaceRaised,
              child: Text(
                name.isEmpty ? '?' : name[0],
                style: const TextStyle(fontSize: 11, color: _mint),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: _paper,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    message,
                    style: const TextStyle(color: _muted, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _TribesPage extends StatelessWidget {
  const _TribesPage({
    required this.english,
    required this.rooms,
    required this.joinedTribes,
    required this.onToggleMembership,
    required this.onSelect,
  });
  final bool english;
  final List<MoyoRoom> rooms;
  final Set<String> joinedTribes;
  final ValueChanged<String> onToggleMembership;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final en = english;
    const data = [
      (
        'نادي الكتب',
        'رفقة للقراءة والنقاش',
        'A place to read and discuss',
        Icons.auto_stories_rounded,
        _gold,
      ),
      (
        'تقنية',
        'أفكار تصنع ما هو قادم',
        'Ideas shaping what comes next',
        Icons.memory_rounded,
        _mint,
      ),
      (
        'فلسفة الحياة',
        'أسئلة تستحق أن تُسمع',
        'Questions worth listening to',
        Icons.wb_sunny_outlined,
        _clay,
      ),
      (
        'حكايات',
        'مساحة للسرد والخيال',
        'Stories, voices and imagination',
        Icons.auto_awesome_rounded,
        Color(0xFF9BB6D2),
      ),
    ];
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _PageIntro(
            title: _tr(en, 'اعثر على قبيلتك', 'Find your tribe'),
            subtitle: _tr(
              en,
              'اهتمامات تجمع أصواتاً تشبهك.',
              'Shared interests bring familiar voices together.',
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 35),
          sliver: SliverList.separated(
            itemCount: data.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final tribe = data[index];
              final count =
                  rooms.where((room) => room.topicAr == tribe.$1).length;
              final joined = joinedTribes.contains(tribe.$1);
              return Material(
                color: _surface,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => onSelect(tribe.$1),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 49,
                          height: 49,
                          decoration: BoxDecoration(
                            color: tribe.$5.withValues(alpha: .14),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(tribe.$4, color: tribe.$5),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _topicName(tribe.$1, en),
                                style: const TextStyle(
                                  color: _paper,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                en ? tribe.$3 : tribe.$2,
                                style: const TextStyle(
                                  color: _muted,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.graphic_eq_rounded,
                                    size: 13,
                                    color: _mint,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _tr(
                                      en,
                                      '$count غرف نموذجية',
                                      '$count sample rooms',
                                    ),
                                    style: const TextStyle(
                                      color: _muted,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () => onToggleMembership(tribe.$1),
                          style: TextButton.styleFrom(
                            foregroundColor: joined ? _mint : _paper,
                            backgroundColor: joined
                                ? _mint.withValues(alpha: .11)
                                : _surfaceRaised,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            _tr(
                              en,
                              joined ? 'عضو' : 'انضم',
                              joined ? 'Joined' : 'Join',
                            ),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VoiceWallPage extends StatefulWidget {
  const _VoiceWallPage({required this.english});
  final bool english;
  @override
  State<_VoiceWallPage> createState() => _VoiceWallPageState();
}

class _VoiceWallPageState extends State<_VoiceWallPage> {
  int? _playing;
  static const _arTitles = [
    'عن اللحظة التي غيّرت رأيي',
    'اقتباس بقي معي من كتاب',
    'صباح هادئ من شرفة صغيرة',
  ];
  static const _enTitles = [
    'The moment that changed my mind',
    'A line from a book that stayed',
    'A quiet morning from my balcony',
  ];
  static const _namesAr = ['رنا', 'سالم', 'هيا'];
  static const _namesEn = ['Rana', 'Salem', 'Haya'];

  @override
  Widget build(BuildContext context) {
    final en = widget.english;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _PageIntro(
            title: _tr(en, 'جدار الصوت', 'Voice wall'),
            subtitle: _tr(
              en,
              'مقتطفات قصيرة تركها أهل الغرف.',
              'Short voice moments left by room members.',
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 17),
            child: Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: _gold,
                    size: 17,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      _tr(
                        en,
                        'معاينات تجريبية؛ تشغيل الصوت سيُضاف عند ربط خدمة التسجيل.',
                        'Demo previews; audio playback requires a recording service.',
                      ),
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          sliver: SliverList.separated(
            itemCount: _arTitles.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => setState(
                      () => _playing = _playing == index ? null : index,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: _clay.withValues(alpha: .17),
                      foregroundColor: _clay,
                    ),
                    icon: Icon(
                      _playing == index
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    tooltip: _tr(en, 'معاينة المقتطف', 'Preview snippet'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          en ? _enTitles[index] : _arTitles[index],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _paper,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${en ? _namesEn[index] : _namesAr[index]}  ·  ٠:٢٤',
                          style: const TextStyle(color: _muted, fontSize: 10),
                        ),
                        const SizedBox(height: 9),
                        const _MiniWaveform(),
                      ],
                    ),
                  ),
                  const SizedBox(width: 7),
                  const Icon(
                    Icons.favorite_border_rounded,
                    size: 18,
                    color: _muted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage({
    required this.english,
    required this.joinedTribes,
    required this.onLanguageChanged,
  });
  final bool english;
  final Set<String> joinedTribes;
  final ValueChanged<bool> onLanguageChanged;
  @override
  Widget build(BuildContext context) {
    final en = english;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _PageIntro(
            title: _tr(en, 'ملفك الصوتي', 'Your profile'),
            subtitle: _tr(
              en,
              'مساحتك وإعدادات تجربتك.',
              'Your space and experience settings.',
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 27,
                    backgroundColor: _surfaceRaised,
                    child: Icon(Icons.person_rounded, color: _mint, size: 28),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _tr(en, 'مرحباً بك في Moyo', 'Welcome to Moyo'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _tr(en, 'مستمع جديد', 'New listener'),
                          style: const TextStyle(color: _muted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.edit_outlined, color: _muted, size: 18),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
            child: Text(
              _tr(en, 'قبائلي', 'My tribes'),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(9),
              ),
              child: joinedTribes.isEmpty
                  ? Text(
                      _tr(
                        en,
                        'لم تنضم إلى قبيلة بعد.',
                        'You have not joined a tribe yet.',
                      ),
                      style: const TextStyle(color: _muted, fontSize: 12),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: joinedTribes
                          .map(
                            (tribe) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: _mint.withValues(alpha: .12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _topicName(tribe, en),
                                    style: const TextStyle(
                                      color: _paper,
                                      fontSize: 11,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    _tr(en, 'عضو', 'Member'),
                                    style: const TextStyle(
                                      color: _mint,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
            child: Text(
              _tr(en, 'التفضيلات', 'Preferences'),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.language_rounded, color: _gold),
                    title: Text(_tr(en, 'اللغة', 'Language')),
                    trailing: SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('عربي')),
                        ButtonSegment(value: true, label: Text('EN')),
                      ],
                      selected: {en},
                      showSelectedIcon: false,
                      onSelectionChanged: (values) =>
                          onLanguageChanged(values.first),
                      style: SegmentedButton.styleFrom(
                        textStyle: const TextStyle(fontSize: 10),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                  const Divider(
                    height: 1,
                    color: _surfaceRaised,
                    indent: 14,
                    endIndent: 14,
                  ),
                  ListTile(
                    leading: const Icon(Icons.graphic_eq_rounded, color: _mint),
                    title: Text(
                      _tr(
                        en,
                        'عزل الضوضاء بالذكاء الاصطناعي',
                        'AI noise suppression',
                      ),
                    ),
                    subtitle: Text(
                      _tr(
                        en,
                        'غير متاح في هذا النموذج',
                        'Not available in this prototype',
                      ),
                      style: const TextStyle(color: _muted, fontSize: 11),
                    ),
                    trailing: const _PlannedBadge(english: true),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
            child: Text(
              _tr(en, 'حول Moyo', 'About Moyo'),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
            child: Text(
              _tr(
                en,
                'Moyo مساحة للقاء حول الاهتمامات المشتركة. ميزات الصوت والحسابات ستتصل بالخدمات عند تجهيز البنية الخلفية.',
                'Moyo brings people together around shared interests. Live audio and accounts will connect when backend services are ready.',
              ),
              style: const TextStyle(color: _muted, height: 1.5, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniWaveform extends StatelessWidget {
  const _MiniWaveform();
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 19,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(35, (index) {
            final height = 4 + ((index * 7 + 3) % 13).toDouble();
            return Expanded(
              child: Center(
                child: Container(
                  width: 2,
                  height: height,
                  decoration: BoxDecoration(
                    color: index % 4 == 0 ? _gold : _mint.withValues(alpha: .8),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            );
          }),
        ),
      );
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.members});
  final List<String> members;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 68,
        height: 26,
        child: Stack(
          children: [
            for (var index = 0; index < members.take(3).length; index++)
              Positioned(
                right: index * 17,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: index.isEven ? _surfaceRaised : _clay,
                  child: Text(
                    members[index],
                    style: const TextStyle(fontSize: 9, color: _paper),
                  ),
                ),
              ),
          ],
        ),
      );
}

class _TopicChip extends StatelessWidget {
  const _TopicChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 7),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          onSelected: (_) => onTap(),
          showCheckmark: false,
          backgroundColor: _surface,
          selectedColor: _clay,
          side: BorderSide(color: selected ? _clay : _surfaceRaised),
          labelStyle: TextStyle(
            color: selected ? _paper : _muted,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 7),
        ),
      );
}

class _TopicTag extends StatelessWidget {
  const _TopicTag({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: _clay.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: _clay,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}

class _DemoBadge extends StatelessWidget {
  const _DemoBadge({required this.english});
  final bool english;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(
          color: _gold.withValues(alpha: .13),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          _tr(english, 'معاينة', 'DEMO'),
          style: const TextStyle(
            color: _gold,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}

class _MoyoMark extends StatelessWidget {
  const _MoyoMark({required this.size});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: _clay,
          borderRadius: BorderRadius.circular(size * .3),
        ),
        child: Icon(Icons.graphic_eq_rounded, color: _paper, size: size * .65),
      );
}

class _PageIntro extends StatelessWidget {
  const _PageIntro({required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 21, 20, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: _paper,
                fontSize: 27,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 7),
            Text(subtitle, style: const TextStyle(color: _muted, fontSize: 12)),
          ],
        ),
      );
}

class _PlannedBadge extends StatelessWidget {
  const _PlannedBadge({required this.english});
  final bool english;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        decoration: BoxDecoration(
          color: _gold.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          _tr(english, 'قريباً', 'Planned'),
          style: const TextStyle(color: _gold, fontSize: 9),
        ),
      );
}

String _topicName(String topic, bool en) => switch (topic) {
      'نادي الكتب' => _tr(en, 'نادي الكتب', 'Book club'),
      'تقنية' => _tr(en, 'تقنية', 'Technology'),
      'فلسفة الحياة' => _tr(en, 'فلسفة الحياة', 'Life & philosophy'),
      'حكايات' => _tr(en, 'حكايات', 'Storytelling'),
      _ => topic,
    };

String _ambienceName(String ambience, bool en) => switch (ambience) {
      'بلا أجواء' => _tr(en, 'بلا أجواء', 'Off'),
      'مطر خفيف' => _tr(en, 'مطر خفيف', 'Soft rain'),
      'مقهى هادئ' => _tr(en, 'مقهى هادئ', 'Quiet cafe'),
      _ => ambience,
    };
