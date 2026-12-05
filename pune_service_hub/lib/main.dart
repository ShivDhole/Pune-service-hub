import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const PuneServiceHubApp());

class PuneServiceHubApp extends StatefulWidget {
  const PuneServiceHubApp({super.key});
  @override
  State<PuneServiceHubApp> createState() => _PuneServiceHubAppState();
}

class _PuneServiceHubAppState extends State<PuneServiceHubApp> {
  Locale locale = const Locale('en');
  void setLocale(Locale value) => setState(() => locale = value);

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Pune Service Hub',
    debugShowCheckedModeBanner: false,
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(colorSchemeSeed: const Color(0xFF176B5B), useMaterial3: true),
    home: HomeShell(locale: locale, onLocaleChanged: setLocale),
  );
}

class Copy {
  static const data = {
    'en': {
      'app':'Pune Service Hub','customer':'Customer','worker':'Worker','admin':'Admin',
      'book':'Book a service','clean':'Flat Cleaning','electric':'Electrician','plumb':'Plumbing',
      'paint':'Painting','ceiling':'False Ceiling','address':'Service address','phone':'Mobile number',
      'date':'Preferred date','submit':'Create demo booking','bookings':'Bookings','team':'Team',
      'newworker':'Add worker','name':'Worker name','skill':'Trade / skill','assign':'Assign worker',
      'status':'Job status','available':'Available','busy':'Busy','new':'New','assigned':'Assigned',
      'way':'On the way','progress':'In progress','done':'Completed','payment':'Payment preference',
      'owner':'Pay business','direct':'Pay worker directly','created':'Demo booking created',
      'demo':'Starter demo: data is stored only in memory on this device. No real booking, login, payment or cloud sync yet.',
      'empty':'No jobs assigned to this worker yet.','all':'All','save':'Add worker',
      'workers':'Registered workers','jobs':'Bookings','role':'Choose app view',
    },
    'hi': {
      'app':'पुणे सर्विस हब','customer':'ग्राहक','worker':'कर्मचारी','admin':'एडमिन',
      'book':'सर्विस बुक करें','clean':'फ्लैट क्लीनिंग','electric':'इलेक्ट्रीशियन','plumb':'प्लंबिंग',
      'paint':'पेंटिंग','ceiling':'फॉल्स सीलिंग','address':'काम का पता','phone':'मोबाइल नंबर',
      'date':'काम की तारीख','submit':'डेमो बुकिंग बनाएं','bookings':'बुकिंग','team':'टीम',
      'newworker':'कर्मचारी जोड़ें','name':'कर्मचारी का नाम','skill':'काम / कौशल','assign':'कर्मचारी को काम दें',
      'status':'काम की स्थिति','available':'उपलब्ध','busy':'व्यस्त','new':'नई','assigned':'काम दिया गया',
      'way':'रास्ते में','progress':'काम जारी','done':'पूरा हुआ','payment':'पेमेंट का तरीका',
      'owner':'बिजनेस को पेमेंट','direct':'कर्मचारी को सीधे पेमेंट','created':'डेमो बुकिंग बन गई',
      'demo':'शुरुआती डेमो: डेटा केवल इसी डिवाइस की मेमोरी में है। अभी असली बुकिंग, लॉगिन, पेमेंट या क्लाउड सिंक नहीं है।',
      'empty':'इस कर्मचारी को अभी कोई काम नहीं मिला।','all':'सभी','save':'कर्मचारी जोड़ें',
      'workers':'रजिस्टर्ड कर्मचारी','jobs':'बुकिंग','role':'ऐप का हिस्सा चुनें',
    },
    'mr': {
      'app':'पुणे सर्व्हिस हब','customer':'ग्राहक','worker':'कामगार','admin':'अ‍ॅडमिन',
      'book':'सेवा बुक करा','clean':'फ्लॅट क्लिनिंग','electric':'इलेक्ट्रिशियन','plumb':'प्लंबिंग',
      'paint':'पेंटिंग','ceiling':'फॉल्स सीलिंग','address':'कामाचा पत्ता','phone':'मोबाईल नंबर',
      'date':'कामाची तारीख','submit':'डेमो बुकिंग तयार करा','bookings':'बुकिंग','team':'टीम',
      'newworker':'कामगार जोडा','name':'कामगाराचे नाव','skill':'काम / कौशल्य','assign':'कामगाराला काम द्या',
      'status':'कामाची स्थिती','available':'उपलब्ध','busy':'व्यस्त','new':'नवीन','assigned':'काम दिले',
      'way':'रस्त्यात','progress':'काम सुरू','done':'पूर्ण झाले','payment':'पेमेंट पद्धत',
      'owner':'व्यवसायाला पेमेंट','direct':'कामगाराला थेट पेमेंट','created':'डेमो बुकिंग तयार झाले',
      'demo':'सुरुवातीचा डेमो: डेटा फक्त या डिव्हाइसच्या मेमरीमध्ये आहे. अजून खरे बुकिंग, लॉगिन, पेमेंट किंवा क्लाउड सिंक नाही.',
      'empty':'या कामगाराला अजून काम दिलेले नाही.','all':'सर्व','save':'कामगार जोडा',
      'workers':'नोंदणीकृत कामगार','jobs':'बुकिंग','role':'अ‍ॅपचा विभाग निवडा',
    }
  };
  static String t(Locale l, String key) => data[l.languageCode]?[key] ?? data['en']![key] ?? key;
}

class Job {
  Job(this.id, this.service, this.address, this.date, this.phone, this.payment);
  final int id;
  final String service, address, date, phone, payment;
  String worker = '';
  String status = 'new';
}

class Staff {
  Staff(this.name, this.skill);
  final String name, skill;
  String status = 'available';
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.locale, required this.onLocaleChanged});
  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  String view = 'customer';
  final jobs = <Job>[];
  final staff = <Staff>[
    Staff('Worker 01','Cleaning'), Staff('Worker 02','Electrician'),
    Staff('Worker 03','Plumbing'), Staff('Worker 04','Painting'),
  ];
  int nextId = 1001;
  String selectedWorker = 'Worker 01';

  String t(String key) => Copy.t(widget.locale, key);
  String serviceName(String key) => t(key);
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final title = t('app');
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: [
        PopupMenuButton<String>(
          tooltip: 'Language',
          onSelected: (v) => widget.onLocaleChanged(Locale(v)),
          itemBuilder: (_) => const [
            PopupMenuItem(value:'mr', child:Text('मराठी')),
            PopupMenuItem(value:'hi', child:Text('हिन्दी')),
            PopupMenuItem(value:'en', child:Text('English')),
          ],
          child: const Padding(padding: EdgeInsets.symmetric(horizontal:16), child: Icon(Icons.language)),
        )
      ]),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment(value:'customer', label:Text(t('customer')), icon:const Icon(Icons.home_outlined)),
              ButtonSegment(value:'worker', label:Text(t('worker')), icon:const Icon(Icons.engineering_outlined)),
              ButtonSegment(value:'admin', label:Text(t('admin')), icon:const Icon(Icons.dashboard_outlined)),
            ],
            selected: {view}, onSelectionChanged: (s) => setState(()=>view=s.first),
          ),
        ),
        Expanded(child: view=='customer' ? customerView() : view=='worker' ? workerView() : adminView()),
      ]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: Text(t('demo'), style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
      ),
    );
  }

  Widget customerView() {
    final address = TextEditingController();
    final phone = TextEditingController();
    final date = TextEditingController();
    String service = 'clean', payment = 'owner';
    return StatefulBuilder(builder: (context, localSet) => ListView(padding: const EdgeInsets.all(16), children: [
      Text(t('book'), style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height:12),
      DropdownButtonFormField<String>(
        value:service, decoration:InputDecoration(labelText:t('skill')),
        items:['clean','electric','plumb','paint','ceiling'].map((k)=>DropdownMenuItem(value:k,child:Text(serviceName(k)))).toList(),
        onChanged:(v)=>localSet(()=>service=v ?? 'clean'),
      ),
      const SizedBox(height:10),
      TextField(controller:address, decoration:InputDecoration(labelText:t('address'), border:const OutlineInputBorder())),
      const SizedBox(height:10),
      TextField(controller:phone, keyboardType:TextInputType.phone, decoration:InputDecoration(labelText:t('phone'), border:const OutlineInputBorder())),
      const SizedBox(height:10),
      TextField(controller:date, decoration:InputDecoration(labelText:t('date'), hintText:'DD-MM-YYYY', border:const OutlineInputBorder())),
      const SizedBox(height:10),
      DropdownButtonFormField<String>(
        value:payment, decoration:InputDecoration(labelText:t('payment')),
        items:[DropdownMenuItem(value:'owner',child:Text(t('owner'))),DropdownMenuItem(value:'direct',child:Text(t('direct')))],
        onChanged:(v)=>localSet(()=>payment=v ?? 'owner'),
      ),
      const SizedBox(height:14),
      FilledButton.icon(onPressed:(){
        if(address.text.trim().isEmpty || phone.text.trim().length<10 || date.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Please enter address, valid phone and date.'))); return;
        }
        setState(()=>jobs.insert(0,Job(nextId++,service,address.text.trim(),date.text.trim(),phone.text.trim(),payment)));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(t('created'))));
        address.clear(); phone.clear(); date.clear();
      }, icon:const Icon(Icons.add_task), label:Text(t('submit'))),
      const SizedBox(height:20),
      Text(t('bookings'),style:Theme.of(context).textTheme.titleLarge),
      ...jobs.map((j)=>Card(child:ListTile(title:Text(serviceName(j.service)),subtitle:Text('${j.address} • ${j.date}'),trailing:Text(j.status)))),
    ]));
  }

  Widget workerView() {
    final names = staff.map((w)=>w.name).toList();
    if (!names.contains(selectedWorker) && names.isNotEmpty) selectedWorker=names.first;
    final assigned = jobs.where((j)=>j.worker==selectedWorker).toList();
    return ListView(padding:const EdgeInsets.all(16),children:[
      Text(t('worker'),style:Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height:10),
      DropdownButtonFormField<String>(value:names.isEmpty?null:selectedWorker, decoration:const InputDecoration(labelText:'Demo worker account'),
        items:names.map((n)=>DropdownMenuItem(value:n,child:Text(n))).toList(),onChanged:(v)=>setState(()=>selectedWorker=v??selectedWorker)),
      const SizedBox(height:12),
      if(assigned.isEmpty) Text(t('empty')),
      ...assigned.map((j)=>Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(serviceName(j.service),style:Theme.of(context).textTheme.titleMedium),
        Text('${j.address} • ${j.date}'),
        const SizedBox(height:8),
        DropdownButtonFormField<String>(value:j.status,decoration:InputDecoration(labelText:t('status')),
          items:[('assigned','assigned'),('way','way'),('progress','progress'),('done','done')].map((e)=>DropdownMenuItem(value:e.$1,child:Text(t(e.$2)))).toList(),
          onChanged:(v)=>setState(()=>j.status=v??j.status)),
      ])))),
    ]);
  }

  Widget adminView() {
    final name = TextEditingController();
    String skill='Cleaning';
    return StatefulBuilder(builder:(context,localSet)=>ListView(padding:const EdgeInsets.all(16),children:[
      Text(t('admin'),style:Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height:12),
      Row(children:[
        Expanded(child:_metric(t('workers'),staff.length.toString(),Icons.groups)),
        const SizedBox(width:8),
        Expanded(child:_metric(t('jobs'),jobs.length.toString(),Icons.assignment)),
      ]),
      const SizedBox(height:18),
      Text(t('bookings'),style:Theme.of(context).textTheme.titleLarge),
      if(jobs.isEmpty) const Text('No bookings yet. Create one in Customer view.'),
      ...jobs.map((j)=>Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('${j.id} • ${serviceName(j.service)}',style:Theme.of(context).textTheme.titleMedium),
        Text('${j.address} • ${j.date} • ${j.phone}'),
        DropdownButtonFormField<String>(
          value:j.worker.isEmpty?null:j.worker, decoration:InputDecoration(labelText:t('assign')),
          items:staff.map((w)=>DropdownMenuItem(value:w.name,child:Text('${w.name} (${w.skill})'))).toList(),
          onChanged:(v)=>setState(()=>j.worker=v??''),
        ),
        const SizedBox(height:6),
        Text('${t('status')}: ${j.status}'),
      ])))),
      const Divider(height:28),
      Text(t('team'),style:Theme.of(context).textTheme.titleLarge),
      ...staff.map((w)=>ListTile(leading:const CircleAvatar(child:Icon(Icons.person)),title:Text(w.name),subtitle:Text(w.skill),trailing:Text(w.status))),
      const SizedBox(height:8),
      Text(t('newworker'),style:Theme.of(context).textTheme.titleMedium),
      TextField(controller:name,decoration:InputDecoration(labelText:t('name'),border:const OutlineInputBorder())),
      const SizedBox(height:8),
      DropdownButtonFormField<String>(value:skill,decoration:InputDecoration(labelText:t('skill')),
        items:['Cleaning','Electrician','Plumbing','Painting','False Ceiling'].map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),
        onChanged:(v)=>localSet(()=>skill=v??'Cleaning')),
      const SizedBox(height:8),
      FilledButton(onPressed:(){
        if(name.text.trim().isEmpty)return;
        setState(()=>staff.add(Staff(name.text.trim(),skill)));
        name.clear(); localSet(()=>{});
      },child:Text(t('save'))),
    ]));
  }

  Widget _metric(String label,String value,IconData icon)=>Card(child:Padding(
    padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Icon(icon),Text(value,style:Theme.of(context).textTheme.headlineMedium),Text(label),
    ]),
  ));
}
