import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import '../data/app_catalog.dart';

class ToolPanel extends StatefulWidget {
  const ToolPanel({super.key, required this.app});
  final MiniApp app;

  @override
  State<ToolPanel> createState() => _ToolPanelState();
}

class _ToolPanelState extends State<ToolPanel> {
  final TextEditingController _a = TextEditingController(text: '12');
  final TextEditingController _b = TextEditingController(text: '5');
  final TextEditingController _c = TextEditingController(text: '100');
  final TextEditingController _text = TextEditingController();
  double _slider = 50;
  int _counter = 0;
  int _step = 0;
  String _result = 'Adjust the controls and tap Calculate.';
  bool _running = false;
  final List<String> _items = [];

  @override
  void dispose() {
    _a.dispose(); _b.dispose(); _c.dispose(); _text.dispose();
    super.dispose();
  }

  String get _name => widget.app.name.toLowerCase();
  bool get _isGame => widget.app.category.contains('Games') || widget.app.name == '2048' ||
      widget.app.name == 'Minesweeper' || widget.app.name == 'Sudoku' ||
      widget.app.name == 'Neon Snake' || widget.app.name == 'Brick Breaker' ||
      widget.app.name == 'Tic-Tac-Toe' || widget.app.name == 'Connect Four' ||
      widget.app.name == 'Memory Card Flip Match' || widget.app.name == 'Sliding 15-Puzzle' ||
      widget.app.name == 'Hangman';

  @override
  Widget build(BuildContext context) {
    if (_isGame) return _gamePanel();
    if (_name.contains('sketch') || _name.contains('pixel art') || _name.contains('mandala')) return _creativePanel();
    if (_name.contains('breathing') || _name.contains('pomodoro') || _name.contains('timer') ||
        _name.contains('stopwatch') || _name.contains('countdown')) return _timerPanel();
    if (_name.contains('cipher') || _name.contains('encoder') || _name.contains('password') ||
        _name.contains('secret')) return _securityPanel();
    if (_name.contains('todo') || _name.contains('checklist') || _name.contains('notes') ||
        _name.contains('agenda') || _name.contains('journal') || _name.contains('gratitude') ||
        _name.contains('packing') || _name.contains('itinerary') || _name.contains('flashcard')) return _listPanel();
    if (_name.contains('calculator') || _name.contains('cost') || _name.contains('budget') ||
        _name.contains('expense') || _name.contains('emi') || _name.contains('loan') ||
        _name.contains('splitter') || _name.contains('price') || _name.contains('discount') ||
        _name.contains('tax') || _name.contains('tip') || _name.contains('area') ||
        _name.contains('fuel') || _name.contains('mileage') || _name.contains('currency') ||
        _name.contains('pace') || _name.contains('eta') || _name.contains('bmi') ||
        _name.contains('gpa') || _name.contains('cgpa') || _name.contains('electricity') ||
        _name.contains('portion') || _name.contains('bandwidth') || _name.contains('download')) return _calculatorPanel();
    if (_name.contains('tracker') || _name.contains('habit') || _name.contains('water') ||
        _name.contains('savings') || _name.contains('plant') || _name.contains('tally') ||
        _name.contains('counter') || _name.contains('scoreboard')) return _trackerPanel();
    if (_name.contains('quiz') || _name.contains('trivia') || _name.contains('truth') ||
        _name.contains('would you rather') || _name.contains('phrasebook') || _name.contains('idioms')) return _cardsPanel();
    return _generalPanel();
  }

  Widget _section(String title, String subtitle, Widget child) => Card(
    child: Padding(padding: const EdgeInsets.all(16), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(fontSize: 11, color: Theme.of(context).hintColor)),
        const SizedBox(height: 16),
        child,
      ],
    )),
  );

  Widget _field(String label, TextEditingController controller, {String hint = 'Enter value'}) =>
    Padding(padding: const EdgeInsets.only(bottom: 10), child: TextField(
      controller: controller, keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label, hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(13))),
    ));

  double _number(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  Widget _calculatorPanel() => _section('Quick calculator', 'Enter values to calculate a local result.', Column(children: [
    _field('First value', _a), _field('Second value', _b), _field('Rate / extra value', _c),
    Wrap(spacing: 8, runSpacing: 8, children: [
      _action('Calculate', Icons.calculate, _calculate),
      _action('Reset', Icons.refresh, () { _a.text='12'; _b.text='5'; _c.text='100'; setState(() => _result='Adjust the controls and tap Calculate.'); }),
    ]),
    const SizedBox(height: 14),
    _resultBox(_result),
    const SizedBox(height: 12),
    _sliderControl('Adjust value', 0, 1000, _slider, (v) => setState(() => _slider = v)),
    Text('Slider value: ${_slider.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w700)),
  ]));

  void _calculate() {
    final x = _number(_a), y = _number(_b), z = _number(_c);
    double result;
    String unit = '';
    if (_name.contains('bmi')) {
      result = y <= 0 ? 0 : x / pow(y / 100, 2);
      unit = ' BMI';
    } else if (_name.contains('emi') || _name.contains('loan')) {
      final months = max(1, y * 12).round();
      final rate = z / 1200;
      result = rate == 0 ? x / months : x * rate * pow(1 + rate, months) / (pow(1 + rate, months) - 1);
      unit = ' per month';
    } else if (_name.contains('fuel')) {
      result = y <= 0 ? 0 : x * z / y;
      unit = ' trip cost';
    } else if (_name.contains('area')) {
      result = x * y;
      unit = ' square units';
    } else if (_name.contains('discount')) {
      result = x * (1 - y / 100) * (1 + z / 100);
      unit = ' final amount';
    } else if (_name.contains('tax')) {
      result = x * (1 + y / 100);
      unit = ' total';
    } else if (_name.contains('tip') || _name.contains('splitter')) {
      result = y <= 0 ? 0 : x * (1 + z / 100) / y;
      unit = ' per person';
    } else if (_name.contains('pace') || _name.contains('eta')) {
      result = y <= 0 ? 0 : x / y;
      unit = ' time units';
    } else if (_name.contains('electricity')) {
      result = x * y;
      unit = ' estimated cost';
    } else if (_name.contains('gpa') || _name.contains('cgpa')) {
      result = (x + y) / 2;
      unit = ' average';
    } else if (_name.contains('bandwidth') || _name.contains('download')) {
      result = y <= 0 ? 0 : x * 8 / y;
      unit = ' seconds';
    } else if (_name.contains('portion')) {
      result = x * y;
      unit = ' scaled quantity';
    } else if (_name.contains('currency')) {
      result = x * y;
      unit = ' converted amount';
    } else if (_name.contains('price')) {
      result = y <= 0 ? 0 : x / y;
      unit = ' per unit';
    } else {
      result = x + y + z;
      unit = ' result';
    }
    setState(() => _result = '${result.isFinite ? result.toStringAsFixed(2) : 'Check your inputs'}$unit');
  }

  Widget _trackerPanel() => _section('Progress tracker', 'Tap to add progress. Your current session is shown below.', Column(children: [
    TweenAnimationBuilder<double>(tween: Tween(begin: 0, end: min(1, _counter / 10)),
      duration: const Duration(milliseconds: 500), builder: (context, value, _) => SizedBox(
        width: 150, height: 150, child: Stack(alignment: Alignment.center, children: [
          SizedBox.expand(child: CircularProgressIndicator(value: value, strokeWidth: 11,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            color: widget.app.accent)),
          Column(mainAxisSize: MainAxisSize.min, children: [
            Text('$_counter', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
            const Text('completed', style: TextStyle(fontSize: 10)),
          ]),
        ]))),
    const SizedBox(height: 16),
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      _action('−', Icons.remove, () => setState(() => _counter = max(0, _counter - 1))),
      const SizedBox(width: 10),
      _action('Add progress', Icons.add, () => setState(() => _counter++)),
    ]),
    const SizedBox(height: 12),
    Wrap(spacing: 5, children: List.generate(28, (i) => Container(
      width: 17, height: 17, decoration: BoxDecoration(
        color: i < _counter ? widget.app.accent : Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(4))))),
  ]));

  Widget _listPanel() => _section('Personal board', 'Add items and mark them as complete.', Column(children: [
    TextField(controller: _text, decoration: InputDecoration(
      hintText: 'Write a note or task...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),
      suffixIcon: IconButton(icon: const Icon(Icons.add_circle), onPressed: _addItem))),
    const SizedBox(height: 10),
    if (_items.isEmpty) const Padding(padding: EdgeInsets.all(16), child: Text('Your board is empty. Add your first item.')),
    ..._items.asMap().entries.map((entry) => Card(
      margin: const EdgeInsets.only(bottom: 7),
      child: CheckboxListTile(
        value: entry.value.startsWith('✓ '),
        title: Text(entry.value.replaceFirst('✓ ', ''), style: TextStyle(
          decoration: entry.value.startsWith('✓ ') ? TextDecoration.lineThrough : null)),
        onChanged: (v) => setState(() => _items[entry.key] = v == true
          ? '✓ ${entry.value.replaceFirst('✓ ', '')}' : entry.value.replaceFirst('✓ ', '')),
        secondary: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => setState(() => _items.removeAt(entry.key))),
      ))),
  ]));

  void _addItem() {
    if (_text.text.trim().isNotEmpty) {
      setState(() { _items.insert(0, _text.text.trim()); _text.clear(); });
    }
  }

  Widget _timerPanel() => _section('Focus & interval timer', 'A lightweight session timer with visual progress.', Column(children: [
    TweenAnimationBuilder<double>(tween: Tween(begin: 0, end: _running ? .72 : .18),
      duration: const Duration(milliseconds: 650), builder: (context, v, _) => SizedBox(
        width: 175, height: 175, child: Stack(alignment: Alignment.center, children: [
          SizedBox.expand(child: CircularProgressIndicator(value: v, strokeWidth: 12, color: widget.app.accent)),
          Column(mainAxisSize: MainAxisSize.min, children: [
            Text(_running ? 'FOCUS' : 'READY', style: const TextStyle(fontSize: 11, letterSpacing: 2)),
            const Text('25:00', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
          ]),
        ]))),
    const SizedBox(height: 16),
    _sliderControl('Session length', 1, 60, _slider.clamp(1, 60), (v) => setState(() => _slider = v)),
    Text('${_slider.round()} minutes', style: const TextStyle(fontWeight: FontWeight.w700)),
    const SizedBox(height: 12),
    _action(_running ? 'Pause session' : 'Start session', _running ? Icons.pause : Icons.play_arrow,
      () => setState(() => _running = !_running)),
    const SizedBox(height: 8),
    const Text('Demo timer interface: the display is a session preset, not a background countdown.', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 10, color: Colors.grey)),
  ]));

  Widget _securityPanel() => _section('Offline text utility', 'Encode or transform text locally on this device.', Column(children: [
    TextField(controller: _text, minLines: 2, maxLines: 4,
      decoration: InputDecoration(labelText: 'Text', hintText: 'Type text here...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)))),
    const SizedBox(height: 10),
    Wrap(spacing: 8, runSpacing: 8, children: [
      _action('Base64 encode', Icons.lock, () => setState(() => _result = base64Encode(_text.text.codeUnits))),
      _action('Base64 decode', Icons.lock_open, () {
        try { setState(() => _result = String.fromCharCodes(base64Decode(_text.text.trim()))); }
        catch (_) { setState(() => _result = 'Invalid Base64 input.'); }
      }),
      _action('Caesar +3', Icons.swap_horiz, () => setState(() => _result = _text.text.split('').map((c) {
        final n = c.codeUnitAt(0);
        if (n >= 65 && n <= 90) return String.fromCharCode(65 + (n - 65 + 3) % 26);
        if (n >= 97 && n <= 122) return String.fromCharCode(97 + (n - 97 + 3) % 26);
        return c;
      }).join())),
      _action('Generate PIN', Icons.password, () => setState(() => _result = (Random().nextInt(900000) + 100000).toString())),
    ]),
    const SizedBox(height: 14),
    _resultBox(_result),
  ]));

  Widget _cardsPanel() {
    const prompts = ['What small skill would you love to master?', 'Would you rather explore space or the deep ocean?',
      'Name three things that made today better.', 'What invention changed everyday life most?', 'Describe your perfect weekend.'];
    return _section('Prompt deck', 'Tap the card to reveal a new offline prompt.', Column(children: [
      GestureDetector(
        onTap: () => setState(() => _step = (_step + 1) % prompts.length),
        child: Container(width: double.infinity, height: 170, alignment: Alignment.center, padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(colors: [widget.app.accent, widget.app.accent.withOpacity(.55)])),
          child: Text(prompts[_step], textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 19))),
      ),
      const SizedBox(height: 12),
      _action('Next card', Icons.style, () => setState(() => _step = (_step + 1) % prompts.length)),
    ]));
  }

  Widget _creativePanel() => _section('Creative canvas', 'Choose a color and tap the canvas to place marks.', Column(children: [
    SizedBox(height: 230, width: double.infinity, child: CustomPaint(
      painter: _PatternPainter(widget.app.accent, _counter),
      child: GestureDetector(onTapDown: (_) => setState(() => _counter++),
        child: const Center(child: Text('TAP TO CREATE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)))))),
    const SizedBox(height: 12),
    _sliderControl('Brush / pattern size', 1, 24, _slider.clamp(1, 24), (v) => setState(() => _slider = v)),
    _action('Clear canvas', Icons.delete_outline, () => setState(() => _counter = 0)),
  ]));

  Widget _generalPanel() => _section('Interactive workspace', 'A compact offline workspace for this tool.', Column(children: [
    _sliderControl('Control level', 0, 100, _slider, (v) => setState(() => _slider = v)),
    const SizedBox(height: 8),
    Row(children: [
      Expanded(child: _metric('LEVEL', _slider.round().toString(), widget.app.accent)),
      const SizedBox(width: 8),
      Expanded(child: _metric('ACTIONS', _counter.toString(), const Color(0xFF10B981))),
      const SizedBox(width: 8),
      Expanded(child: _metric('STATUS', _running ? 'ACTIVE' : 'READY', const Color(0xFF10B981))),
    ]),
    const SizedBox(height: 14),
    _action('Run action', Icons.bolt, () => setState(() { _counter++; _result = 'Action $_counter completed locally.'; })),
    const SizedBox(height: 12),
    _resultBox(_result),
    const SizedBox(height: 10),
    TextField(controller: _text, decoration: InputDecoration(
      labelText: 'Optional input', border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)))),
  ]));

  Widget _gamePanel() {
    final isTtt = widget.app.name == 'Tic-Tac-Toe';
    final isDice = widget.app.name.contains('Dice');
    return _section('Play zone', 'Local pass-and-play interaction. Tap to generate or advance a round.', Column(children: [
      if (isTtt) _ticTacToe() else if (isDice) _diceGame() else _simpleGame(),
      const SizedBox(height: 12),
      _action('New round / Reset', Icons.refresh, () => setState(() { _counter = 0; _step = 0; _items.clear(); })),
    ]));
  }

  Widget _simpleGame() {
    final label = widget.app.name == '2048' ? '2048' :
      widget.app.name == 'Hangman' ? 'HANGMAN' :
      widget.app.name == 'Minesweeper' ? 'MINESWEEPER' :
      widget.app.name.toUpperCase();
    return Column(children: [
      Container(height: 190, width: double.infinity, decoration: BoxDecoration(
        color: widget.app.accent.withOpacity(.12), borderRadius: BorderRadius.circular(18)),
        child: Center(child: Text(label, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: widget.app.accent)))),
      const SizedBox(height: 12),
      Text('Round ${_counter + 1}', style: const TextStyle(fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Wrap(spacing: 7, runSpacing: 7, children: List.generate(16, (i) => SizedBox(
        width: 43, height: 43,
        child: FilledButton.tonal(
          style: FilledButton.styleFrom(padding: EdgeInsets.zero),
          onPressed: () => setState(() { _counter++; _step = i; }),
          child: Text((_step == i && _counter > 0) ? '✓' : (widget.app.name == '2048' ? '${[2,4,8,16][(i + _counter) % 4]}' : '·'),
            style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
      ))),
      const SizedBox(height: 8),
      Text('Moves / taps: $_counter', style: const TextStyle(fontSize: 12)),
      const Text('This compact game panel is a casual interaction demo, not a full rules-engine implementation.',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: Colors.grey)),
    ]);
  }

  Widget _ticTacToe() => Column(children: [
    Text(_counter % 2 == 0 ? 'Player X turn' : 'Player O turn', style: const TextStyle(fontWeight: FontWeight.w800)),
    const SizedBox(height: 10),
    SizedBox(width: 240, child: GridView.builder(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 6, mainAxisSpacing: 6),
      itemBuilder: (context, i) => FilledButton.tonal(
        onPressed: () => setState(() { if (_items.length <= i) { while (_items.length <= i) { _items.add(''); } } if (_items[i].isEmpty) { _items[i] = _counter.isEven ? 'X' : 'O'; _counter++; } }),
        child: Text(i < _items.length ? _items[i] : '', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
      ),
    )),
  ]);

  Widget _diceGame() => Column(children: [
    Text('${_step == 0 ? '🎲' : _step}', style: const TextStyle(fontSize: 62, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8),
    _action('Roll dice', Icons.casino, () => setState(() => _step = Random().nextInt(20) + 1)),
  ]);

  Widget _action(String label, IconData icon, VoidCallback onTap) => FilledButton.icon(
    onPressed: onTap, icon: Icon(icon, size: 17), label: Text(label),
    style: FilledButton.styleFrom(backgroundColor: widget.app.accent, foregroundColor: Colors.white),
  );

  Widget _resultBox(String value) => Container(width: double.infinity, padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: widget.app.accent.withOpacity(.10), borderRadius: BorderRadius.circular(14)),
    child: SelectableText(value, style: const TextStyle(fontWeight: FontWeight.w700)));

  Widget _sliderControl(String label, double min, double max, double value, ValueChanged<double> onChanged) =>
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
      Slider(value: value.clamp(min, max), min: min, max: max, onChanged: onChanged, activeColor: widget.app.accent),
    ]);

  Widget _metric(String label, String value, Color color) => Container(padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(color: color.withOpacity(.10), borderRadius: BorderRadius.circular(12)),
    child: Column(children: [Text(value, style: TextStyle(fontWeight: FontWeight.w900, color: color)),
      Text(label, style: const TextStyle(fontSize: 8, letterSpacing: .7))]));
}

class _PatternPainter extends CustomPainter {
  _PatternPainter(this.color, this.count);
  final Color color;
  final int count;
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = color.withOpacity(.07);
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(16)), bg);
    final p = Paint()..color = color..strokeWidth = 3..strokeCap = StrokeCap.round;
    for (var i = 0; i < count; i++) {
      final x = (i * 37.0 + 20) % size.width;
      final y = (i * 53.0 + 25) % size.height;
      canvas.drawCircle(Offset(x, y), 3 + (i % 5), p);
    }
  }
  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) => oldDelegate.count != count || oldDelegate.color != color;
}
