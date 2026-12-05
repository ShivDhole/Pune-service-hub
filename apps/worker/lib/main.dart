import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'texts.dart';

void main() => runApp(const WorkerApp());

class WorkerApp extends StatefulWidget {
  const WorkerApp({super.key});
  @override
  State<WorkerApp> createState() => _WorkerAppState();
}

class _WorkerAppState extends State<WorkerApp> {
  Locale locale = const Locale('en');

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pune Service Hub Worker',
        debugShowCheckedModeBanner: false,
        locale: locale,
        supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(
            colorSchemeSeed: const Color(0xFF176B5B), useMaterial3: true),
        home: Root(
            locale: locale, onLocale: (l) => setState(() => locale = l)),
      );
}

class Job {
  Job(this.id, this.service, this.address, this.date);
  final int id;
  final String service, address, date;
  String status = 'assigned';
}

class Root extends StatefulWidget {
  const Root({super.key, required this.locale, required this.onLocale});
  final Locale locale;
  final ValueChanged<Locale> onLocale;
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  bool registered = false;
  String name = '', phone = '', skill = 'clean', selfiePath = '';

  String t(String k) => tr(widget.locale, k);

  PopupMenuButton<String> langMenu() => PopupMenuButton<String>(
        onSelected: (v) => widget.onLocale(Locale(v)),
        itemBuilder: (_) => const [
          PopupMenuItem(value: 'mr', child: Text('मराठी')),
          PopupMenuItem(value: 'hi', child: Text('हिन्दी')),
          PopupMenuItem(value: 'en', child: Text('English')),
        ],
        child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.language)),
      );

  @override
  Widget build(BuildContext context) {
    if (!registered) {
      return SignupPage(
        locale: widget.locale,
        langMenu: langMenu(),
        onDone: (n, p, s, img) => setState(() {
          name = n;
          phone = p;
          skill = s;
          selfiePath = img;
          registered = true;
        }),
      );
    }
    return JobsPage(
      locale: widget.locale,
      langMenu: langMenu(),
      name: name,
      skill: skill,
      selfiePath: selfiePath,
      onEdit: () => setState(() => registered = false),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage(
      {super.key,
      required this.locale,
      required this.langMenu,
      required this.onDone});
  final Locale locale;
  final Widget langMenu;
  final void Function(String, String, String, String) onDone;
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final name = TextEditingController();
  final phone = TextEditingController();
  String skill = 'clean';
  String selfiePath = '';

  String t(String k) => tr(widget.locale, k);

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    super.dispose();
  }

  Future<void> takeSelfie() async {
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
        imageQuality: 70,
        maxWidth: 800,
      );
      if (x != null) setState(() => selfiePath = x.path);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Camera error: $e')));
    }
  }

  void register() {
    if (name.text.trim().isEmpty ||
        phone.text.trim().length < 10 ||
        selfiePath.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t('fill'))));
      return;
    }
    widget.onDone(name.text.trim(), phone.text.trim(), skill, selfiePath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('app')), actions: [widget.langMenu]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(t('signup'), style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Center(
          child: CircleAvatar(
            radius: 60,
            backgroundImage:
                selfiePath.isEmpty ? null : FileImage(File(selfiePath)),
            child: selfiePath.isEmpty
                ? const Icon(Icons.person, size: 60)
                : null,
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: OutlinedButton.icon(
              onPressed: takeSelfie,
              icon: const Icon(Icons.camera_alt),
              label: Text(selfiePath.isEmpty ? t('take') : t('retake'))),
        ),
        const SizedBox(height: 16),
        TextField(
            controller: name,
            decoration: InputDecoration(
                labelText: t('name'), border: const OutlineInputBorder())),
        const SizedBox(height: 10),
        TextField(
            controller: phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
                labelText: t('phone'), border: const OutlineInputBorder())),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: skill,
          decoration: InputDecoration(labelText: t('skill')),
          items: ['clean', 'electric', 'plumb', 'paint', 'ceiling']
              .map((k) => DropdownMenuItem(value: k, child: Text(t(k))))
              .toList(),
          onChanged: (v) => setState(() => skill = v ?? 'clean'),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
            onPressed: register,
            icon: const Icon(Icons.check),
            label: Text(t('register'))),
      ]),
    );
  }
}

class JobsPage extends StatefulWidget {
  const JobsPage(
      {super.key,
      required this.locale,
      required this.langMenu,
      required this.name,
      required this.skill,
      required this.selfiePath,
      required this.onEdit});
  final Locale locale;
  final Widget langMenu;
  final String name, skill, selfiePath;
  final VoidCallback onEdit;
  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  // Sample jobs for testing only. Real jobs will come after Firebase.
  final jobs = <Job>[
    Job(1001, 'clean', 'Flat 402, Kothrud, Pune', '10-12-2026'),
    Job(1002, 'electric', 'Baner Road, Pune', '11-12-2026'),
    Job(1003, 'plumb', 'Hadapsar, Pune', '12-12-2026'),
  ];

  String t(String k) => tr(widget.locale, k);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('app')), actions: [widget.langMenu]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          CircleAvatar(
              radius: 28, backgroundImage: FileImage(File(widget.selfiePath))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${t('hello')}, ${widget.name}',
                      style: Theme.of(context).textTheme.titleLarge),
                  Text(t(widget.skill)),
                ]),
          ),
          TextButton(onPressed: widget.onEdit, child: Text(t('logout'))),
        ]),
        const SizedBox(height: 20),
        Text(t('jobs'), style: Theme.of(context).textTheme.titleLarge),
        if (jobs.isEmpty) Text(t('nojobs')),
        ...jobs.map((j) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t(j.service),
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${j.address} • ${j.date}'),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: j.status,
                        decoration: InputDecoration(labelText: t('status')),
                        items: ['assigned', 'way', 'progress', 'done']
                            .map((s) =>
                                DropdownMenuItem(value: s, child: Text(t(s))))
                            .toList(),
                        onChanged: (v) =>
                            setState(() => j.status = v ?? j.status),
                      ),
                    ]),
              ),
            )),
      ]),
    );
  }
}
