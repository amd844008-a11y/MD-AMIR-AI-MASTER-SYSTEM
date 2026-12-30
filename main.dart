import 'package:flutter/material.dart';

void main() {
  runApp(const MdAmirApp());
}

class MdAmirApp extends StatelessWidget {
  const MdAmirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MD AMIR AI MASTER SYSTEM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB8860B),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F6F8),
        fontFamily: 'Roboto',
      ),
      home: const DashboardScreen(),
    );
  }
}

class Department {
  final String title;
  final String subtitle;
  final IconData icon;
  final String status;

  const Department(this.title, this.subtitle, this.icon, this.status);
}

const departments = <Department>[
  Department('वीडियो स्टूडियो', 'स्क्रिप्ट, वीडियो और थंबनेल', Icons.video_library, 'डिजाइन तैयार'),
  Department('YouTube कंट्रोल', 'अपलोड, टाइटल और कमेंट', Icons.smart_display, 'कनेक्शन बाकी'),
  Department('Facebook कंट्रोल', 'पोस्ट, रील और जवाब', Icons.facebook, 'कनेक्शन बाकी'),
  Department('बैंकिंग और हिसाब', 'खर्च, लेन-देन और भुगतान', Icons.account_balance, 'सुरक्षित कनेक्शन बाकी'),
  Department('ट्रेडिंग कंट्रोल', 'मार्केट जानकारी और पेपर ट्रेडिंग', Icons.candlestick_chart, 'API सेटअप बाकी'),
  Department('बिजनेस मैनेजर', 'ADIL 9 और MD Fruit', Icons.storefront, 'सेटअप बाकी'),
  Department('फाइल मैनेजर', 'फोटो, वीडियो और दस्तावेज', Icons.folder_open, 'कनेक्शन बाकी'),
  Department('ऑटोमेशन', 'रिमाइंडर और रोज के काम', Icons.auto_awesome, 'सेटअप बाकी'),
];

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final commandController = TextEditingController();
  String response = 'नमस्ते अमीर भाई! अपना आदेश लिखकर भेजें।';
  bool listening = false;

  @override
  void dispose() {
    commandController.dispose();
    super.dispose();
  }

  void submitCommand() {
    final command = commandController.text.trim();
    if (command.isEmpty) return;
    setState(() {
      response = 'आपका आदेश मिला: “$command”\\nअभी यह डेमो मोड है। वास्तविक कार्रवाई से पहले सेवा कनेक्शन और आपकी अनुमति जरूरी होगी।';
      commandController.clear();
    });
  }

  void showDepartment(Department department) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(department.icon, size: 30, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(department.title, style: Theme.of(context).textTheme.titleLarge)),
            ]),
            const SizedBox(height: 12),
            Text(department.subtitle),
            const SizedBox(height: 10),
            Text('स्थिति: ${department.status}', style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            const Text('यह विभाग अभी शुरुआती प्रोटोटाइप में है। कनेक्शन जोड़ने के बाद ही वास्तविक काम करेगा।'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('MD AMIR AI 👑', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'सेटिंग',
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'MD AMIR AI MASTER SYSTEM',
              applicationVersion: '0.1.0 प्रारंभिक प्रोटोटाइप',
              children: const [Text('यह ऐप अभी डेमो है। बैंकिंग और ट्रेडिंग कार्रवाई सक्षम नहीं है।')],
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF17243A), Color(0xFF304766)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.workspace_premium, color: Color(0xFFFFD36A), size: 34),
                  SizedBox(height: 12),
                  Text('मास्टर कंट्रोल सेंटर', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  SizedBox(height: 4),
                  Text('नमस्ते अमीर भाई!', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('एक आदेश — सारे काम एक जगह से', style: TextStyle(color: Colors.white, fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text('अपना आदेश दीजिए', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: scheme.outlineVariant)),
              child: Column(
                children: [
                  TextField(
                    controller: commandController,
                    minLines: 1,
                    maxLines: 3,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => submitCommand(),
                    decoration: const InputDecoration(
                      hintText: 'जैसे: आज का JCB वीडियो तैयार करो',
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.chat_bubble_outline),
                    ),
                  ),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => setState(() {
                          listening = !listening;
                          response = listening
                              ? 'माइक्रोफोन सुविधा अगले चरण में जोड़ी जाएगी। अभी आदेश टाइप करें।'
                              : 'वॉइस डेमो बंद है।';
                        }),
                        icon: Icon(listening ? Icons.mic : Icons.mic_none),
                        label: const Text('बोलें'),
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: submitCommand,
                        icon: const Icon(Icons.send),
                        label: const Text('आदेश भेजें'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: scheme.secondaryContainer, borderRadius: BorderRadius.circular(14)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.smart_toy_outlined),
                  const SizedBox(width: 10),
                  Expanded(child: Text(response)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('आपके विभाग', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: departments.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.18,
              ),
              itemBuilder: (context, index) {
                final department = departments[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => showDepartment(department),
                  child: Ink(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(department.icon, size: 30, color: scheme.primary),
                        Text(department.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(department.status, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            Card(
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: Colors.green),
                    SizedBox(width: 10),
                    Expanded(child: Text('सुरक्षा नियम: बैंक भुगतान, पैसे ट्रांसफर और वास्तविक ट्रेडिंग जैसे काम आपकी स्पष्ट मंजूरी के बिना नहीं होंगे। OTP, PIN और पासवर्ड साझा न करें।')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(child: Text('MD AMIR AI • संस्करण 0.1.0 • प्रारंभिक प्रोटोटाइप', style: Theme.of(context).textTheme.bodySmall)),
          ],
        ),
      ),
    );
  }
}
