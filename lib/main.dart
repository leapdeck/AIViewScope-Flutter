import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'llm_data.dart';

const Color kDarkOliveGreen = Color(0xFF454D32);
const Color kDarkBlue = Color(0xFF000080);

DateTime? parseMonthYear(String s) {
  const months = {
    'january': 1, 'february': 2, 'march': 3, 'april': 4, 'may': 5, 'june': 6,
    'july': 7, 'august': 8, 'september': 9, 'october': 10, 'november': 11,
    'december': 12,
  };
  final parts = s.trim().split(' ');
  if (parts.length != 2) return null;
  final month = months[parts[0].toLowerCase()];
  final year = int.tryParse(parts[1]);
  if (month == null || year == null) return null;
  return DateTime(year, month);
}

String formatCardDate(String s) {
  final dt = parseMonthYear(s);
  if (dt == null) return s;
  return '${dt.month.toString().padLeft(2, '0')}/${dt.year % 100}';
}

void main() {
  runApp(const AiViewScopeApp());
}

class AiViewScopeApp extends StatelessWidget {
  const AiViewScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Model Viewscope',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kDarkOliveGreen),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class OptionModel {
  final String name;
  const OptionModel(this.name);

  @override
  bool operator ==(Object other) => other is OptionModel && other.name == name;
  @override
  int get hashCode => name.hashCode;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  static const _kLicKey = 'selectedOpenSourceTypes';
  static const _kSizeKey = 'selectedModelSizes';
  static const _kYearKey = 'selectedYears';

  bool _loading = true;
  bool _optionsExpanded = true;
  bool _optionsFlipped = true; // calculator shows first, like the iOS app

  // Calculator state
  double _modelSizeB = 7.0;
  String _precision = 'FP16';
  double _overhead = 1.2;

  // Filter state
  List<LlmModel> _models = kLlmModels;
  final Set<OptionModel> _selectedLicenses = {};
  final Set<OptionModel> _selectedSizes = {};
  final Set<OptionModel> _selectedYears = {};

  late final AnimationController _flipController;
  late final Animation<double> _flipAnim;

  static const List<OptionModel> _yearOptions = [
    OptionModel('Last 6 Months'),
    OptionModel('Previous Year'),
    OptionModel('Past 2 Years'),
  ];
  static const List<OptionModel> _sizeOptions = [
    OptionModel('Small < 5B'),
    OptionModel('Large > 5B'),
  ];

  Future<void> _loadModels() async {
    try {
      final res = await http
          .get(Uri.parse('models1.json'))
          .timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final list = (jsonDecode(res.body) as List)
            .map((e) => LlmModel.fromJson(e as Map<String, dynamic>))
            .toList();
        if (list.isNotEmpty && mounted) {
          setState(() => _models = list);
        }
      }
    } catch (_) {
      // Fall back to bundled kLlmModels
    }
  }

  List<OptionModel> get _licenseOptions {
    final types = _models.map((m) => m.lic).toSet();
    types.removeWhere((t) => t.contains('Apache') || t.contains('Custom'));
    types.add('Apache');
    types.add('Custom');
    return types.map(OptionModel.new).toList()..sort((a, b) => a.name.compareTo(b.name));
  }

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _flipAnim = Tween(begin: 0.0, end: math.pi).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );
    _loadPrefs();
    _loadModels();
    Timer(const Duration(seconds: 1), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedLicenses.addAll(_decode(prefs.getString(_kLicKey)));
      _selectedSizes.addAll(_decode(prefs.getString(_kSizeKey)));
      _selectedYears.addAll(_decode(prefs.getString(_kYearKey)));
    });
  }

  Set<OptionModel> _decode(String? raw) {
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as List).map((e) => OptionModel(e as String)).toSet();
    } catch (_) {
      return {};
    }
  }

  Future<void> _save(String key, Set<OptionModel> values) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(values.map((e) => e.name).toList()));
  }

  bool _dateInRange(String dateString, String range) {
    final parsed = parseMonthYear(dateString);
    if (parsed == null) return false;
    final now = DateTime.now();
    final from = switch (range) {
      'Last 6 Months' => DateTime(now.year, now.month - 6, now.day),
      'Previous Year' => DateTime(now.year - 1, now.month, now.day),
      'Past 2 Years' => DateTime(now.year - 2, now.month, now.day),
      _ => DateTime(1900),
    };
    return !parsed.isBefore(from);
  }

  double? _modelSizeValue(String size) {
    final cleaned = size.replaceAll('B', '').replaceAll('T', '000');
    return double.tryParse(cleaned);
  }

  List<LlmModel> get _filtered {
    var filtered = _models;
    if (_selectedLicenses.isNotEmpty || _selectedSizes.isNotEmpty) {
      filtered = filtered.where((item) {
        final typeMatch = _selectedLicenses.isEmpty ||
            _selectedLicenses.any((o) =>
                o.name == item.lic ||
                (o.name == 'Apache' && item.lic.contains('Apache')) ||
                (o.name == 'Custom' && item.lic.contains('Custom')));
        final sizeMatch = _selectedSizes.isEmpty ||
            _selectedSizes.any((o) {
              final size = _modelSizeValue(item.size);
              if (size == null) return false;
              return (o.name == 'Small < 5B' && size < 5) ||
                  (o.name == 'Large > 5B' && size >= 5);
            });
        return typeMatch && sizeMatch;
      }).toList();
    }
    if (_selectedYears.isNotEmpty) {
      final range = _selectedYears.first.name;
      filtered = filtered.where((i) => _dateInRange(i.update, range)).toList();
    }
    return filtered;
  }

  void _toggleFlip() {
    setState(() => _optionsFlipped = !_optionsFlipped);
    if (_optionsFlipped) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  void _openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        body: Container(
          color: const Color(0xFFFFFFE0),
          child: Center(
            child: Image.asset('assets/images/ai_model_viewscope.png'),
          ),
        ),
      );
    }

    final wide = MediaQuery.of(context).size.width > 700;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/yellow_blue_waves.png', fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildOptionsCard(),
                Expanded(child: _buildCardGrid(wide)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('A.I.',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(width: 4),
          Image.asset('assets/images/neural_network.png', width: 24, height: 24),
          const SizedBox(width: 4),
          const Text('Model Viewscope',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildOptionsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // License type row + expand button (back side only)
            if (!_optionsFlipped)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    const Text('License Type',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    _roundIconButton(
                      icon: Icons.tune,
                      size: 16,
                      onTap: () => setState(() => _optionsExpanded = !_optionsExpanded),
                      rotate: !_optionsExpanded,
                    ),
                  ],
                ),
              ),
            if (!_optionsFlipped)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: _chipPicker(
                  options: _licenseOptions,
                  selected: _selectedLicenses,
                  onChanged: (o) => setState(() {
                    if (_selectedLicenses.contains(o)) {
                      _selectedLicenses.remove(o);
                    } else {
                      _selectedLicenses.add(o);
                    }
                  }),
                ),
              ),
            // Flip card
            AnimatedBuilder(
              animation: _flipAnim,
              builder: (context, _) {
                final angle = _flipAnim.value;
                final showFront = angle < math.pi / 2;
                return SizedBox(
                  height: _optionsExpanded || _optionsFlipped ? null : 30,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(angle),
                    child: showFront
                        ? _calculatorFront()
                        : Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..rotateY(math.pi),
                            child: _filtersBack(),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundIconButton({
    required IconData icon,
    required double size,
    required VoidCallback onTap,
    bool rotate = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          shape: BoxShape.circle,
        ),
        child: Icon(icon,
            size: size,
            color: Colors.black87,
            ),
      ),
    );
  }

  Widget _chipPicker({
    required List<OptionModel> options,
    required Set<OptionModel> selected,
    required ValueChanged<OptionModel> onChanged,
    bool single = false,
  }) {
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      alignment: WrapAlignment.center,
      children: options.map((o) {
        final isSel = selected.contains(o);
        return GestureDetector(
          onTap: () => setState(() {
            if (single) {
              if (isSel) {
                selected.clear();
              } else {
                selected
                  ..clear()
                  ..add(o);
              }
            } else {
              if (isSel) {
                selected.remove(o);
              } else {
                selected.add(o);
              }
            }
            _saveIfNeeded();
          }),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: isSel ? Colors.green.withOpacity(0.2) : const Color(0xFFF2F2F7),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSel ? Colors.green : Colors.grey.withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(o.name,
                    style: TextStyle(
                        fontSize: 14,
                        color: isSel ? Colors.green : Colors.black87)),
                if (isSel) ...[
                  const SizedBox(width: 4),
                  const Icon(Icons.check, size: 12, color: Colors.green),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _saveIfNeeded() {
    _save(_kLicKey, _selectedLicenses);
    _save(_kSizeKey, _selectedSizes);
    _save(_kYearKey, _selectedYears);
  }

  // MARK: - Calculator (front)

  Widget _calculatorFront() {
    final bits = switch (_precision) {
      'FP32' => 32.0,
      'INT8' => 8.0,
      _ => 16.0,
    };
    final memory = (_modelSizeB * 4 * (1.0) / (32.0 / bits) * _overhead);
    final result = memory.toStringAsFixed(0);

    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text('Memory Calculator',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          Row(
            children: [
              const Text('Calculate GPU RAM Needed',
                  style: TextStyle(fontSize: 13, color: Colors.blue)),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () => _showInfo('GPU RAM Calculator',
                    'When you need to estimate GPU card RAM for an LLM you use, these fields can calculate.'),
                child: const Icon(Icons.info_outline,
                    size: 16, color: Colors.blue),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Inputs row
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _calcField(
                label: 'Parameters (Billions):',
                info: 'Number of parameters in billions (e.g., 30 for a 30B model)',
                child: SizedBox(
                  width: 80,
                  child: TextFormField(
                    initialValue: _modelSizeB == _modelSizeB.roundToDouble()
                        ? _modelSizeB.toStringAsFixed(0)
                        : _modelSizeB.toString(),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                    onChanged: (v) {
                      final d = double.tryParse(v);
                      if (d != null) setState(() => _modelSizeB = d);
                    },
                  ),
                ),
              ),
              _calcField(
                label: 'Precision (Bits):',
                info: 'FP32: 32-bit floating point (4 bytes)\n'
                    'FP16: 16-bit floating point (2 bytes)\n'
                    'INT8: 8-bit integer (1 byte)',
                child: _dropdown<String>(
                  value: _precision,
                  items: const ['FP32', 'FP16', 'INT8'],
                  onChanged: (v) => setState(() => _precision = v!),
                ),
              ),
              _calcField(
                label: 'Optimal Overhead:',
                info: '1.1: Overhead when accelerated\n1.2: Standard overhead',
                child: _dropdown<double>(
                  value: _overhead,
                  items: const [1.2, 1.1],
                  label: (v) => v.toStringAsFixed(1),
                  onChanged: (v) => setState(() => _overhead = v!),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Results
          Center(
            child: Column(
              children: [
                const Text('Required',
                    style: TextStyle(fontSize: 20, color: Colors.blue)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('GPU Memory:',
                        style: TextStyle(fontSize: 20, color: Colors.blue)),
                    const SizedBox(width: 4),
                    Text('$result GB',
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Flip button bottom-left
          Align(
            alignment: Alignment.bottomLeft,
            child: _roundIconButton(
              icon: Icons.flip,
              size: 20,
              onTap: _toggleFlip,
            ),
          ),
        ],
      ),
    );
  }

  Widget _calcField({
    required String label,
    required String info,
    required Widget child,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(label, style: const TextStyle(fontSize: 13)),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => _showInfo(label.replaceAll(':', ''), info),
                  child: const Icon(Icons.info_outline,
                      size: 14, color: Colors.blue),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(width: 8),
        child,
      ],
    );
  }

  Widget _dropdown<T>({
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    String Function(T)? label,
  }) {
    return DropdownButton<T>(
      value: value,
      isDense: true,
      underline: const SizedBox(),
      items: items
          .map((e) => DropdownMenuItem(
              value: e,
              child: Text(label?.call(e) ?? e.toString(),
                  style: const TextStyle(fontSize: 14))))
          .toList(),
      onChanged: onChanged,
    );
  }

  // MARK: - Filters (back)

  Widget _filtersBack() {
    final filtered = _filtered;
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_optionsExpanded) ...[
            const Text('Model Size',
                style: TextStyle(fontWeight: FontWeight.bold)),
            _chipPicker(
              options: _sizeOptions,
              selected: _selectedSizes,
              onChanged: (o) {},
            ),
            const SizedBox(height: 8),
            const Text('Time Period',
                style: TextStyle(fontWeight: FontWeight.bold)),
            _chipPicker(
              options: _yearOptions,
              selected: _selectedYears,
              onChanged: (o) {},
              single: true,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _roundIconButton(icon: Icons.flip, size: 20, onTap: _toggleFlip),
                const Spacer(),
                _countRing(filtered.length, _models.length),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _countRing(int count, int total) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 30,
            height: 30,
            child: CircularProgressIndicator(
              value: total == 0 ? 0 : count / total,
              strokeWidth: 6,
              valueColor:
                  const AlwaysStoppedAnimation(kDarkOliveGreen),
              backgroundColor: kDarkOliveGreen.withOpacity(0.2),
            ),
          ),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kDarkOliveGreen.withOpacity(0.1),
            ),
          ),
          Text('$count',
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500, color: kDarkOliveGreen)),
        ],
      ),
    );
  }

  // MARK: - Card grid

  Widget _buildCardGrid(bool wide) {
    final filtered = _filtered;
    if (filtered.isEmpty) {
      return Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text('Sparse results, please retry options.',
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 700 ? 2 : 1;
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: wide ? 1.5 : 1.8,
          ),
          itemCount: filtered.length,
          itemBuilder: (context, i) => _LlmCard(
            model: filtered[i],
            onOpen: () => _openLink(filtered[i].link),
          ),
        );
      },
    );
  }

  void _showInfo(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }
}

class _LlmCard extends StatelessWidget {
  final LlmModel model;
  final VoidCallback onOpen;

  const _LlmCard({required this.model, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.orange.withOpacity(0.2),
            Colors.orange.withOpacity(0.1),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Model name:',
                          style: TextStyle(fontSize: 13, color: kDarkBlue)),
                      Text(model.name,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Parameter Size:',
                        style: TextStyle(fontSize: 13, color: kDarkBlue)),
                    Text(model.size,
                        style: const TextStyle(fontSize: 13, color: kDarkBlue)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(
                style: const TextStyle(fontSize: 13, color: kDarkBlue),
                children: [
                  const TextSpan(text: 'Lic: '),
                  TextSpan(text: model.lic),
                  const TextSpan(text: '  •  Launch Date: '),
                  TextSpan(text: formatCardDate(model.update)),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(model.content,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14)),
            ),
            if (model.link.isNotEmpty)
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: onOpen,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F7).withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.language,
                        size: 18, color: kDarkOliveGreen),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
