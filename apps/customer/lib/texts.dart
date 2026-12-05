import 'package:flutter/material.dart';

const _data = {
  'en': {
    'app': 'Pune Service Hub', 'book': 'Book a service', 'skill': 'Trade / skill',
    'clean': 'Flat Cleaning', 'electric': 'Electrician', 'plumb': 'Plumbing',
    'paint': 'Painting', 'ceiling': 'False Ceiling', 'address': 'Service address',
    'phone': 'Mobile number', 'date': 'Preferred date', 'payment': 'Payment preference',
    'owner': 'Pay business', 'direct': 'Pay worker directly', 'submit': 'Create booking',
    'created': 'Booking created', 'bookings': 'My bookings', 'new': 'New',
    'fill': 'Please enter address, valid phone and date.',
  },
  'hi': {
    'app': 'पुणे सर्विस हब', 'book': 'सर्विस बुक करें', 'skill': 'काम / कौशल',
    'clean': 'फ्लैट क्लीनिंग', 'electric': 'इलेक्ट्रीशियन', 'plumb': 'प्लंबिंग',
    'paint': 'पेंटिंग', 'ceiling': 'फॉल्स सीलिंग', 'address': 'काम का पता',
    'phone': 'मोबाइल नंबर', 'date': 'काम की तारीख', 'payment': 'पेमेंट का तरीका',
    'owner': 'बिजनेस को पेमेंट', 'direct': 'कर्मचारी को सीधे पेमेंट', 'submit': 'बुकिंग बनाएं',
    'created': 'बुकिंग बन गई', 'bookings': 'मेरी बुकिंग', 'new': 'नई',
    'fill': 'कृपया पता, सही मोबाइल नंबर और तारीख भरें।',
  },
  'mr': {
    'app': 'पुणे सर्व्हिस हब', 'book': 'सेवा बुक करा', 'skill': 'काम / कौशल्य',
    'clean': 'फ्लॅट क्लिनिंग', 'electric': 'इलेक्ट्रिशियन', 'plumb': 'प्लंबिंग',
    'paint': 'पेंटिंग', 'ceiling': 'फॉल्स सीलिंग', 'address': 'कामाचा पत्ता',
    'phone': 'मोबाईल नंबर', 'date': 'कामाची तारीख', 'payment': 'पेमेंट पद्धत',
    'owner': 'व्यवसायाला पेमेंट', 'direct': 'कामगाराला थेट पेमेंट', 'submit': 'बुकिंग तयार करा',
    'created': 'बुकिंग तयार झाले', 'bookings': 'माझी बुकिंग', 'new': 'नवीन',
    'fill': 'कृपया पत्ता, योग्य मोबाईल नंबर आणि तारीख भरा.',
  },
};

String tr(Locale l, String key) =>
    _data[l.languageCode]?[key] ?? _data['en']![key] ?? key;
