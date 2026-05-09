import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ─── ROOT APP ─────────────────────────────────────────────────────────────────
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Teknologi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListPage(),
    );
  }
}

// ─── MODEL DATA ───────────────────────────────────────────────────────────────
class ItemData {
  final String title;
  final String description;
  final String detail;
  final IconData icon;
  final Color color;
  final String tag;
  final List<String> skills;

  const ItemData({
    required this.title,
    required this.description,
    required this.detail,
    required this.icon,
    required this.color,
    required this.tag,
    required this.skills,
  });
}

// ─── DATA DUMMY ───────────────────────────────────────────────────────────────
const List<ItemData> allItems = [
  ItemData(
    title: 'Flutter Development',
    description: 'Belajar membuat aplikasi mobile dengan Flutter & Dart',
    detail:
        'Flutter adalah framework UI open-source dari Google untuk membangun aplikasi natively compiled di mobile, web, dan desktop dari satu codebase. Dengan Flutter, kamu bisa membuat tampilan yang cantik dan performa tinggi menggunakan bahasa Dart.',
    icon: Icons.phone_android,
    color: Colors.blue,
    tag: 'Mobile',
    skills: ['Dart', 'Widget Tree', 'State Management', 'Animation', 'HTTP'],
  ),
  ItemData(
    title: 'UI/UX Design',
    description: 'Merancang tampilan yang menarik dan ramah pengguna',
    detail:
        'UI/UX Design adalah proses merancang antarmuka pengguna yang intuitif dan menarik. Meliputi riset pengguna, wireframing, prototyping, hingga desain visual yang siap diimplementasikan oleh developer.',
    icon: Icons.brush,
    color: Colors.pink,
    tag: 'Design',
    skills: ['Figma', 'Wireframe', 'Prototyping', 'User Research', 'Branding'],
  ),
  ItemData(
    title: 'Backend Development',
    description: 'Membangun API dan server menggunakan Node.js / Laravel',
    detail:
        'Backend Development berfokus pada logika server, database, dan API. Developer backend bertanggung jawab atas keamanan data, performa server, dan integrasi dengan layanan eksternal.',
    icon: Icons.storage,
    color: Colors.green,
    tag: 'Backend',
    skills: ['Node.js', 'Laravel', 'REST API', 'MySQL', 'Redis'],
  ),
  ItemData(
    title: 'Data Science',
    description: 'Analisis data dan machine learning dengan Python',
    detail:
        'Data Science menggabungkan statistik, pemrograman, dan domain expertise untuk mengekstrak insight dari data. Meliputi data wrangling, visualisasi, pemodelan prediktif, dan deployment model ML.',
    icon: Icons.analytics,
    color: Colors.orange,
    tag: 'Data',
    skills: ['Python', 'Pandas', 'TensorFlow', 'SQL', 'Tableau'],
  ),
  ItemData(
    title: 'Cloud Computing',
    description: 'Mengelola infrastruktur di AWS, GCP, dan Azure',
    detail:
        'Cloud Computing memungkinkan akses ke sumber daya komputasi melalui internet. Meliputi penyimpanan, pemrosesan, dan pengelolaan aplikasi di platform cloud seperti AWS, Google Cloud, dan Microsoft Azure.',
    icon: Icons.cloud,
    color: Colors.cyan,
    tag: 'Cloud',
    skills: ['AWS', 'GCP', 'Azure', 'Terraform', 'Kubernetes'],
  ),
  ItemData(
    title: 'Cyber Security',
    description: 'Melindungi sistem dari ancaman dan serangan siber',
    detail:
        'Cyber Security adalah praktik melindungi sistem komputer, jaringan, dan data dari serangan digital. Meliputi penetration testing, analisis kerentanan, enkripsi, dan pembuatan kebijakan keamanan.',
    icon: Icons.security,
    color: Colors.red,
    tag: 'Security',
    skills: ['Penetration Testing', 'Firewall', 'Encryption', 'SIEM', 'SOC'],
  ),
  ItemData(
    title: 'Game Development',
    description: 'Membuat game 2D & 3D menggunakan Unity dan Unreal',
    detail:
        'Game Development mencakup desain, pemrograman, seni, dan audio untuk menciptakan pengalaman bermain yang menyenangkan. Menggunakan engine seperti Unity (C#) atau Unreal Engine (C++) untuk membangun game lintas platform.',
    icon: Icons.sports_esports,
    color: Colors.purple,
    tag: 'Game',
    skills: ['Unity', 'Unreal Engine', 'C#', 'C++', 'Blender'],
  ),
  ItemData(
    title: 'DevOps Engineering',
    description: 'CI/CD pipeline, Docker, Kubernetes untuk deployment',
    detail:
        'DevOps menggabungkan development dan operations untuk mempercepat siklus delivery software. Mencakup otomasi build, testing, deployment, serta monitoring performa aplikasi di production.',
    icon: Icons.settings,
    color: Colors.teal,
    tag: 'DevOps',
    skills: ['Docker', 'Kubernetes', 'Jenkins', 'GitLab CI', 'Prometheus'],
  ),
];

// ─── HALAMAN UTAMA ────────────────────────────────────────────────────────────
class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  List<ItemData> _filteredItems = allItems;
  bool _isSearching = false;
  late AnimationController _fabAnimController;
  late Animation<double> _fabScaleAnim;

  @override
  void initState() {
    super.initState();
    _fabAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fabScaleAnim = CurvedAnimation(
      parent: _fabAnimController,
      curve: Curves.elasticOut,
    );
    _fabAnimController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fabAnimController.dispose();
    super.dispose();
  }

  // ── Filter pencarian ──
  void _onSearch(String query) {
    setState(() {
      _filteredItems = allItems
          .where(
            (item) =>
                item.title.toLowerCase().contains(query.toLowerCase()) ||
                item.description.toLowerCase().contains(query.toLowerCase()) ||
                item.tag.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _filteredItems = allItems;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        title: _isSearching
            ? _buildSearchField()
            : const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Katalog Teknologi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '8 kategori tersedia',
                    style: TextStyle(fontSize: 11, color: Colors.white60),
                  ),
                ],
              ),
        actions: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: IconButton(
              key: ValueKey(_isSearching),
              icon: Icon(_isSearching ? Icons.close : Icons.search),
              onPressed: _toggleSearch,
            ),
          ),
        ],
      ),

      // ── Body ──
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _filteredItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) {
                      return _AnimatedItemCard(
                        item: _filteredItems[index],
                        index: index,
                      );
                    },
                  ),
          ),
        ],
      ),

      // ── FAB dengan animasi ──
      floatingActionButton: ScaleTransition(
        scale: _fabScaleAnim,
        child: FloatingActionButton.extended(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('Tambah'),
        ),
      ),
    );
  }

  // ── Search Field ──
  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      style: const TextStyle(color: Colors.white),
      cursorColor: Colors.white,
      decoration: const InputDecoration(
        hintText: 'Cari teknologi...',
        hintStyle: TextStyle(color: Colors.white54),
        border: InputBorder.none,
      ),
      onChanged: _onSearch,
    );
  }

  // ── Header Stats ──
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: Colors.deepPurple,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Row(
        children: [
          Expanded(
            child: _StatBox(
              label: 'Total',
              value: '${allItems.length}',
              icon: Icons.list_alt,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _StatBox(
              label: 'Ditemukan',
              value: '${_filteredItems.length}',
              icon: Icons.search,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _StatBox(
              label: 'Favorit',
              value: '3',
              icon: Icons.favorite_border,
            ),
          ),
        ],
      ),
    );
  }

  // ── Empty State ──
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'Tidak ditemukan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coba kata kunci lain',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}

// ─── ANIMATED ITEM CARD ───────────────────────────────────────────────────────
class _AnimatedItemCard extends StatefulWidget {
  final ItemData item;
  final int index;

  const _AnimatedItemCard({required this.item, required this.index});

  @override
  State<_AnimatedItemCard> createState() => _AnimatedItemCardState();
}

class _AnimatedItemCardState extends State<_AnimatedItemCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Delay berdasarkan index agar animasi berurutan
    Future.delayed(Duration(milliseconds: widget.index * 80), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: ItemCard(item: widget.item),
      ),
    );
  }
}

// ─── ITEM CARD ────────────────────────────────────────────────────────────────
class ItemCard extends StatelessWidget {
  final ItemData item;

  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navigasi ke halaman detail dengan Hero animation
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (_, animation, __) => DetailPage(item: item),
                transitionsBuilder: (_, animation, __, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position:
                          Tween<Offset>(
                            begin: const Offset(1.0, 0),
                            end: Offset.zero,
                          ).animate(
                            CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeInOut,
                            ),
                          ),
                      child: child,
                    ),
                  );
                },
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. AVATAR
                Hero(
                  tag: 'avatar-${item.title}',
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: item.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(item.icon, color: item.color, size: 30),
                  ),
                ),

                const SizedBox(width: 14),

                // 2. KONTEN — Expanded
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1C1C2E),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: item.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              item.tag,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: item.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item.description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9090A0),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // 3. ARROW
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F2F8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Color(0xFF9090A0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── HALAMAN DETAIL ───────────────────────────────────────────────────────────
class DetailPage extends StatefulWidget {
  final ItemData item;

  const DetailPage({super.key, required this.item});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: CustomScrollView(
        slivers: [
          // ── SliverAppBar dengan Hero ──
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: item.color,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(_isFavorite),
                    color: Colors.white,
                  ),
                ),
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
              ),
              IconButton(icon: const Icon(Icons.share), onPressed: () {}),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [item.color, item.color.withOpacity(0.7)],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    // Hero Avatar
                    Hero(
                      tag: 'avatar-${item.title}',
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Icon(item.icon, color: Colors.white, size: 44),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.tag,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Konten Detail ──
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Deskripsi
                      _buildSection(
                        title: 'Tentang',
                        child: Text(
                          item.detail,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF4A4A6A),
                            height: 1.6,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Skills
                      _buildSection(
                        title: 'Skills & Tools',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: item.skills
                              .map(
                                (s) => _SkillChip(label: s, color: item.color),
                              )
                              .toList(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Stats Row
                      _buildSection(
                        title: 'Statistik',
                        child: Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                label: 'Popularitas',
                                value: '92%',
                                icon: Icons.trending_up,
                                color: item.color,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _StatCard(
                                label: 'Kesulitan',
                                value: 'Medium',
                                icon: Icons.bar_chart,
                                color: item.color,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _StatCard(
                                label: 'Durasi',
                                value: '6 Bulan',
                                icon: Icons.schedule,
                                color: item.color,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Tombol Mulai Belajar
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: item.color,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.play_arrow),
                          label: const Text(
                            'Mulai Belajar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C1C2E),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

// ─── SKILL CHIP ───────────────────────────────────────────────────────────────
class _SkillChip extends StatelessWidget {
  final String label;
  final Color color;

  const _SkillChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

// ─── STAT CARD ────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Color(0xFF9090A0)),
          ),
        ],
      ),
    );
  }
}

// ─── STAT BOX (Header) ────────────────────────────────────────────────────────
class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatBox({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                label,
                style: const TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
