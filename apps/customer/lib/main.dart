import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'texts.dart';

void main() => runApp(const CustomerApp());

class CustomerApp extends StatefulWidget {
  const CustomerApp({super.key});
  @override
  State<CustomerApp> createState() => _CustomerAppState();
}

class _CustomerAppState extends State<CustomerApp> {
  Locale locale = const Locale('en');

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pune Service Hub',
        debugShowCheckedModeBanner: false,
        locale: locale,
        supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(
            colorSchemeSeed: const Color(0xFF176B5B), useMaterial3: true),
        home: BookingPage(
            locale: locale, onLocale: (l) => setState(() => locale = l)),
      );
}

class Job {
  Job(this.id, this.service, this.address, this.date);
  final int id;
  final String service, address, date;
  String status = 'new';
}

class BookingPage extends StatefulWidget {
  const BookingPage({super.key, required this.locale, required this.onLocale});
  final Locale locale;
  final ValueChanged<Locale> onLocale;
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final address = TextEditingController();
  final phone = TextEditingController();
  final date = TextEditingController();
  final jobs = <Job>[];
  String service = 'clean';
  String payment = 'owner';
  int nextId = 1001;

  String t(String k) => tr(widget.locale, k);

  @override
  void dispose() {
    address.dispose();
    phone.dispose();
    date.dispose();
    super.dispose();
  }

  void submit() {
    if (address.text.trim().isEmpty ||
        phone.text.trim().length < 10 ||
        date.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t('fill'))));
      return;
    }
    setState(() => jobs.insert(
        0, Job(nextId++, service, address.text.trim(), date.text.trim())));
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(t('created'))));
    address.clear();
    phone.clear();
    date.clear();
  }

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
        Text(t('book'), style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: service,
          decoration: InputDecoration(labelText: t('skill')),
          items: ['clean', 'electric', 'plumb', 'paint', 'ceiling']
              .map((k) => DropdownMenuItem(value: k, child: Text(t(k))))
              .toList(),
          onChanged: (v) => setState(() => service = v ?? 'clean'),
        ),
        const SizedBox(height: 10),
        TextField(
            controller: address,
            decoration: InputDecoration(
                labelText: t('address'), border: const OutlineInputBorder())),
        const SizedBox(height: 10),
        TextField(
            controller: phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
                labelText: t('phone'), border: const OutlineInputBorder())),
        const SizedBox(height: 10),
        TextField(
            controller: date,
            decoration: InputDecoration(
                labelText: t('date'),
                hintText: 'DD-MM-YYYY',
                border: const OutlineInputBorder())),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: payment,
          decoration: InputDecoration(labelText: t('payment')),
          items: [
            DropdownMenuItem(value: 'owner', child: Text(t('owner'))),
            DropdownMenuItem(value: 'direct', child: Text(t('direct'))),
          ],
          onChanged: (v) => setState(() => payment = v ?? 'owner'),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
            onPressed: submit,
            icon: const Icon(Icons.add_task),
            label: Text(t('submit'))),
        const SizedBox(height: 20),
        Text(t('bookings'), style: Theme.of(context).textTheme.titleLarge),
        ...jobs.map((j) => Card(
            child: ListTile(
                title: Text(t(j.service)),
                subtitle: Text('${j.address} • ${j.date}'),
                trailing: Text(t(j.status))))),
      ]),
    );
  }
}
