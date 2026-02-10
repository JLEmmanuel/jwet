import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const JweDevineMo());

class JweDevineMo extends StatelessWidget {
  const JweDevineMo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz Informatique',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const JwePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Mo {
  final String mo, endis;
  Mo(this.mo, this.endis);
}

class JwePage extends StatefulWidget {
  const JwePage({super.key});

  @override
  State<JwePage> createState() => _JwePageState();
}

class _JwePageState extends State<JwePage> {
  final List<Mo> listMo = [
    Mo('PYTHON', 'Yon langaj pwogramasyon popile'),
    Mo('JAVA', 'Langaj oriyante obje'),
    Mo('CLAVIER', 'Aparey pou tape teks'),
    Mo('SOURIS', 'Aparey pou pouvwa sou odinate'),
    Mo('ECRAN', 'Aparey pou we imaj'),
    Mo('RESEAU', 'Ansanm odinate konekte'),
    Mo('INTERNET', 'Rezo mondyal odinate'),
    Mo('LOGICIEL', 'Pwogram enfomatik'),
    Mo('WINDOWS', 'Sistem eksplwatasyon Microsoft'),
    Mo('ANDROID', 'Sistem eksplwatasyon pou mobil'),
  ];

  late Mo moAktif;
  late List<String> letDevine;
  final Set<String> letTape = {};
  int chansKiRete = 5;
  bool jweFini = false;
  final Random _random = Random();

  final List<List<String>> ranjeLet = [
    ['Q','W','E','R','T','Y','U','I','O','P'],
    ['A','S','D','F','G','H','J','K','L'],
    ['Z','X','C','V','B','N','M']
  ];

  @override
  void initState() {
    super.initState();
    kommanseJwe();
  }

  void kommanseJwe() {
    setState(() {
      moAktif = listMo[_random.nextInt(listMo.length)];
      letDevine = List.filled(moAktif.mo.length, '');
      letTape.clear();
      chansKiRete = 5;
      jweFini = false;
    });
  }

  void tchekeLet(String let) {
    if (jweFini || letTape.contains(let)) return;

    setState(() {
      letTape.add(let);
      bool jwennLet = false;

      for (int i = 0; i < moAktif.mo.length; i++) {
        if (moAktif.mo[i] == let) {
          letDevine[i] = let;
          jwennLet = true;
        }
      }

      if (!jwennLet) chansKiRete--;

      if (!letDevine.contains('')) {
        jweFini = true;
        _montreRezilta(genyen: true);
      } else if (chansKiRete == 0) {
        jweFini = true;
        _montreRezilta(genyen: false);
      }
    });
  }

  void _montreRezilta({required bool genyen}) {
    Future.delayed(const Duration(milliseconds: 500), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EkranRezilta(
            genyen: genyen,
            mo: moAktif.mo,
            onRestart: kommanseJwe,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text('Chans ki rete: $chansKiRete', style: const TextStyle(fontSize: 22)),
        backgroundColor: chansKiRete > 2 ? Colors.green : Colors.red,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Endis
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200, width: 2),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.help_outline, color: Colors.blue, size: 30),
                    const SizedBox(width: 12),
                    Expanded(child: Text(moAktif.endis, style: const TextStyle(fontSize: 16))),
                  ],
                ),
              ),
              const SizedBox(height: 40),
          
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 8)],
                ),
                child: Text(
                  moAktif.mo.split('').map((l) => letDevine.contains(l) ? '$l ' : '* ').join(),
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, letterSpacing: 4),
                ),
              ),
              const Spacer(),
              
              Column(
                children: ranjeLet.map((ranje) => 
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: 
                    ranje.map((l) => _boutonLet(l)).toList()
                  )
                ).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _boutonLet(String let) {
    bool dejaTape = letTape.contains(let);
    bool korek = moAktif.mo.contains(let) && dejaTape;
    Color koule = !dejaTape ? Colors.blue : (korek ? Colors.green : Colors.red);

    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Material(
        color: koule,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: dejaTape ? null : () => tchekeLet(let),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 32, height: 45,
            alignment: Alignment.center,
            child: Text(let, style: TextStyle(
              color: dejaTape ? Colors.white60 : Colors.white,
              fontSize: 18, fontWeight: FontWeight.bold,
            )),
          ),
        ),
      ),
    );
  }
}

class EkranRezilta extends StatelessWidget {
  final bool genyen;
  final String mo;
  final VoidCallback onRestart;

  const EkranRezilta({super.key, required this.genyen, required this.mo, required this.onRestart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: genyen ? Colors.green : Colors.red,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(genyen ? Icons.celebration : Icons.sentiment_dissatisfied, size: 120, color: Colors.white),
              const SizedBox(height: 30),
              Text(genyen ? 'FELISITASYON!' : 'OU PEDI!', style: const TextStyle(fontSize: 42, color: Colors.white)),
              const SizedBox(height: 20),
              if (!genyen) ...[
                const Text('Repons lan te ye:', style: TextStyle(fontSize: 20, color: Colors.white70)),
                const SizedBox(height: 10),
                Text(mo, style: const TextStyle(fontSize: 36, color: Colors.white)),
              ],
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () { Navigator.pop(context); onRestart(); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('KONTINYE', style: TextStyle(fontSize: 22, color: genyen ? Colors.green : Colors.red)),
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('KITE', style: TextStyle(fontSize: 22, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}