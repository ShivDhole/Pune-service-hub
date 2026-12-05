import 'package:flutter/material.dart';

const _data = {
  'en': {
    'app': 'Pune Service Hub Admin', 'workers': 'Workers', 'jobs': 'Bookings',
    'bookings': 'All bookings', 'nobookings': 'No bookings yet.',
    'assign': 'Assign worker', 'status': 'Status', 'team': 'Team',
    'newworker': 'Add worker', 'name': 'Worker name', 'skill': 'Trade / skill',
    'save': 'Add worker', 'available': 'Available', 'busy': 'Busy',
    'new': 'New', 'assigned': 'Assigned', 'way': 'On the way',
    'progress': 'In progress', 'done': 'Completed', 'clean': 'Flat Cleaning',
    'electric': 'Electrician', 'plumb': 'Plumbing', 'paint': 'Painting',
    'ceiling': 'False Ceiling', 'fill': 'Please enter worker name.',
    'added': 'Worker added',
  },
  'hi': {
    'app': 'पुणे सर्विस हब एडमिन', 'workers': 'कर्मचारी', 'jobs': 'बुकिंग',
    'bookings': 'सभी बुकिंग', 'nobookings': 'अभी कोई बुकिंग नहीं।',
    'assign': 'कर्मचारी को काम दें', 'status': 'स्थिति', 'team': 'टीम',
    'newworker': 'कर्मचारी जोड़ें', 'name': 'कर्मचारी का नाम', 'skill': 'काम / कौशल',
    'save': 'कर्मचारी जोड़ें', 'available': 'उपलब्ध', 'busy': 'व्यस्त',
    'new': 'नई', 'assigned': 'काम दिया गया', 'way': 'रास्ते में',
    'progress': 'काम जारी', 'done': 'पूरा हुआ', 'clean': 'फ्लैट क्लीनिंग',
    'electric': 'इलेक्ट्रीशियन', 'plumb': 'प्लंबिंग', 'paint': 'पेंटिंग',
    'ceiling': 'फॉल्स सीलिंग', 'fill': 'कृपया कर्मचारी का नाम भरें।',
    'added': 'कर्मचारी जुड़ गया',
  },
  'mr': {
    'app': 'पुणे सर्व्हिस हब अ‍ॅडमिन', 'workers': 'कामगार', 'jobs': 'बुकिंग',
    'bookings': 'सर्व बुकिंग', 'nobookings': 'अजून बुकिंग नाही.',
    'assign': 'कामगाराला काम द्या', 'status': 'स्थिती', 'team': 'टीम',
    'newworker': 'कामगार जोडा', 'name': 'कामगाराचे नाव', 'skill': 'काम / कौशल्य',
    'save': 'कामगार जोडा', 'available': 'उपलब्ध', 'busy': 'व्यस्त',
    'new': 'नवीन', 'assigned': 'काम दिले', 'way': 'रस्त्यात',
    'progress': 'काम सुरू', 'done': 'पूर्ण झाले', 'clean': 'फ्लॅट क्लिनिंग',
    'electric': 'इलेक्ट्रिशियन', 'plumb': 'प्लंबिंग', 'paint': 'पेंटिंग',
    'ceiling': 'फॉल्स सीलिंग', 'fill': 'कृपया कामगाराचे नाव भरा.',
    'added': 'कामगार जोडला',
  },
};

String tr(Locale l, String key) =>
    _data[l.languageCode]?[key] ?? _data['en']![key] ?? key;
