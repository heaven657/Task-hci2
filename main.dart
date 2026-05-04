import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

// ─── ENTRY POINT ───────────────────────────────────────────────────────────────
void main() {
  runApp(
    DevicePreview(
      enabled: true,
      defaultDevice: Devices.ios.iPhone13,
      builder: (context) => const LazaApp(),
    ),
  );
}

// ─── APP ───────────────────────────────────────────────────────────────────────
class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Laza',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8E6CEF)),
      ),
      home: const MainNavigator(),
    );
  }
}

// ─── MAIN NAVIGATOR ────────────────────────────────────────────────────────────
class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _current = 0;

  static const Color primary = Color(0xFF8E6CEF);
  static const Color grey    = Color(0xFF9E9E9E);

  final List<Widget> _screens = const [
    HomeScreen(),
    WishlistScreen(),
    NewPasswordScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: KeyedSubtree(
          key: ValueKey(_current),
          child: _screens[_current],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Home',
                  selected: _current == 0,
                  onTap: () => setState(() => _current = 0),
                ),
                _NavItem(
                  icon: Icons.favorite_outline,
                  activeIcon: Icons.favorite,
                  label: 'Wishlist',
                  selected: _current == 1,
                  onTap: () => setState(() => _current = 1),
                ),
                _NavItem(
                  icon: Icons.lock_outline,
                  activeIcon: Icons.lock,
                  label: 'Password',
                  selected: _current == 2,
                  onTap: () => setState(() => _current = 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  static const Color primary = Color(0xFF8E6CEF);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? primary.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? activeIcon : icon,
              color: selected ? primary : const Color(0xFF9E9E9E),
              size: 22,
            ),
            if (selected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SCREEN 1 — HOME
// ══════════════════════════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedBrand = 0;

  static const Color primary = Color(0xFF8E6CEF);
  static const Color grey    = Color(0xFF9E9E9E);
  static const Color dark    = Color(0xFF1A1A1A);

  final brands = ['Adidas', 'Nike', 'Fila', 'Puma', 'Reebok'];

  final List<Map<String, dynamic>> products = [
    {'name': 'Nike Air Max',   'price': '\$240', 'bg': Color(0xFFF5F0FF), 'fav': false},
    {'name': 'Adidas Boost',   'price': '\$180', 'bg': Color(0xFFE8F5E9), 'fav': true},
    {'name': 'Fila Disruptor', 'price': '\$120', 'bg': Color(0xFFFFF3E0), 'fav': false},
    {'name': 'Puma RS-X',      'price': '\$160', 'bg': Color(0xFFE3F2FD), 'fav': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.menu, color: dark),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        Stack(children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.shopping_bag_outlined, color: dark),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          Positioned(
                            right: 0, top: 0,
                            child: Container(
                              width: 8, height: 8,
                              decoration: const BoxDecoration(
                                color: primary, shape: BoxShape.circle),
                            ),
                          ),
                        ]),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Hello 👋',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: dark)),
                    const Text('Welcome to Laza.',
                        style: TextStyle(fontSize: 14, color: grey)),
                    const SizedBox(height: 20),
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(children: [
                        const SizedBox(width: 12),
                        const Icon(Icons.search, color: grey, size: 20),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search...',
                              hintStyle: TextStyle(color: grey, fontSize: 14),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.all(6),
                          width: 38, height: 38,
                          decoration: BoxDecoration(
                            color: primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.mic, color: Colors.white, size: 18),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Choose Brand',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: dark)),
                        TextButton(
                          onPressed: () {},
                          child: const Text('View All', style: TextStyle(color: primary, fontSize: 13)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: brands.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final sel = _selectedBrand == i;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedBrand = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: sel ? primary : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.07),
                            blurRadius: 8, offset: const Offset(0, 2),
                          )],
                        ),
                        child: Text(brands[i],
                            style: TextStyle(
                              color: sel ? Colors.white : dark,
                              fontWeight: FontWeight.w600, fontSize: 13,
                            )),
                      ),
                    );
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('New Arrival',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: dark)),
                    TextButton(
                      onPressed: () {},
                      child: const Text('View All', style: TextStyle(color: primary, fontSize: 13)),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildBuilderDelegate(
                  (_, i) => _ProductCard(
                    product: products[i],
                    onFavToggle: () => setState(() => products[i]['fav'] = !products[i]['fav']),
                  ),
                  childCount: products.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onFavToggle;
  const _ProductCard({required this.product, required this.onFavToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10, offset: const Offset(0, 4),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            Container(
              height: 150, width: double.infinity,
              decoration: BoxDecoration(
                color: product['bg'] as Color,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: const Icon(Icons.shopping_bag, size: 60, color: Color(0xFFBBBBBB)),
            ),
            Positioned(
              top: 8, right: 8,
              child: GestureDetector(
                onTap: onFavToggle,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6)],
                  ),
                  child: Icon(
                    product['fav'] ? Icons.favorite : Icons.favorite_outline,
                    color: product['fav'] ? Colors.red : const Color(0xFF9E9E9E),
                    size: 16,
                  ),
                ),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product['name'],
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(product['price'],
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF8E6CEF), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SCREEN 2 — WISHLIST
// ══════════════════════════════════════════════════════════════════════════════
class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  bool _editMode = false;

  static const Color primary = Color(0xFF8E6CEF);
  static const Color grey    = Color(0xFF9E9E9E);
  static const Color dark    = Color(0xFF1A1A1A);

  final List<Map<String, dynamic>> items = [
    {'name': 'Nike Air Max 270',   'price': '\$240', 'bg': Color(0xFFF5F0FF)},
    {'name': 'Adidas Ultra Boost', 'price': '\$180', 'bg': Color(0xFFE8F5E9)},
    {'name': 'Fila Disruptor II',  'price': '\$120', 'bg': Color(0xFFFFF3E0)},
    {'name': 'Puma RS-X³',         'price': '\$160', 'bg': Color(0xFFE3F2FD)},
    {'name': 'Nike React Vision',  'price': '\$199', 'bg': Color(0xFFFFEBEE)},
    {'name': 'Adidas Yeezy 350',   'price': '\$220', 'bg': Color(0xFFF3E5F5)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Wishlist',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: dark)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: dark),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(children: [
                    TextSpan(
                      text: '${items.length} Items',
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold, color: dark),
                    ),
                    const TextSpan(
                      text: '  in wishlist',
                      style: TextStyle(fontSize: 13, color: grey),
                    ),
                  ]),
                ),
                GestureDetector(
                  onTap: () => setState(() => _editMode = !_editMode),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: _editMode ? primary.withOpacity(0.1) : const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: _editMode ? primary : Colors.transparent),
                    ),
                    child: Text(
                      _editMode ? 'Done' : 'Edit',
                      style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600,
                        color: _editMode ? primary : dark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => _WishCard(
                product: items[i],
                editMode: _editMode,
                onRemove: () => setState(() => items.removeAt(i)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _WishCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final bool editMode;
  final VoidCallback onRemove;
  const _WishCard({required this.product, required this.editMode, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10, offset: const Offset(0, 4),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            Container(
              height: 140, width: double.infinity,
              decoration: BoxDecoration(
                color: product['bg'] as Color,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: const Icon(Icons.shopping_bag, size: 56, color: Color(0xFFBBBBBB)),
            ),
            Positioned(
              top: 8, right: 8,
              child: GestureDetector(
                onTap: editMode ? onRemove : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: editMode ? Colors.red : Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6)],
                  ),
                  child: Icon(
                    editMode ? Icons.close : Icons.favorite,
                    color: editMode ? Colors.white : Colors.red,
                    size: 16,
                  ),
                ),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product['name'],
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(product['price'],
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF8E6CEF), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SCREEN 3 — NEW PASSWORD
// ══════════════════════════════════════════════════════════════════════════════
class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _passCtrl    = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass    = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text('New Password',
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A))),
              const SizedBox(height: 40),
              _PasswordField(
                controller: _passCtrl,
                hint: 'Password',
                obscure: _obscurePass,
                onToggle: () => setState(() => _obscurePass = !_obscurePass),
              ),
              const SizedBox(height: 24),
              _PasswordField(
                controller: _confirmCtrl,
                hint: 'Confirm Password',
                obscure: _obscureConfirm,
                onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
              ),
              const SizedBox(height: 10),
              const Text(
                'Please write your new password.',
                style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8E6CEF), Color(0xFF7B61FF)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {},
                    child: const Center(
                      child: Text(
                        'Reset Password',
                        style: TextStyle(
                            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final VoidCallback onToggle;

  const _PasswordField({
    required this.controller,
    required this.hint,
    required this.obscure,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF8E6CEF)),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: const Color(0xFF9E9E9E),
            size: 20,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}
