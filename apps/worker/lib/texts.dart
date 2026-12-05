import 'package:flutter/material.dart';

const _data = {
  'en': {
    'app': 'Pune Service Hub Worker', 'signup': 'Worker registration',
    'name': 'Full name', 'phone': 'Mobile number', 'selfie': 'Selfie photo',
    'take': 'Take selfie', 'retake': 'Retake selfie', 'register': 'Register',
    'fill': 'Please enter name, valid mobile number and take a selfie.',
    'skill': 'Your trade / skill', 'clean': 'Flat Cleaning',
    'electric': 'Electrician', 'plumb': 'Plumbing', 'paint': 'Painting',
    'ceiling': 'False Ceiling', 'jobs': 'My jobs', 'nojobs': 'No jobs yet.',
    'status': 'Job status', 'assigned': 'Assigned', 'way': 'On the way',
    'progress': 'In progress', 'done': 'Completed', 'hello': 'Hello',
    'logout': 'Edit profile',
  },
  'hi': {
    'app': 'पुणे सर्विस हब कर्मचारी', 'signup': 'कर्मचारी रजिस्ट्रेशन',
    'name': 'पूरा नाम', 'phone': 'मोबाइल नंबर', 'selfie': 'सेल्फी फोटो',
    'take': 'सेल्फी लें', 'retake': 'दोबारा सेल्फी लें', 'register': 'रजिस्टर करें',
    'fill': 'कृपया नाम, सही मोबाइल नंबर भरें और सेल्फी लें।',
    'skill': 'आपका काम / कौशल', 'clean': 'फ्लैट क्लीनिंग',
    'electric': 'इलेक्ट्रीशियन', 'plumb': 'प्लंबिंग', 'paint': 'पेंटिंग',
    'ceiling': 'फॉल्स सीलिंग', 'jobs': 'मेरे काम', 'nojobs': 'अभी कोई काम नहीं।',
    'status': 'काम की स्थिति', 'assigned': 'काम मिला', 'way': 'रास्ते में',
    'progress': 'काम जारी', 'done': 'पूरा हुआ', 'hello': 'नमस्ते',
    'logout': 'प्रोफाइल बदलें',
  },
  'mr': {
    'app': 'पुणे सर्व्हिस हब कामगार', 'signup': 'कामगार नोंदणी',
    'name': 'पूर्ण नाव', 'phone': 'मोबाईल नंबर', 'selfie': 'सेल्फी फोटो',
    'take': 'सेल्फी घ्या', 'retake': 'पुन्हा सेल्फी घ्या', 'register': 'नोंदणी करा',
    'fill': 'कृपया नाव, योग्य मोबाईल नंबर भरा आणि सेल्फी घ्या.',
    'skill': 'तुमचे काम / कौशल्य', 'clean': 'फ्लॅट क्लिनिंग',
    'electric': 'इलेक्ट्रिशियन', 'plumb': 'प्लंबिंग', 'paint': 'पेंटिंग',
    'ceiling': 'फॉल्स सीलिंग', 'jobs': 'माझी कामे', 'nojobs': 'अजून काम नाही.',
    'status': 'कामाची स्थिती', 'assigned': 'काम मिळाले', 'way': 'रस्त्यात',
    'progress': 'काम सुरू', 'done': 'पूर्ण झाले', 'hello': 'नमस्कार',
    'logout': 'प्रोफाइल बदला',
  },
};

String tr(Locale l, String key) =>
    _data[l.languageCode]?[key] ?? _data['en']![key] ?? key;
