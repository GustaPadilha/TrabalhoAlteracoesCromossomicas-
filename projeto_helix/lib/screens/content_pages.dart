import 'package:flutter/material.dart';
import '../widgets/helix_ui.dart';

class HelixTopic {
  const HelixTopic(this.title, this.body, this.section);
  final String title;
  final String body;
  final String section;
}

const helixTopics = <HelixTopic>[
  HelixTopic(
    'O que são cromossomos?',
    'Cromossomos são estruturas no núcleo das células, formadas por DNA enrolado em proteínas. Eles guardam os genes e transmitem características hereditárias. Humanos têm 46 cromossomos, organizados em 23 pares: metade herdada da mãe e metade do pai.',
    'Conceitos',
  ),
  HelixTopic(
    'Cromossomos sexuais',
    'O 23º par é formado pelos cromossomos sexuais. As combinações mais comuns são XX e XY. A mãe transmite um cromossomo X; o cromossomo sexual transmitido pelo pai contribui para essa combinação.',
    'Conceitos',
  ),
  HelixTopic(
    'Cromossomos autossômicos',
    'Autossomos são os cromossomos que não são sexuais. Em humanos, são 22 pares (44 cromossomos). Cada pessoa recebe uma cópia de cada par de cada genitor. Características autossômicas podem afetar pessoas de qualquer sexo.',
    'Conceitos',
  ),
  HelixTopic(
    'Ploidia',
    'Ploidia é o número de conjuntos completos de cromossomos. Células haploides (n), como gametas humanos, têm 23 cromossomos; células diploides (2n), como a maioria das células do corpo, têm 46. Poliploidia corresponde a três ou mais conjuntos. Alterações de cromossomos isolados são chamadas aneuploidias.',
    'Conceitos',
  ),
  HelixTopic(
    'Síndrome de Down',
    'A trissomia do 21 é a presença de uma cópia extra do cromossomo 21. Pode estar associada a deficiência intelectual de grau variável e a características e condições de saúde diversas. Acompanhamento individualizado, inclusão e apoio favorecem autonomia e qualidade de vida.',
    'Síndromes',
  ),
  HelixTopic(
    'Síndrome de Patau',
    'A trissomia do 13 é a presença de uma cópia extra do cromossomo 13. Pode causar alterações congênitas importantes, incluindo alterações cardíacas, craniofaciais e polidactilia. O cuidado é individualizado e pode incluir suporte clínico e conforto.',
    'Síndromes',
  ),
  HelixTopic(
    'Síndrome de Turner',
    'A síndrome de Turner está associada à ausência total ou parcial de um cromossomo X, frequentemente com cariótipo 45,X. Pode envolver baixa estatura, alterações no desenvolvimento puberal e maior risco de condições cardíacas ou renais. Acompanhamento especializado e tratamento podem ajudar na saúde e qualidade de vida.',
    'Síndromes',
  ),
  HelixTopic(
    'Síndrome de Klinefelter',
    'A síndrome de Klinefelter está associada a um cromossomo X extra, frequentemente 47,XXY. Pode estar relacionada a níveis baixos de testosterona, infertilidade e diferenças de aprendizagem ou fala. O diagnóstico é feito por avaliação clínica e cariótipo; o suporte é individualizado.',
    'Síndromes',
  ),
  HelixTopic(
    'Síndrome de Edwards',
    'A trissomia do 18 é a presença de uma cópia extra do cromossomo 18. Pode envolver baixo peso ao nascer, alterações craniofaciais, mãos fechadas com dedos sobrepostos e alterações cardíacas ou renais. O cuidado é individualizado e centrado nas necessidades da pessoa e da família.',
    'Síndromes',
  ),
];

class StudyPrompt {
  const StudyPrompt(this.question, this.answer);
  final String question;
  final String answer;
}

const studyPrompts = <String, List<StudyPrompt>>{
  'O que são cromossomos?': [
    StudyPrompt(
      'Onde ficam os cromossomos?',
      'No núcleo da maioria das células. São formados por DNA associado a proteínas.',
    ),
    StudyPrompt(
      'Qual é a função dos cromossomos?',
      'Organizam o DNA e carregam genes que contêm informação hereditária.',
    ),
    StudyPrompt(
      'Quantos cromossomos há normalmente em células humanas?',
      '46 cromossomos organizados em 23 pares.',
    ),
  ],
  'Cromossomos sexuais': [
    StudyPrompt(
      'Qual par é chamado de cromossomos sexuais?',
      'O par 23, que inclui os cromossomos X e Y.',
    ),
    StudyPrompt(
      'Quais combinações são mais comuns?',
      'XX e XY. Existem também variações cromossômicas.',
    ),
    StudyPrompt(
      'O que são cromossomos sexuais?',
      'Um par de cromossomos que participa do desenvolvimento sexual e carrega outros genes.',
    ),
  ],
  'Cromossomos autossômicos': [
    StudyPrompt(
      'Quantos pares autossômicos existem em humanos?',
      '22 pares, totalizando 44 cromossomos.',
    ),
    StudyPrompt(
      'O que significa autossômico?',
      'Refere-se aos cromossomos que não pertencem ao par sexual.',
    ),
    StudyPrompt(
      'Como herdamos cada par autossômico?',
      'Em geral, uma cópia vem de cada genitor.',
    ),
  ],
  'Ploidia': [
    StudyPrompt(
      'O que é ploidia?',
      'É o número de conjuntos completos de cromossomos de uma célula.',
    ),
    StudyPrompt(
      'O que significa diploide (2n) em humanos?',
      'Dois conjuntos, totalizando normalmente 46 cromossomos.',
    ),
    StudyPrompt(
      'Qual a diferença entre poliploidia e aneuploidia?',
      'Poliploidia envolve conjuntos completos extras; aneuploidia envolve cromossomos individuais a mais ou a menos.',
    ),
  ],
  'Síndrome de Down': [
    StudyPrompt(
      'Qual cromossomo está associado à síndrome de Down?',
      'Uma cópia extra total ou parcial do cromossomo 21.',
    ),
    StudyPrompt(
      'O que é trissomia 21?',
      'A presença de três cópias do material genético do cromossomo 21.',
    ),
    StudyPrompt(
      'A síndrome de Down é igual em todas as pessoas?',
      'Não. Características e necessidades de apoio variam de pessoa para pessoa.',
    ),
  ],
  'Síndrome de Patau': [
    StudyPrompt(
      'Qual cromossomo está associado à síndrome de Patau?',
      'Uma cópia extra do cromossomo 13, chamada trissomia 13.',
    ),
    StudyPrompt(
      'Cite uma característica que pode ocorrer na trissomia 13.',
      'Podem ocorrer alterações cardíacas, craniofaciais ou polidactilia; a apresentação varia.',
    ),
    StudyPrompt(
      'Como se confirma uma alteração cromossômica?',
      'A avaliação clínica e exames genéticos, como o cariótipo, são definidos pela equipe de saúde.',
    ),
  ],
  'Síndrome de Turner': [
    StudyPrompt(
      'Qual alteração cromossômica está associada à síndrome de Turner?',
      'Ausência total ou parcial de um cromossomo X; um cariótipo frequente é 45,X.',
    ),
    StudyPrompt(
      'Cite uma característica que pode ocorrer.',
      'Baixa estatura ou alterações no desenvolvimento puberal, entre outras.',
    ),
    StudyPrompt(
      'As características são iguais para todas as pessoas?',
      'Não. A apresentação varia; acompanhamento é individualizado.',
    ),
  ],
  'Síndrome de Klinefelter': [
    StudyPrompt(
      'Qual cariótipo é frequentemente associado à síndrome de Klinefelter?',
      '47,XXY: um cromossomo X extra.',
    ),
    StudyPrompt(
      'Como ocorre geralmente?',
      'Por uma variação na distribuição dos cromossomos durante a formação de uma célula reprodutiva.',
    ),
    StudyPrompt(
      'Como é feito o diagnóstico cromossômico?',
      'Por avaliação profissional e exame de cariótipo quando indicado.',
    ),
  ],
  'Síndrome de Edwards': [
    StudyPrompt(
      'Qual cromossomo está associado à síndrome de Edwards?',
      'Uma cópia extra do cromossomo 18, chamada trissomia 18.',
    ),
    StudyPrompt(
      'Cite uma característica que pode ocorrer.',
      'Podem ocorrer baixo peso ao nascer e alterações congênitas; a apresentação varia.',
    ),
    StudyPrompt(
      'Qual exame pode identificar a trissomia?',
      'O cariótipo pode confirmar a alteração cromossômica, com orientação da equipe de saúde.',
    ),
  ],
};

abstract final class FlashcardProgress {
  static final Set<String> completed = {};
  static final Set<String> review = {};
  static final Map<String, Set<int>> remembered = {};
  static bool isCompleted(String topic) => completed.contains(topic);
  static bool needsReview(String topic) => review.contains(topic);
  static void markRemembered(String topic, int card) {
    final done = remembered.putIfAbsent(topic, () => <int>{})..add(card);
    final totalCards = studyPrompts[topic]?.length ?? 3;
    if (done.length >= totalCards) {
      review.remove(topic);
      completed.add(topic);
    }
  }

  static void markForReview(String topic) {
    completed.remove(topic);
    remembered.remove(topic);
    review.add(topic);
  }
}

class ContentTopicsScreen extends StatelessWidget {
  const ContentTopicsScreen({super.key, required this.section});
  final String section;
  @override
  Widget build(BuildContext context) {
    final items = helixTopics.where((item) => item.section == section);
    return Scaffold(
      backgroundColor: const Color(0xFFE6DAC8),
      appBar: AppBar(
        title: Text(
          section == 'Conceitos'
              ? 'Conceitos essenciais'
              : 'Alterações cromossômicas',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in items)
            Card(
              child: ExpansionTile(
                title: Text(item.title),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(item.body),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topic});
  final HelixTopic topic;
  @override
  Widget build(BuildContext context) => HelixCanvas(
    height: 660,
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
          'Aprofundamento',
          size: 24,
          color: HelixColors.cream,
          align: TextAlign.center,
        ),
      ),
      Positioned(
        left: 16,
        top: 120,
        width: 251,
        height: 510,
        child: Material(
          color: HelixColors.blue,
          borderRadius: BorderRadius.circular(20),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HelixText(
                  topic.section.toUpperCase(),
                  size: 11,
                  display: false,
                  weight: FontWeight.w600,
                  color: HelixColors.cream.withValues(alpha: .8),
                ),
                const SizedBox(height: 10),
                HelixText(topic.title, size: 21, color: HelixColors.cream),
                const SizedBox(height: 14),
                Divider(color: HelixColors.cream.withValues(alpha: .55)),
                const SizedBox(height: 8),
                HelixText(
                  topic.body,
                  size: 13,
                  display: false,
                  height: 1.55,
                  color: HelixColors.cream,
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

class ContentFlashcardScreen extends StatefulWidget {
  const ContentFlashcardScreen({super.key});
  @override
  State<ContentFlashcardScreen> createState() => _ContentFlashcardScreenState();
}

class _ContentFlashcardScreenState extends State<ContentFlashcardScreen> {
  int index = 0;
  bool answer = false;
  @override
  Widget build(BuildContext context) {
    final item = helixTopics[index % helixTopics.length];
    return Scaffold(
      backgroundColor: const Color(0xFFE6DAC8),
      appBar: AppBar(title: const Text('Cartões de estudo')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${index + 1} / ${helixTopics.length}'),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => setState(() => answer = !answer),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 450),
                transitionBuilder: (child, animation) => AnimatedBuilder(
                  animation: animation,
                  child: child,
                  builder: (context, child) => Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(
                      (1 - animation.value) * 3.14159,
                    ),
                    child: child,
                  ),
                ),
                child: Container(
                  key: ValueKey(answer),
                  width: double.infinity,
                  constraints: const BoxConstraints(minHeight: 240),
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: answer
                        ? const Color(0xFF285B83)
                        : const Color(0xFF538CAA),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    answer ? item.body : item.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 19),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => setState(() {
                index = (index + 1) % helixTopics.length;
                answer = false;
              }),
              child: const Text('Próximo cartão'),
            ),
          ],
        ),
      ),
    );
  }
}
