import 'package:flutter/material.dart';

void main() {
  runApp(const AgricultureApp());
}

class AgricultureApp extends StatelessWidget {
  const AgricultureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agriculture',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF1F8F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E7D32),
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ================= HOME PAGE =================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agriculture'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: const [
            OptionCard(
              title: 'Vegetables',
              icon: Icons.eco,
              assetPath: 'assets/images/vegetables.jpg',
            ),
            OptionCard(
              title: 'Meat & Fish',
              icon: Icons.set_meal,
              assetPath: 'assets/images/meat.jpg',
            ),
            OptionCard(
              title: 'Fruits',
              icon: Icons.apple,
              assetPath: 'assets/images/fruits.jpg',
            ),
            OptionCard(
              title: 'Crops',
              icon: Icons.grass,
              assetPath: 'assets/images/crops.jpg',
            ),
            OptionCard(
              title: 'Spices',
              icon: Icons.spa,
              assetPath: 'assets/images/spices.jpg',
            ),
            OptionCard(
              title: 'Dairy',
              icon: Icons.local_drink,
              assetPath: 'assets/images/dairy.jpg',
            ),
          ],
        ),
      ),
    );
  }
}

class OptionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String assetPath;

  const OptionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (title == 'Vegetables') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VegetablesPage()),
          );
        }
        if (title == 'Meat & Fish') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MeatPage()),
          );
        }
        if (title == 'Fruits') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FruitsPage()),
          );
        }
        if (title == 'Crops') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CropsPage()),
          );
        }
        if (title == 'Spices') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SpicesPage()),
          );
        }
        if (title == 'Dairy') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DairyPage()),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(assetPath, fit: BoxFit.cover),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black54, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: Row(
                  children: [
                    Icon(icon, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= VEGETABLES PAGE =================

class VegetablesPage extends StatelessWidget {
  const VegetablesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vegetables = [
      VegetableItem('Gourd', 'assets/images/gourd.jpg', """
What it is:
Gourd is a group of vegetables including bottle gourd, ridge gourd, and ash gourd. They are low in calories and have high water content. They are commonly used in soups, curries, and juices.
How we get it:
Gourds grow on vines supported by trellises. They are harvested when they reach the proper size and are still tender. After harvesting, they are cleaned and sold fresh.
Why it is beneficial:
Gourd helps in weight management because it is low in calories. It improves digestion and cools the body. It also supports kidney function and hydration.
Nutrition:
Gourds contain Vitamin C, folate, potassium, and fiber. They are high in water content and low in fat
"""),
      VegetableItem('Tomato', 'assets/images/tomato.jpg', """What it is:
Tomato is a fruit often used as a vegetable in cooking. It is juicy, tangy, and commonly eaten raw or cooked in many dishes.
How we get it:
Tomatoes grow on bushes or vines. They are harvested when ripe (red) and are sold fresh or processed into sauces, pastes, and canned products.
Why it is beneficial:
Tomatoes are rich in lycopene, Vitamin C, and potassium. They support heart health and have antioxidant properties.
Nutrition:
Tomatoes provide Vitamin C, potassium, folate, and Vitamin K.
"""),
      VegetableItem(
        'Turnip',
        'assets/images/turnip.jpg',
        """Good for digestion.""",
      ),
      VegetableItem(
        'Cauliflower',
        'assets/images/cauliflower.jpg',
        'Low calorie & nutritious.',
      ),
      VegetableItem(
        'Carrots',
        'assets/images/carrots.jpg',
        'Improves eyesight.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Vegetables')),
      body: ListView.builder(
        itemCount: vegetables.length,
        itemBuilder: (context, index) {
          final veg = vegetables[index];
          return ListTile(
            leading: Image.asset(
              veg.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(veg.name),
            subtitle: Text(
              veg.description.length > 80
                  ? '${veg.description.substring(0, 80)}...'
                  : veg.description,
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VegetableDetailPage(vegetable: veg),
              ),
            ),
          );
        },
      ),
    );
  }
}

class VegetableItem {
  final String name, image, description;
  VegetableItem(this.name, this.image, this.description);
}

class VegetableDetailPage extends StatelessWidget {
  final VegetableItem vegetable;
  const VegetableDetailPage({super.key, required this.vegetable});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vegetable.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              vegetable.image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                vegetable.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= MEAT PAGE =================

class MeatPage extends StatelessWidget {
  const MeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final meats = [
      MeatItem(
        'Ruhi Fish',
        'assets/images/ruhi.jpg',
        'Protein-rich freshwater fish.',
      ),
      MeatItem(
        'Hilsa Fish',
        'assets/images/hilsa.jpg',
        'Famous for rich flavor.',
      ),
      MeatItem('Carp Fish', 'assets/images/carp.jpg', 'Nutritious fish.'),
      MeatItem('Beef', 'assets/images/beef.jpg', 'High quality meat.'),
      MeatItem('Mutton', 'assets/images/mutton.jpg', 'Tender sheep meat.'),
      MeatItem('Goat Meat', 'assets/images/goat.jpg', 'Goat meat.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Meat & Fish')),
      body: ListView.builder(
        itemCount: meats.length,
        itemBuilder: (context, index) {
          final meat = meats[index];
          return ListTile(
            leading: Image.asset(
              meat.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(meat.name),
            subtitle: Text(meat.description),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MeatDetailPage(meat: meat)),
            ),
          );
        },
      ),
    );
  }
}

class MeatItem {
  final String name, image, description;
  MeatItem(this.name, this.image, this.description);
}

class MeatDetailPage extends StatelessWidget {
  final MeatItem meat;
  const MeatDetailPage({super.key, required this.meat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meat.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(meat.image, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                meat.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= FRUITS PAGE =================

class FruitsPage extends StatelessWidget {
  const FruitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fruits = [
      FruitItem('Banana', 'assets/images/banana.jpg', 'Rich in potassium.'),
      FruitItem('Mango', 'assets/images/mango.jpg', 'Sweet tropical fruit.'),
      FruitItem(
        'Dragon Fruit',
        'assets/images/dragonfruit.jpg',
        'Rich in antioxidants.',
      ),
      FruitItem('Pineapple', 'assets/images/pineapple.jpg', 'Boosts immunity.'),
      FruitItem(
        'Jackfruit',
        'assets/images/jackfruit.jpg',
        'Nutritious tropical fruit.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Fruits')),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          final fruit = fruits[index];
          return ListTile(
            leading: Image.asset(
              fruit.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(fruit.name),
            subtitle: Text(fruit.description),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FruitDetailPage(fruit: fruit)),
            ),
          );
        },
      ),
    );
  }
}

class FruitItem {
  final String name, image, description;
  FruitItem(this.name, this.image, this.description);
}

class FruitDetailPage extends StatelessWidget {
  final FruitItem fruit;
  const FruitDetailPage({super.key, required this.fruit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(fruit.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(fruit.image, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                fruit.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CROPS PAGE =================

class CropsPage extends StatelessWidget {
  const CropsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final crops = [
      CropItem('Wheat', 'assets/images/wheat.jpg', 'Used for bread & flour.'),
      CropItem('Rice', 'assets/images/rice.jpg', 'Staple food worldwide.'),
      CropItem('Corn', 'assets/images/corn.jpg', 'Used in many foods.'),
      CropItem('Soybeans', 'assets/images/soybeans.jpg', 'Rich in protein.'),
      CropItem('Potatoes', 'assets/images/potatoes.jpg', 'Versatile crop.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Crops')),
      body: ListView.builder(
        itemCount: crops.length,
        itemBuilder: (context, index) {
          final crop = crops[index];
          return ListTile(
            leading: Image.asset(
              crop.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(crop.name),
            subtitle: Text(crop.description),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CropDetailPage(crop: crop)),
            ),
          );
        },
      ),
    );
  }
}

class CropItem {
  final String name, image, description;
  CropItem(this.name, this.image, this.description);
}

class CropDetailPage extends StatelessWidget {
  final CropItem crop;
  const CropDetailPage({super.key, required this.crop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(crop.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(crop.image, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                crop.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SPICES PAGE =================

class SpicesPage extends StatelessWidget {
  const SpicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spices = [
      SpiceItem(
        'Cinnamon',
        'assets/images/cinnamon.jpg',
        'Fragrant spice for sweet & savory dishes.',
      ),
      SpiceItem(
        'Turmeric',
        'assets/images/turmeric.jpg',
        'Bright yellow spice rich in antioxidants.',
      ),
      SpiceItem(
        'Cloves',
        'assets/images/cloves.jpg',
        'Strong aromatic spice used in curries.',
      ),
      SpiceItem(
        'Cardamom',
        'assets/images/cardamom.jpg',
        'Popular in tea & desserts.',
      ),
      SpiceItem(
        'Black Pepper',
        'assets/images/blackpepper.jpg',
        'Adds spice & flavor to foods.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Spices')),
      body: ListView.builder(
        itemCount: spices.length,
        itemBuilder: (context, index) {
          final spice = spices[index];
          return ListTile(
            leading: Image.asset(
              spice.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(spice.name),
            subtitle: Text(spice.description),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SpiceDetailPage(spice: spice)),
            ),
          );
        },
      ),
    );
  }
}

class SpiceItem {
  final String name, image, description;
  SpiceItem(this.name, this.image, this.description);
}

class SpiceDetailPage extends StatelessWidget {
  final SpiceItem spice;
  const SpiceDetailPage({super.key, required this.spice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(spice.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(spice.image, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                spice.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= DAIRY PAGE =================

class DairyPage extends StatelessWidget {
  const DairyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dairy = [
      DairyItem('Egg', 'assets/images/egg.jpg', 'Eggs are high in protein.'),
      DairyItem('Milk', 'assets/images/milk.jpg', 'Milk supports bone health.'),
      DairyItem(
        'Yoghurt',
        'assets/images/yoghurt.jpg',
        'Contains probiotics good for digestion.',
      ),
      DairyItem(
        'Curd',
        'assets/images/curd.jpg',
        'Curd is a fermented dairy product.',
      ),
      DairyItem(
        'Butter',
        'assets/images/butter.jpg',
        'Butter is made from milk fat.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Dairy')),
      body: ListView.builder(
        itemCount: dairy.length,
        itemBuilder: (context, index) {
          final item = dairy[index];
          return ListTile(
            leading: Image.asset(
              item.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(item.name),
            subtitle: Text(item.description),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DairyDetailPage(dairyItem: item),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DairyItem {
  final String name, image, description;
  DairyItem(this.name, this.image, this.description);
}

class DairyDetailPage extends StatelessWidget {
  final DairyItem dairyItem;
  const DairyDetailPage({super.key, required this.dairyItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dairyItem.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              dairyItem.image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                dairyItem.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
