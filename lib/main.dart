
import 'package:flutter/material.dart';

void main() {
  runApp(const ButceTakipApp());
}

class ButceTakipApp extends StatelessWidget {
  const ButceTakipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kişisel Bütçe Takip',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: const ButceEkrani(),
    );
  }
}

class Islem {
  final String baslik;
  final double tutar;
  final bool gelirMi;

  Islem({required this.baslik, required this.tutar, required this.gelirMi});
}

class ButceEkrani extends StatefulWidget {
  const ButceEkrani({super.key});

  @override
  State<ButceEkrani> createState() => _ButceEkraniState();
}

class _ButceEkraniState extends State<ButceEkrani> {
  double toplamBakiye = 0.0;
  final List<Islem> islemler = [];
  final TextEditingController baslikController = TextEditingController();
  final TextEditingController tutarController = TextEditingController();

  void islemEkle(bool gelirMi) {
    final String baslik = baslikController.text.trim();
    final double? tutar = double.tryParse(tutarController.text.replaceAll(',', '.'));

    if (baslik.isEmpty || tutar == null || tutar <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen geçerli bir başlık ve 0\'dan büyük tutar girin!')),
      );
      return;
    }

    setState(() {
      if (gelirMi) {
        toplamBakiye += tutar;
      } else {
        toplamBakiye -= tutar;
      }

      islemler.insert(0, Islem(baslik: baslik, tutar: tutar, gelirMi: gelirMi));
      baslikController.clear();
      tutarController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💰 Kişisel Bütçe Takip'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              color: Colors.teal.withValues(alpha: 0.2),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text('Güncel Toplam Bakiye', style: TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(
                      '${toplamBakiye.toStringAsFixed(2)} ₺',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: toplamBakiye >= 0 ? Colors.greenAccent : Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: baslikController,
              decoration: const InputDecoration(
                labelText: 'İşlem Başlığı (Örn: Burs, Market)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tutarController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tutar (₺)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => islemEkle(true),
                    icon: const Icon(Icons.add),
                    label: const Text('Gelir Ekle'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => islemEkle(false),
                    icon: const Icon(Icons.remove),
                    label: const Text('Gider Ekle'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: islemler.length,
                itemBuilder: (context, index) {
                  final item = islemler[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        item.gelirMi ? Icons.arrow_upward : Icons.arrow_downward,
                        color: item.gelirMi ? Colors.greenAccent : Colors.redAccent,
                      ),
                      title: Text(item.baslik),
                      trailing: Text(
                        '${item.gelirMi ? "+" : "-"}${item.tutar.toStringAsFixed(2)} ₺',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: item.gelirMi ? Colors.greenAccent : Colors.redAccent,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
