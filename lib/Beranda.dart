  import 'from_button/all.dart';
  import 'from_keranjang/keranjang.dart';
  import 'catagory_hewan/semua_hewan.dart';
  import 'from_login/login_daftar.dart';
  import 'from_save/simpan.dart';
  import 'package:flutter/material.dart';

  void main() {
  runApp(const MyApp());
}
  class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
  return const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: CategoryScreen(),
);
  }
}
  class CategoryScreen extends StatefulWidget {
  final bool showWelcome;
  final bool isLoggedIn;
  const CategoryScreen({
  super.key,
  this.showWelcome = false,
  this.isLoggedIn = false,
}
  );
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}
  class _CategoryScreenState extends State<CategoryScreen> {
  late bool isLoggedIn;
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> allCategories = const [
  {'name': 'Semua', 'icon': Icons.grid_view},
  {'name': 'Serangga', 'image': 'assets/serangga.png'},
  {'name': 'Ular', 'image': 'assets/ular.png'},
  {'name': 'Gecko', 'image': 'assets/gecko.png'},
  {'name': 'Kadal', 'image': 'assets/kadal.png'},
];
  List<Map<String, dynamic>> filteredCategories = [];
  @override
  void initState() {
  super.initState();
  isLoggedIn = widget.isLoggedIn;
  filteredCategories = allCategories;
  if (widget.showWelcome) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text("Selamat datang dan selamat berbelanja 🎉"),
  backgroundColor: Colors.green,
),
  );
    }
    );
  }
}
  @override
  void dispose() {
  _searchController.dispose();
  super.dispose();
}
  void _filterCategories(String query) {
  setState(() {
  filteredCategories = allCategories
  .where((category) =>
  category['name'].toLowerCase().contains(query.toLowerCase()))
  .toList();
}
  );
}
  void _handleLogout() {
  Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(
  builder: (_) => const CategoryScreen(
  showWelcome: false,
  isLoggedIn: false,
),
  ),
  (route) => false,
);
  }
  @override
  Widget build(BuildContext context) {
  const primaryColor = Color(0xFF6B2424);
  return SafeArea(
  child: Scaffold(
  backgroundColor: const Color.fromARGB(255, 224, 224, 224),
  drawer: _buildDrawer(
  context,
primaryColor,
  isLoggedIn,
  _handleLogout,
),
  appBar: AppBar(
  backgroundColor: primaryColor,
  toolbarHeight: 70,
  automaticallyImplyLeading: false,
  titleSpacing: 15,
  title: Row(
  children: [
  const Text(
  "PythonMen",
  style: TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.w900,
  color: Colors.white,
  fontStyle: FontStyle.italic,
),
  ),
  const SizedBox(width: 15),
  Expanded(
  child: Container(
  height: 38,
  decoration: BoxDecoration(
  color: Colors.black.withOpacity(0.8),
  borderRadius: BorderRadius.circular(25),
),
  child: TextField(
  controller: _searchController,
  onChanged: _filterCategories,
  style: const TextStyle(color: Colors.white, fontSize: 14),
  decoration: InputDecoration(
  hintText: 'Search...',
  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
  border: InputBorder.none,
  suffixIcon: _searchController.text.isNotEmpty
  ? IconButton(
  icon: const Icon(Icons.close, color: Colors.grey),
  onPressed: () {
  _searchController.clear();
  _filterCategories('');
},
  )
  : const Icon(Icons.search, color: Colors.grey),
  contentPadding: const EdgeInsets.symmetric(
  horizontal: 15, vertical: 10),
),
  ),
    ),
    ),
  ],
),
  actions: [
  IconButton(
  icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) =>
  const BlankPage(title: "Keranjang")),
);
  },
),
  Builder(
  builder: (context) => IconButton(
  icon: const Icon(Icons.menu, color: Colors.white),
  onPressed: () => Scaffold.of(context).openDrawer(),
),
  ),
  ],
),
  body: SingleChildScrollView(
  child: Column(
  children: [
  Padding(
  padding: const EdgeInsets.all(16),
  child: _buildCategoryGrid(filteredCategories),
),
  _buildFooterSection(context, primaryColor),
],
  ),
    ),
    ),
  );
}  
  Widget _buildCategoryGrid(List<Map<String, dynamic>> displayList) {
  if (displayList.isEmpty) {
  return const Center(
  child: Padding(
  padding: EdgeInsets.all(20.0),
  child: Text("Kategori tidak ditemukan"),
),
  );
}
  return GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
  childAspectRatio: 2.5,
  crossAxisSpacing: 10,
  mainAxisSpacing: 10,
),
  itemCount: displayList.length,
  itemBuilder: (context, index) {
  final category = displayList[index];
  return InkWell(
  borderRadius: BorderRadius.circular(8),
  splashColor: Colors.brown.withOpacity(0.2),
  onTap: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) =>
  ProdukHewanPage(kategori: category['name']),
),
  );
},
  child: Container(
  padding: const EdgeInsets.symmetric(horizontal: 10),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(8),
),
  child: Row(
  children: [
  category.containsKey('image')
  ? Image.asset(category['image'], width: 30, height: 30)
  : Icon(category['icon'], color: Colors.black87),
  const SizedBox(width: 12),
  Text(
  category['name'],
  style: const TextStyle(fontWeight: FontWeight.bold),
),
  ],
    ),
      ),
      );
    },
  );
}
  Widget _buildFooterSection(BuildContext context, Color color) {
  return Container(
  width: double.infinity,
  color: color,
  padding: const EdgeInsets.all(24),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  const Text(
  "PythonMen",
  style: TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: Colors.white,
  fontStyle: FontStyle.italic,
),
  ),
  const SizedBox(height: 25),
  _buildContactItem(Icons.phone_android, "+620000000000"),
  _buildContactItem(Icons.email, "pythonmen@gmail.com"),
  _buildContactItem(Icons.calendar_month, "Tutup apabila kiamat"),
  _buildContactItem(Icons.location_on,
  "Jl. Agus hitam No.1\nINDONESIA - BANJARMASIN"),
  const SizedBox(height: 30),
  const Text(
  "Our Policies",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Colors.white,
),
  ),
  const Divider(color: Colors.white38),
  InkWell(
  onTap: () => Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const PenarikanScreen()),
),
  child: _buildBulletPoint("Penarikan"),
 ),
  InkWell(
  onTap: () => Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => const SyaratDanKetentuan(),
),
  ),
  child: _buildBulletPoint("Syarat dan Ketentuan"),
),
  const SizedBox(height: 20),
  const Text(
  "Customer Services",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Colors.white,
),
  ),
  const Divider(color: Colors.white38),
  InkWell(
  onTap: () => Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const FAQScreen()),
),
  child: _buildBulletPoint("FAQ"),
),
  const SizedBox(height: 30),
],
  ),
  );
}
  Widget _buildDrawer(
  BuildContext context, Color color, bool isLoggedIn, VoidCallback onLogout) {
  return Drawer(
  child: Column(
  children: [
  Container(
  padding:
  const EdgeInsets.only(top: 50, bottom: 20, left: 16, right: 8),
  color: color,
  child: Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
  const Text(
  "PYTHONMEN",
  style: TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontSize: 20,
  fontStyle: FontStyle.italic,
),
  ),
  IconButton(
  icon: const Icon(Icons.close, color: Colors.white),
  onPressed: () => Navigator.pop(context),
),
  ],
  ),
),
  if (!isLoggedIn) ...[
  Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
  children: [
  OutlinedButton(
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (_) =>
  const AuthPage(title: "Login", isLogin: true),
),
  );
},
  child: const Text("Login"),
),
  const SizedBox(height: 10),
  ElevatedButton(
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (_) =>
  const AuthPage(title: "Daftar", isLogin: false),
),
  );
},
  child: const Text("Daftar"),
),
  ],
    ),
  ),
],
  Expanded(
  child: ListView(
  padding: EdgeInsets.zero,
  children: [
  _buildDrawerItem(Icons.home, "Home", () {
  Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(
  builder: (_) => CategoryScreen(
  showWelcome: false,
  isLoggedIn: isLoggedIn,
),
  ),
  (route) => false,
);
  }
),
  _buildDrawerItem(Icons.bookmark_border, "Simpan", () {
  Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const SimpanPage()),
);
  }
    ),
    ],
  ),
),
  if (isLoggedIn)
  Padding(
  padding: const EdgeInsets.all(16),
  child: ListTile(
  leading: const Icon(Icons.logout, color: Colors.red),
  title: const Text("Logout", style: TextStyle(color: Colors.red)),
  onTap: onLogout,
),
  ),
    ],
    ),
  );
}
  Widget _buildContactItem(IconData icon, String text) {
  return Padding(
  padding: const EdgeInsets.only(bottom: 15),
  child: Row(
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
  CircleAvatar(
  backgroundColor: Colors.white,
  radius: 18,
  child: Icon(icon, color: const Color(0xFF4A2C2C), size: 18),
),
  const SizedBox(width: 15),
  Expanded(
  child: Text(
  text,
  style: const TextStyle(color: Colors.white, fontSize: 15),
),
  ),
    ],
    ),
 );
}
  Widget _buildBulletPoint(String text) {
  return Padding(
  padding: const EdgeInsets.symmetric(vertical: 4),
  child: Row(
  children: [
  const Icon(Icons.circle, size: 6, color: Colors.white),
  const SizedBox(width: 10),
  Text(text, style: const TextStyle(color: Colors.white)),
],
  ),
  );
}
  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
  return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
}
  }
