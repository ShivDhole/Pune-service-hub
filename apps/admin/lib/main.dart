import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'texts.dart';

void main() => runApp(const AdminApp());

class AdminApp extends StatefulWidget {
  const AdminApp({super.key});
  @override
  State<AdminApp> createState() => _AdminAppState();
}

class _AdminAppState extends State<AdminApp> {
  Locale locale = const Locale('en');

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pune Service Hub Admin',
        debugShowCheckedModeBanner: false,
        locale: locale,
        supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(
            colorSchemeSeed: const Color(0xFF176B5B), useMaterial3: true),
        home: AdminHome(
            locale: locale, onLocale: (l) => setState(() => locale = l)),
      );
}

class Job {
  Job(this.id, this.service, this.address, this.date, this.phone);
  final int id;
  final String service, address, date, phone;
  String worker = '';
  String status = 'new';
}

class Staff {
  Staff(this.name, this.skill);
  final String name, skill;
  String status = 'available';
}

class AdminHome extends StatefulWidget {
  const AdminHome({super.key, required this.locale, required this.onLocale});
  final Locale locale;
  final ValueChanged<Locale> onLocale;
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  // Sample data for testing only. Real data will come after Firebase.
  final jobs = <Job>[
    Job(1001, 'clean', 'Flat 402, Kothrud, Pune', '10-12-2026', '9800000001'),
    Job(1002, 'electric', 'Baner Road, Pune', '11-12-2026', '9800000002'),
    Job(1003, 'plumb', 'Hadapsar, Pune', '12-12-2026', '9800000003'),
  ];
  final staff = <Staff>[
    Staff('Worker 01', 'clean'),
    Staff('Worker 02', 'electric'),
    Staff('Worker 03', 'plumb'),
    Staff('Worker 04', 'paint'),
  ];
  final nameCtrl = TextEditingController();
  String skill = 'clean';

  String t(String k) => tr(widget.locale, k);

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  void addWorker() {
    var n = nameCtrl.text.trim();
    if (n.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t('fill'))));
      return;
    }
    var base = n;
    var i = 2;
    while (staff.any((w) => w.name == n)) {
      n = '$base ($i)';
      i++;
    }
    setState(() => staff.add(Staff(n, skill)));
    nameCtrl.clear();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(t('added'))));
  }

  Widget metric(String label, String value, IconData icon) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon),
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
            Text(label),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('app')), actions: [
        PopupMenuButton<String>(
          onSelected: (v) => widget.onLocale(Locale(v)),
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'mr', child: Text('मराठी')),
            PopupMenuItem(value: 'hi', child: Text('हिन्दी')),
            PopupMenuItem(value: 'en', child: Text('English')),
          ],
          child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Icon(Icons.language)),
        )
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          Expanded(
              child: metric(
                  t('workers'), staff.length.toString(), Icons.groups)),
          const SizedBox(width: 8),
          Expanded(
              child:
                  metric(t('jobs'), jobs.length.toString(), Icons.assignment)),
        ]),
        const SizedBox(height: 18),
        Text(t('bookings'), style: Theme.of(context).textTheme.titleLarge),
        if (jobs.isEmpty) Text(t('nobookings')),
        ...jobs.map((j) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${j.id} • ${t(j.service)}',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${j.address} • ${j.date} • ${j.phone}'),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        value: j.worker.isEmpty ? null : j.worker,
                        decoration: InputDecoration(labelText: t('assign')),
                        items: staff
                            .map((w) => DropdownMenuItem(
                                value: w.name,
                                child: Text('${w.name} (${t(w.skill)})')))
                            .toList(),
                        onChanged: (v) => setState(() {
                          j.worker = v ?? '';
                          if (j.status == 'new' && j.worker.isNotEmpty) {
                            j.status = 'assigned';
                          }
                        }),
                      ),
                      const SizedBox(height: 6),
                      Text('${t('status')}: ${t(j.status)}'),
                    ]),
              ),
            )),
        const Divider(height: 28),
        Text(t('team'), style: Theme.of(context).textTheme.titleLarge),
        ...staff.map((w) => ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(w.name),
              subtitle: Text(t(w.skill)),
              trailing: Text(t(w.status)),
            )),
        const SizedBox(height: 8),
        Text(t('newworker'), style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
            controller: nameCtrl,
            decoration: InputDecoration(
                labelText: t('name'), border: const OutlineInputBorder())),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: skill,
          decoration: InputDecoration(labelText: t('skill')),
          items: ['clean', 'electric', 'plumb', 'paint', 'ceiling']
              .map((k) => DropdownMenuItem(value: k, child: Text(t(k))))
              .toList(),
          onChanged: (v) => setState(() => skill = v ?? 'clean'),
        ),
        const SizedBox(height: 10),
        FilledButton(onPressed: addWorker, child: Text(t('save'))),
        const SizedBox(height: 20),
      ]),
    );
  }
}
