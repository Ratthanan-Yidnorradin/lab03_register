
String? validateName(String? value) {
  final text = value?.trim() ?? '';

  if (text.isEmpty) return 'Required';
  if (text.length > 50) return 'Max 50 characters';

  return null;
}

final _digits = RegExp(r'^\d+$');

String? validateStudentId(String? value) {
  final text = value?.trim() ?? '';

  if (text.isEmpty) return 'Required';
  if (!_digits.hasMatch(text)) return 'Digits only';
  if (text.length < 7 || text.length > 10) {
    return 'Must be 7–10 digits';
  }

  return null;
}


String? validateEmail(String? value) {
  return null;
}

String? validateYear(String? value) {
  return null;
}
