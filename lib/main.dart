import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(const DonguApp());
}

const Color paper = Color(0xFFF3F0E8);
const Color ink = Color(0xFF211F1B);
const Color muted = Color(0xFF777269);
const Color gold = Color(0xFFB7853D);
const Color line = Color(0xFFD9D3C7);

class DonguApp extends StatelessWidget {
  const DonguApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DÖNGÜ',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.light,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final item = settings.arguments as ArchiveItem;

          return MaterialPageRoute(
            builder: (context) => DetailPage(item: item),
          );
        }

        return null;
      },
    );
  }
}

class ArchiveItem {
  final int id;
  final String name;
  final String category;
  final String condition;
  final String source;
  final String story;
  final String image;

  const ArchiveItem({
    required this.id,
    required this.name,
    required this.category,
    required this.condition,
    required this.source,
    required this.story,
    required this.image,
  });

  factory ArchiveItem.fromJson(Map<String, dynamic> json) {
    return ArchiveItem(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      condition: json['condition'],
      source: json['source'],
      story: json['story'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'condition': condition,
      'source': source,
      'story': story,
      'image': image,
    };
  }
}

const String archiveJson = '''
[
  {
    "id": 1,
    "name": "Kehribar Kol Saati",
    "category": "Kişisel",
    "condition": "İyi durumda",
    "source": "Yetkili kurum arşivi",
    "story": "Zarif işçiliği ve kehribar renkli taşlarıyla geçmişten izler taşıyan bu saat, gerekli bekleme sürecinin ardından yeniden kullanıma açıldı.",
    "image": "assets/images/saat.png"
  },
  {
    "id": 2,
    "name": "Yol Görmüş Şemsiye",
    "category": "Kişisel",
    "condition": "Kullanım izleri var",
    "source": "Toplu ulaşım buluntu kaydı",
    "story": "Birçok yağmurlu güne eşlik ettiği belli olan bu şemsiye, onarılarak yeni sahibinin yolculuklarına katılmaya hazırlandı.",
    "image": "assets/images/şemsiye.png"
  },
  {
    "id": 3,
    "name": "Dijital Tansiyon Aleti",
    "category": "Sağlık",
    "condition": "Çalışır durumda",
    "source": "Kurum buluntu arşivi",
    "story": "Kutusu, taşıma çantası ve kullanım belgeleri bulunan cihaz kontrol edilerek yeniden kullanıma uygun hâle getirildi.",
    "image": "assets/images/tansiyon aleti.png"
  },
  {
    "id": 4,
    "name": "Vintage Hoparlör Takımı",
    "category": "Elektronik",
    "condition": "Bakım gerektiriyor",
    "source": "Depo tasfiye kaydı",
    "story": "Ahşap kasası ve dönem tasarımıyla dikkat çeken hoparlör takımı, ses ekipmanlarına meraklı yeni sahibini bekliyor.",
    "image": "assets/images/hoparlör.png"
  },
  {
    "id": 5,
    "name": "Pirinç Şamdan Seti",
    "category": "Ev & Yaşam",
    "condition": "İyi durumda",
    "source": "Kurum buluntu arşivi",
    "story": "Pirinç gövdesi ve mermer detaylarıyla klasik bir görünüme sahip olan set, temizlenerek yeniden kullanıma hazırlandı.",
    "image": "assets/images/şamdan.jpg"
  },
  {
    "id": 6,
    "name": "Yeşil Laptop Çantası",
    "category": "Kişisel",
    "condition": "Çok iyi durumda",
    "source": "Toplu ulaşım buluntu kaydı",
    "story": "Koruyucu iç yüzeyi ve sade yeşil tasarımıyla günlük kullanıma uygun olan çanta, yeni bir bilgisayara yuva arıyor.",
    "image": "assets/images/laptop çantası.png"
  },
  {
    "id": 7,
    "name": "Resimli Ukulele",
    "category": "Hobi",
    "condition": "Kullanılabilir durumda",
    "source": "Etkinlik alanı buluntu kaydı",
    "story": "Arkasındaki el çizimi illüstrasyonuyla tek örnek hâline gelen ukulele, yarım kalan melodisini tamamlayacak birini arıyor.",
    "image": "assets/images/ukulele.png"
  },
  {
    "id": 8,
    "name": "Mini Waffle Makinesi",
    "category": "Ev & Yaşam",
    "condition": "Çalışır durumda",
    "source": "Depo tasfiye kaydı",
    "story": "İki bölmeli yapısıyla aynı anda birden fazla waffle hazırlayabilen makine, kontrol ve temizlik işlemlerinden geçirildi.",
    "image": "assets/images/waffle makinesi.jpg"
  },
  {
    "id": 9,
    "name": "Eşini Arayan Tek Paten",
    "category": "Hobi",
    "condition": "Kullanım izleri var",
    "source": "Spor alanı buluntu kaydı",
    "story": "Birlikte yola çıktığı eşini geride bırakmış bu paten, yedek parça veya yaratıcı dönüşüm projeleri için yeni sahibini bekliyor.",
    "image": "assets/images/tekli paten.jpg"
  },
  {
    "id": 10,
    "name": "Samsung Galaxy S3 Mini",
    "category": "Elektronik",
    "condition": "Kontrol edilmeli",
    "source": "Toplu ulaşım buluntu kaydı",
    "story": "Bir dönemin simge telefonlarından olan cihaz, koleksiyonluk kullanım veya onarım projesi için yeniden döngüye katılıyor.",
    "image": "assets/images/samsung galaxy s3 mini.jpg"
  }
]
''';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<ArchiveItem> items;

  final List<String> categories = [
    'Tümü',
    'Kişisel',
    'Elektronik',
    'Ev & Yaşam',
    'Sağlık',
    'Hobi',
  ];

  String selectedCategory = 'Tümü';
  String searchText = '';

  @override
  void initState() {
    super.initState();

    final decoded = jsonDecode(archiveJson) as List;

    items = decoded
        .map(
          (item) => ArchiveItem.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  List<ArchiveItem> get filteredItems {
    return items.where((item) {
      final search = searchText.toLowerCase();

      final matchesSearch =
          item.name.toLowerCase().contains(search) ||
          item.category.toLowerCase().contains(search);

      final matchesCategory =
          selectedCategory == 'Tümü' ||
          item.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ArchiveNavigation(),
                          const SizedBox(height: 42),
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Her eşya yeniden\n',
                                  style: TextStyle(
                                    color: ink,
                                    fontFamily: 'DMSerifDisplay',
                                    fontSize: 42,
                                    height: 1.03,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.5,
                                  ),
                                ),
                                TextSpan(
                                  text: 'hayat bulur.',
                                  style: TextStyle(
                                    color: gold,
                                    fontFamily: 'DMSerifDisplay',
                                    fontSize: 42,
                                    height: 1.03,
                                    fontWeight: FontWeight.w700,
                                    fontStyle: FontStyle.italic,
                                    letterSpacing: -1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text(
                            'Sahibine ulaşılamayan eşyaları çöpe gitmekten kurtarıyor, yeniden kullanıma kazandırıyoruz.',
                            style: TextStyle(
                              color: muted,
                              fontSize: 15,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              FilledButton(
                                onPressed: () {},
                                style: FilledButton.styleFrom(
                                  backgroundColor: ink,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 19,
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                child: const Text(
                                  'Arşivi keşfet',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 18),
                              const Expanded(
                                child: Text(
                                  '10 eşya döngüde',
                                  style: TextStyle(
                                    color: muted,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 38),
                          const Divider(
                            color: line,
                            height: 1,
                          ),
                          const SizedBox(height: 22),
                          TextField(
                            onChanged: (value) {
                              setState(() {
                                searchText = value;
                              });
                            },
                            decoration: InputDecoration(
                              hintText: 'Arşivde ara',
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF9F7F1),
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                vertical: 17,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: line,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: ink,
                                  width: 1.4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 40,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: categories.length,
                              separatorBuilder: (_, __) {
                                return const SizedBox(width: 8);
                              },
                              itemBuilder: (context, index) {
                                final category = categories[index];
                                final selected =
                                    selectedCategory == category;

                                return ChoiceChip(
                                  label: Text(category),
                                  selected: selected,
                                  onSelected: (_) {
                                    setState(() {
                                      selectedCategory = category;
                                    });
                                  },
                                  backgroundColor:
                                      const Color(0xFFF9F7F1),
                                  selectedColor: ink,
                                  labelStyle: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : ink,
                                    fontSize: 13,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(20),
                                    side: const BorderSide(
                                      color: line,
                                    ),
                                  ),
                                  showCheckmark: false,
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              const Text(
                                'Döngüdeki eşyalar',
                                style: TextStyle(
                                  color: ink,
                                  fontFamily: 'DMSerifDisplay',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '${filteredItems.length} kayıt',
                                style: const TextStyle(
                                  color: muted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                        ],
                      ),
                    ),
                  ),
                  if (filteredItems.isEmpty)
                    const SliverFillRemaining(
                      child: Center(
                        child: Text(
                          'Aramana uygun eşya bulunamadı.',
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        18,
                        0,
                        18,
                        30,
                      ),
                      sliver: SliverLayoutBuilder(
                        builder: (context, constraints) {
                          int columnCount = 2;

                          if (constraints.crossAxisExtent >= 900) {
                            columnCount = 4;
                          } else if (
                              constraints.crossAxisExtent >= 650) {
                            columnCount = 3;
                          }

                          return SliverGrid(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final item = filteredItems[index];

                                return ArchiveCard(
                                  item: item,
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/detail',
                                      arguments: item,
                                    );
                                  },
                                );
                              },
                              childCount: filteredItems.length,
                            ),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columnCount,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.61,
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ArchiveNavigation extends StatelessWidget {
  const ArchiveNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.fromLTRB(16, 0, 7, 0),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF9F4),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: gold,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.autorenew_rounded,
              color: Colors.white,
              size: 17,
            ),
          ),
          const SizedBox(width: 9),
          const Text(
            'DÖNGÜ',
            style: TextStyle(
              color: ink,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
          const Spacer(),
          const Text(
            'ARŞİV',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(width: 9),
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: ink,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bookmark_border_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class ArchiveCard extends StatelessWidget {
  final ArchiveItem item;
  final VoidCallback onTap;

  const ArchiveCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  String get archiveNumber {
    return item.id.toString().padLeft(3, '0');
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFBF9F4),
      borderRadius: BorderRadius.circular(9),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: line),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Hero(
                  tag: 'item-${item.id}',
                  child: ArchiveImage(
                    imagePath: item.image,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  12,
                  12,
                  12,
                  13,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DÖNGÜ NO. $archiveNumber',
                      style: const TextStyle(
                        color: gold,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: ink,
                        fontFamily: 'DMSerifDisplay',
                        fontSize: 16,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDE5D5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.condition,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF765C37),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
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

class DetailPage extends StatefulWidget {
  final ArchiveItem item;

  const DetailPage({
    super.key,
    required this.item,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final archiveNumber =
        item.id.toString().padLeft(3, '0');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: paper,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'DÖNGÜ',
          style: TextStyle(
            color: ink,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
        children: [
          Text(
            'DÖNGÜ NO. $archiveNumber',
            style: const TextStyle(
              color: gold,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            item.name,
            style: const TextStyle(
              color: ink,
              fontFamily: 'DMSerifDisplay',
              fontSize: 38,
              height: 1.02,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 22),
          Hero(
            tag: 'item-${item.id}',
            child: AspectRatio(
              aspectRatio: 1,
              child: ArchiveImage(
                imagePath: item.image,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: const Color(0xFFFBF9F4),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: line),
            ),
            child: Column(
              children: [
                DetailRow(
                  label: 'KATEGORİ',
                  value: item.category,
                ),
                const Divider(
                  color: line,
                  height: 26,
                ),
                DetailRow(
                  label: 'DURUM',
                  value: item.condition,
                ),
                const Divider(
                  color: line,
                  height: 26,
                ),
                DetailRow(
                  label: 'KAYNAK',
                  value: item.source,
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Bu eşyanın hikâyesi',
            style: TextStyle(
              color: ink,
              fontFamily: 'DMSerifDisplay',
              fontSize: 23,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.story,
            style: const TextStyle(
              color: muted,
              fontSize: 15,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                isSelected = !isSelected;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isSelected
                        ? '${item.name} sahiplenme listene eklendi.'
                        : '${item.name} listenden çıkarıldı.',
                  ),
                ),
              );
            },
            icon: Icon(
              isSelected
                  ? Icons.check_rounded
                  : Icons.autorenew_rounded,
            ),
            label: Text(
              isSelected
                  ? 'Listeme eklendi'
                  : 'Yeni sahibi ol',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: ink,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 17,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 13),
          const Text(
            'Bağımsız bir öğrenci uygulaması konseptidir.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: muted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const DetailRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 82,
          child: Text(
            label,
            style: const TextStyle(
              color: gold,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class ArchiveImage extends StatelessWidget {
  final String imagePath;
  final BorderRadius borderRadius;

  const ArchiveImage({
    super.key,
    required this.imagePath,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix([
          0.96, 0.03, 0.01, 0, 2,
          0.02, 0.94, 0.04, 0, 2,
          0.01, 0.05, 0.90, 0, 1,
          0, 0, 0, 1, 0,
        ]),
        child: Image.asset(
          imagePath,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFFE4DED1),
              alignment: Alignment.center,
              child: const Icon(
                Icons.autorenew_rounded,
                color: gold,
                size: 52,
              ),
            );
          },
        ),
      ),
    );
  }
}