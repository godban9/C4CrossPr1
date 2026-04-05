import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор палива',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final C = TextEditingController();
  final H = TextEditingController();
  final S = TextEditingController();
  final N = TextEditingController();
  final O = TextEditingController();
  final W = TextEditingController();
  final A = TextEditingController();

  String result1 = "";

  final C2 = TextEditingController();
  final H2 = TextEditingController();
  final O2 = TextEditingController();
  final S2 = TextEditingController();
  final Qr2 = TextEditingController();
  final W2 = TextEditingController();
  final A2 = TextEditingController();
  final V2 = TextEditingController();

  String result2 = "";

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  // -------- TASK 1 --------
  void calcTask1() {
  double c = double.parse(C.text);
  double h = double.parse(H.text);
  double s = double.parse(S.text);
  double n = double.parse(N.text);
  double o = double.parse(O.text);
  double w = double.parse(W.text);
  double a = double.parse(A.text);

  // коефіцієнти переходу
  double kDry = 100 / (100 - w);
  double kComb = 100 / (100 - w - a);

  // ---------- суха маса ----------
  double Hc = h * kDry;
  double Cc = c * kDry;
  double Sc = s * kDry;
  double Nc = n * kDry;
  double Oc = o * kDry;
  double Ac = a * kDry;

  // ---------- горюча маса ----------
  double Hg = h * kComb;
  double Cg = c * kComb;
  double Sg = s * kComb;
  double Ng = n * kComb;
  double Og = o * kComb;

  // ---------- теплота ----------
  double Qr_work = 339 * c + 1030 * h - 108.8 * (o - s) - 25 * w;

  double Qr_dry = 339 * Cc + 1030 * Hc - 108.8 * (Oc - Sc);
  double Qr_comb = 339 * Cg + 1030 * Hg - 108.8 * (Og - Sg);

  setState(() {
    result1 = """
Коефіцієнти:
Робоча → Суха: ${kDry.toStringAsFixed(2)}
Робоча → Горюча: ${kComb.toStringAsFixed(2)}

Суха маса:
H = ${Hc.toStringAsFixed(2)} %
C = ${Cc.toStringAsFixed(2)} %
S = ${Sc.toStringAsFixed(2)} %
N = ${Nc.toStringAsFixed(2)} %
O = ${Oc.toStringAsFixed(2)} %
A = ${Ac.toStringAsFixed(2)} %

Горюча маса:
H = ${Hg.toStringAsFixed(2)} %
C = ${Cg.toStringAsFixed(2)} %
S = ${Sg.toStringAsFixed(2)} %
N = ${Ng.toStringAsFixed(2)} %
O = ${Og.toStringAsFixed(2)} %

Нижча теплота:
Робоча: ${(Qr_work/1000).toStringAsFixed(4)} МДж/кг
Суха: ${(Qr_dry/1000).toStringAsFixed(4)} МДж/кг
Горюча: ${(Qr_comb/1000).toStringAsFixed(4)} МДж/кг
    """;
  });
}

  // -------- TASK 2 --------
  void calcTask2() {
    double c = double.parse(C2.text);
    double h = double.parse(H2.text);
    double o = double.parse(O2.text);
    double s = double.parse(S2.text);
    double qr = double.parse(Qr2.text);
    double w = double.parse(W2.text);
    double a = double.parse(A2.text);
    double v = double.parse(V2.text);

    double factor = (100 - w - a) / 100;

    double Cw = c * factor;
    double Hw = h * factor;
    double Ow = o * factor;
    double Sw = s * factor;
    double Aw = a * factor;
    double Vw = v * factor;

    double Qr_work = qr * factor - 0.025 * w;

    setState(() {
      result2 = """
Робоча маса:
C = ${Cw.toStringAsFixed(2)} %
H = ${Hw.toStringAsFixed(2)} %
O = ${Ow.toStringAsFixed(2)} %
S = ${Sw.toStringAsFixed(2)} %
A = ${Aw.toStringAsFixed(2)} %
V = ${Vw.toStringAsFixed(2)} мг/кг

Нижча теплота:
Qr = ${Qr_work.toStringAsFixed(4)} МДж/кг
      """;
    });
  }

  Widget input(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Калькулятор палива"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Завдання 1"),
            Tab(text: "Завдання 2"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // -------- TASK 1 UI --------
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                input("C (%)", C),
                input("H (%)", H),
                input("S (%)", S),
                input("N (%)", N),
                input("O (%)", O),
                input("W (%)", W),
                input("A (%)", A),
                const SizedBox(height: 10),
                ElevatedButton(onPressed: calcTask1, child: const Text("Розрахувати")),
                const SizedBox(height: 10),
                Text(result1),
              ],
            ),
          ),

          // -------- TASK 2 UI --------
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                input("C (%)", C2),
                input("H (%)", H2),
                input("O (%)", O2),
                input("S (%)", S2),
                input("Qr (МДж/кг)", Qr2),
                input("W (%)", W2),
                input("A (%)", A2),
                input("V (мг/кг)", V2),
                const SizedBox(height: 10),
                ElevatedButton(onPressed: calcTask2, child: const Text("Розрахувати")),
                const SizedBox(height: 10),
                Text(result2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}