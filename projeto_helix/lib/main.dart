import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/concepts_screen.dart';
import 'screens/videos_screen.dart';
import 'screens/sites_screen.dart';
import 'screens/flashcard_screen.dart';
import 'screens/flashcards_screen.dart';
import 'screens/alterations_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/content_pages.dart';
import 'widgets/helix_ui.dart';

void main() => runApp(const HelixApp());

/// Inspect each frame without adding navigation to the prototype:
/// flutter run --dart-define=HELIX_SCREEN=home
const previewScreen = String.fromEnvironment(
  'HELIX_SCREEN',
  defaultValue: 'welcome',
);

const helixScreens = <String, Widget>{
  'welcome': WelcomeScreen(),
  'register': RegisterScreen(),
  'login': LoginScreen(),
  'home': HomeScreen(),
  'profile': ProfileScreen(),
  'concepts': ConceptsScreen(),
  'videos': VideosScreen(),
  'sites': SitesScreen(),
  'flashcard': FlashcardScreen(),
  'flashcards': FlashcardsScreen(),
  'alterations': AlterationsScreen(),
  'detail': DetailScreen(),
};

class HelixApp extends StatelessWidget {
  const HelixApp({super.key, this.screen = previewScreen});

  final String screen;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Helix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: HelixColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: HelixColors.darkBlue,
          surface: HelixColors.cream,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => helixScreens[screen] ?? const WelcomeScreen(),
        for (final entry in helixScreens.entries)
          '/${entry.key}': (_) => entry.value,
        for (final name in [
          'search',
          'notifications',
          'reset-password',
          'google-auth',
          'apple-auth',
          'manage-profile',
          'security',
          'about',
        ])
          '/$name': (_) => UtilityScreen(page: name),
      },
    );
  }
}

class SearchContentScreen extends StatefulWidget {
  const SearchContentScreen({super.key});
  @override
  State<SearchContentScreen> createState() => _SearchContentScreenState();
}

class _SearchContentScreenState extends State<SearchContentScreen> {
  final _controller = TextEditingController();
  final _items = [
    for (final topic in helixTopics)
      (
        topic.title,
        topic.body,
        topic.section == 'Conceitos' ? 'concepts' : 'alterations',
      ),
    ('Cartões de estudo', 'flashcards cartões estudo', 'flashcards'),
    ('Vídeos', 'recursos extras vídeos', 'videos'),
    ('Sites', 'recursos extras sites links', 'sites'),
  ];
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _controller.text.trim().toLowerCase();
    final results = _items
        .where(
          (item) =>
              q.isEmpty || '${item.$1} ${item.$2}'.toLowerCase().contains(q),
        )
        .toList();
    return HelixCanvas(
      height: 800,
      children: [
        const Positioned(
          left: 0,
          top: 0,
          width: 283,
          height: 142,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: HelixColors.darkBlue,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
            ),
          ),
        ),
        const Positioned(
          left: 10,
          top: 15,
          child: HelixBackButton(color: HelixColors.cream),
        ),
        const Positioned(
          left: 42,
          top: 38,
          width: 215,
          child: HelixText(
            'Pesquisar conteúdos',
            size: 21,
            color: HelixColors.cream,
            align: TextAlign.center,
          ),
        ),
        Positioned(
          left: 16,
          top: 102,
          width: 251,
          height: 48,
          child: TextField(
            controller: _controller,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: HelixColors.cream,
            ),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon: const Icon(
                Icons.search,
                color: HelixColors.cream,
                size: 20,
              ),
              suffixIcon: _controller.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: HelixColors.cream,
                        size: 18,
                      ),
                      onPressed: () {
                        _controller.clear();
                        setState(() {});
                      },
                    ),
              hintText: 'Buscar conceitos e síndromes',
              hintStyle: TextStyle(
                color: HelixColors.cream.withValues(alpha: .8),
              ),
              filled: true,
              fillColor: HelixColors.blue,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Positioned(
          left: 16,
          top: 166,
          width: 251,
          height: 610,
          child: results.isEmpty
              ? const Center(
                  child: HelixText(
                    'Nenhum conteúdo encontrado.',
                    size: 13,
                    display: false,
                    align: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  primary: false,
                  padding: const EdgeInsets.only(bottom: 12),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final item = results[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: HelixColors.mediumBlue,
                        borderRadius: BorderRadius.circular(15),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            final matches = helixTopics.where(
                              (topic) => topic.title == item.$1,
                            );
                            if (matches.isNotEmpty) {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      TopicDetailScreen(topic: matches.first),
                                ),
                              );
                            } else {
                              HelixNav.go(context, item.$3);
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      HelixText(
                                        item.$1,
                                        size: 15,
                                        color: HelixColors.cream,
                                      ),
                                      const SizedBox(height: 4),
                                      HelixText(
                                        item.$2,
                                        size: 9,
                                        display: false,
                                        color: HelixColors.cream,
                                        height: 1.25,
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  color: HelixColors.cream,
                                ),
                              ],
                            ),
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

class UtilityScreen extends StatelessWidget {
  const UtilityScreen({super.key, required this.page});
  final String page;
  @override
  Widget build(BuildContext context) {
    if (page == 'search') return const SearchContentScreen();
    final titles = {
      'search': 'Pesquisar',
      'notifications': 'Notificações',
      'reset-password': 'Recuperar senha',
      'google-auth': 'Entrar com Google',
      'apple-auth': 'Entrar com Apple',
      'manage-profile': 'Gerenciar perfil',
      'security': 'Senha e segurança',
      'about': 'Sobre nós',
    };
    return Scaffold(
      backgroundColor: HelixColors.cream,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(titles[page] ?? page),
      ),
      body: Center(
        child: Text(switch (page) {
          'search' => 'Pesquise por conceitos e alterações cromossômicas.',
          'notifications' => 'Você não tem notificações no momento.',
          'reset-password' =>
            'A recuperação de senha precisa de um serviço de autenticação configurado.',
          'google-auth' =>
            'O login Google precisa das credenciais OAuth do projeto.',
          'apple-auth' =>
            'O login Apple precisa das credenciais Sign in with Apple.',
          _ => titles[page] ?? page,
        }, textAlign: TextAlign.center),
      ),
    );
  }
}
