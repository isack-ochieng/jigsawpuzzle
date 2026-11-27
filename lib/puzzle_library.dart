import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _ink = Color(0xFF1D3028);
const _forest = Color(0xFF24483C);
const _paper = Color(0xFFF6F3EC);
const _surface = Color(0xFFFFFEFB);
const _muted = Color(0xFF788078);
const _line = Color(0xFFE7E3D9);
const _lime = Color(0xFFD9ED9A);

class PuzzleArtwork {
  const PuzzleArtwork({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.assetPath,
    required this.category,
  });

  final String id;
  final String title;
  final String subtitle;
  final String assetPath;
  final String category;
}

const puzzleArtworks = <PuzzleArtwork>[
  PuzzleArtwork(
    id: 'alpine-dunes',
    title: 'Alpine Dunes',
    subtitle: 'A wide horizon of shifting land',
    assetPath: 'assets/puzzles/alpine-dunes.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'lake-louise',
    title: 'Lake Louise',
    subtitle: 'Glacial water beneath the peaks',
    assetPath: 'assets/puzzles/lake-louise.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'lake-tekapo',
    title: 'Lake Tekapo',
    subtitle: 'A quiet evening in the Southern Alps',
    assetPath: 'assets/puzzles/lake-tekapo.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'alpine-mist',
    title: 'Alpine Mist',
    subtitle: 'Mountains, forest and open sky',
    assetPath: 'assets/puzzles/alpine-mist.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'foggy-forest',
    title: 'Foggy Forest',
    subtitle: 'A quiet woodland wrapped in mist',
    assetPath: 'assets/puzzles/foggy-forest.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'tropical-shore',
    title: 'Tropical Shore',
    subtitle: 'Turquoise water at the edge of paradise',
    assetPath: 'assets/puzzles/tropical-shore.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'forest-waterfall',
    title: 'Forest Waterfall',
    subtitle: 'Water moving through the rainforest',
    assetPath: 'assets/puzzles/forest-waterfall.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'desert-dunes',
    title: 'Desert Dunes',
    subtitle: 'Wind-shaped sands and wide skies',
    assetPath: 'assets/puzzles/desert-dunes.jpg',
    category: 'Landscapes',
  ),
  PuzzleArtwork(
    id: 'forest-deer',
    title: 'Forest Deer',
    subtitle: 'A quiet encounter in the woods',
    assetPath: 'assets/puzzles/forest-deer.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'amboseli-elephants',
    title: 'Amboseli Elephants',
    subtitle: 'A herd beneath the Kenyan sky',
    assetPath: 'assets/puzzles/amboseli-elephants.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'mara-lion',
    title: 'Mara Lion',
    subtitle: 'A resting king in the tall grass',
    assetPath: 'assets/puzzles/mara-lion.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'amboseli-giraffe',
    title: 'Amboseli Giraffe',
    subtitle: 'A gentle giant on the savanna',
    assetPath: 'assets/puzzles/amboseli-giraffe.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'mara-zebra',
    title: 'Mara Zebra',
    subtitle: 'Stripes across the open plains',
    assetPath: 'assets/puzzles/mara-zebra.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'sea-turtle',
    title: 'Sea Turtle',
    subtitle: 'A graceful traveller beneath the waves',
    assetPath: 'assets/puzzles/sea-turtle.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'reef-dolphins',
    title: 'Reef Dolphins',
    subtitle: 'Life in the clear blue sea',
    assetPath: 'assets/puzzles/reef-dolphins.jpg',
    category: 'Wildlife',
  ),
  PuzzleArtwork(
    id: 'mara-lion-field',
    title: 'Mara Lion Field',
    subtitle: 'A powerful presence on the plains',
    assetPath: 'assets/puzzles/mara-lion-field.jpg',
    category: 'Wildlife',
  ),
];

Future<Uint8List> loadPuzzleArtwork(PuzzleArtwork artwork) async {
  final data = await rootBundle.load(artwork.assetPath);
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}

class PuzzleLibrarySheet extends StatefulWidget {
  const PuzzleLibrarySheet({super.key, required this.onSelected});

  final ValueChanged<PuzzleArtwork> onSelected;

  @override
  State<PuzzleLibrarySheet> createState() => _PuzzleLibrarySheetState();
}

class _PuzzleLibrarySheetState extends State<PuzzleLibrarySheet> {
  String _selectedCategory = 'All';

  List<PuzzleArtwork> get _visibleArtworks {
    if (_selectedCategory == 'All') return puzzleArtworks;
    return puzzleArtworks
        .where((artwork) => artwork.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleArtworks;

    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.90,
        minChildSize: 0.62,
        maxChildSize: 0.96,
        builder: (context, scrollController) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDAD8CF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Choose your picture',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 25,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.8,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'A little world to get lost in.',
                            style: TextStyle(
                              color: _muted,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: _lime.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        '16 PHOTOS',
                        style: TextStyle(
                          color: _forest,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.9,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 19),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _categoryChip('All', puzzleArtworks.length),
                      const SizedBox(width: 8),
                      _categoryChip(
                        'Landscapes',
                        puzzleArtworks
                            .where((artwork) =>
                                artwork.category == 'Landscapes')
                            .length,
                      ),
                      const SizedBox(width: 8),
                      _categoryChip(
                        'Wildlife',
                        puzzleArtworks
                            .where((artwork) =>
                                artwork.category == 'Wildlife')
                            .length,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: visible.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 13,
                      crossAxisSpacing: 13,
                      childAspectRatio: 1.02,
                    ),
                    itemBuilder: (context, index) {
                      final artwork = visible[index];
                      return _PuzzleArtworkCard(
                        artwork: artwork,
                        onTap: () => widget.onSelected(artwork),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _categoryChip(String category, int count) {
    final selected = _selectedCategory == category;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _selectedCategory = category),
      showCheckmark: false,
      backgroundColor: _surface,
      selectedColor: _forest,
      side: BorderSide(color: selected ? _forest : _line),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(category),
          const SizedBox(width: 6),
          Text(
            count.toString(),
            style: TextStyle(
              color: selected ? _lime : _muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      labelStyle: TextStyle(
        color: selected ? Colors.white : _ink,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
    );
  }
}

class _PuzzleArtworkCard extends StatelessWidget {
  const _PuzzleArtworkCard({
    required this.artwork,
    required this.onTap,
  });

  final PuzzleArtwork artwork;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _surface,
      borderRadius: BorderRadius.circular(19),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              artwork.assetPath,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              errorBuilder: (context, error, stackTrace) {
                return const ColoredBox(
                  color: Color(0xFFE9EDE4),
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: _muted,
                      size: 28,
                    ),
                  ),
                );
              },
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.05),
                    Colors.black.withValues(alpha: 0.70),
                  ],
                  stops: const [0.38, 0.58, 1],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 11,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    artwork.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.2,
                      shadows: [
                        Shadow(
                          color: Colors.black38,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    artwork.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.32),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  artwork.category == 'Wildlife' ? 'WILDLIFE' : 'NATURE',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
