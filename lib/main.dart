import 'package:flutter/material.dart';

// 1. Modelo de datos para los sitios turísticos
class TurismoSite {
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final int initialStars;

  TurismoSite({
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    this.initialStars = 40,
  });
}

// 2. Datos simulados (5 Sitios)
final List<TurismoSite> sites = [
  TurismoSite(
    name: 'Oeschinen Lake',
    location: 'Kandersteg, Switzerland',
    description: 'El lago Oeschinen se encuentra a los pies de Blüemlisalp. '
        'Situado a 1.578 metros sobre el nivel del mar, es uno de los lagos alpinos más grandes. '
        'Ideal para caminatas y paseos en bote.',
    imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1000&auto=format&fit=crop',
    initialStars: 41,
  ),
  TurismoSite(
    name: 'Machu Picchu',
    location: 'Cusco, Perú',
    description: 'Una ciudadela inca situada en lo alto de los Andes. '
        'Conocida por sus sofisticados muros de piedra seca que fusionan enormes bloques sin el uso de mortero.',
    imageUrl: 'https://images.unsplash.com/photo-1526392060635-9d6019884377?q=80&w=1000&auto=format&fit=crop',
    initialStars: 50,
  ),
  TurismoSite(
    name: 'Torres del Paine',
    location: 'Patagonia, Chile',
    description: 'Parque Nacional conocido por sus altas montañas, icebergs de color azul brillante '
        'y pampas doradas que albergan fauna poco común como los guanacos.',
    imageUrl: 'https://images.unsplash.com/photo-1533228876829-65c94e7b5025?q=80&w=1000&auto=format&fit=crop',
    initialStars: 48,
  ),
  TurismoSite(
    name: 'Banff National Park',
    location: 'Alberta, Canadá',
    description: 'El parque nacional más antiguo de Canadá, con montañas rocosas, '
        'lagos color turquesa intenso como el Lago Louise y una gran variedad de vida silvestre.',
    imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1000&auto=format&fit=crop',
    initialStars: 45,
  ),
  TurismoSite(
    name: 'Monte Fuji',
    location: 'Honshu, Japón',
    description: 'El pico más alto de Japón, un volcán activo que entró en erupción por última vez en 1707. '
        'Es considerado una de las tres montañas sagradas de Japón.',
    imageUrl: 'https://images.unsplash.com/photo-1490806843957-31f4c9a91c65?q=80&w=1000&auto=format&fit=crop',
    initialStars: 47,
  ),
];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Turismo App',
      debugShowCheckedModeBanner: false,
      // TEMA VERDE MODERNO
      theme: ThemeData(
        useMaterial3: true, // Habilita Material 3 para diseño moderno
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green, // Color base verde
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ---------------------------------------------------------
// PANTALLA PRINCIPAL (LISTA)
// ---------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Destinos Naturales')),
      body: ListView.builder(
        itemCount: sites.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final site = sites[index];
          return Card(
            elevation: 4, // Sombra moderna
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.antiAlias, // Recorta la imagen a los bordes
            child: InkWell(
              onTap: () {
                // Navegar al detalle
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(site: site),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero animation para transición suave de imagen
                  Hero(
                    tag: site.name,
                    child: Image.network(
                      site.imageUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Loading builder para manejar la carga de red
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox(
                            height: 200,
                            child: Center(child: CircularProgressIndicator()));
                      },
                      errorBuilder: (context, error, stackTrace) => 
                        const SizedBox(height: 200, child: Center(child: Icon(Icons.broken_image))),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          site.name,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[900],
                              ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              site.location,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------
// PANTALLA DE DETALLE (Reutilizando tu estructura)
// ---------------------------------------------------------
class DetailPage extends StatelessWidget {
  final TurismoSite site;

  const DetailPage({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(site.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: site.name,
              child: ImageSection(imageUrl: site.imageUrl),
            ),
            TitleSection(
              name: site.name,
              location: site.location,
              initialStars: site.initialStars,
            ),
            const ButtonSection(),
            TextSection(description: site.description),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// WIDGETS AUXILIARES (Refactorizados)
// ---------------------------------------------------------

class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.initialStars,
  });

  final String name;
  final String location;
  final int initialStars;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          // Integración correcta del Widget de Favorito
          FavoriteWidget(initialCount: initialStars),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos el color primario del tema (Verde)
    final Color color = Theme.of(context).primaryColor; 
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'LLAMAR'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'RUTA'),
          ButtonWithText(color: color, icon: Icons.share, label: 'COMPARTIR'),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        description,
        softWrap: true,
        style: const TextStyle(fontSize: 16, height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    // Usamos NetworkImage para facilitar la prueba
    return Image.network(
      imageUrl,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => 
          Container(height: 240, color: Colors.grey[300], child: const Icon(Icons.error)),
    );
  }
}

// Widget de Favoritos con Estado
class FavoriteWidget extends StatefulWidget {
  final int initialCount;
  const FavoriteWidget({super.key, required this.initialCount});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  late int _favoriteCount;

  @override
  void initState() {
    super.initState();
    _favoriteCount = widget.initialCount;
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.centerRight,
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        SizedBox(
          width: 18,
          child: SizedBox(
            child: Text('$_favoriteCount'),
          ),
        ),
      ],
    );
  }
}