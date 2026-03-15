// تحويل الأرقام للعربية
String convertToArabicNumber(int number) {
  final eng = number.toString();
  var arabic = '';
  for (var i = 0; i < eng.length; i++) {
    arabic += String.fromCharCode(0x0660 + int.parse(eng[i]));
  }
  return arabic;
}

