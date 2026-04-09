import 'package:characters/characters.dart';
import 'dart:io';
import 'dart:math';
void main(List<String> arguments) {
  String? name;
  print("Введите имя:");
  name = stdin.readLineSync();

  print("Генерируем случайное настроение для");

  Random random = Random();
  int moodIndex = random.nextInt(Emojis.values.length);


  print("Привет, $name! Твое настроение сегодня: ${Emojis.values[moodIndex].emoji} ${Emojis.values[moodIndex].description} (энергия: ${moodIndex + 1}/10)");

  print("Хотите просмотреть сложные эмодзи? (да/нет)");
  String? response = stdin.readLineSync()?.toLowerCase();
  if (response == 'да') 
  {
    String complexEmoji = stdin.readLineSync() ?? '';
    displayComplexEmoji(complexEmoji);
    unicodeDisplay(complexEmoji);
  }
  print("Спасибо, приходите снова!");
}


enum Emojis{
  chillFace ("\u{1F610}", "нормальное"),
  slightlyPositiveFace ("\u{1F642}", "лёгкий позитив"),
  pleasedFace ("\u{1F60A}", "довольно спокойно"),
  comfortableFace ("\u{1F60C}", "комфорт и расслабление"),
  goodMoodFace ("\u{1F60F}", "прекрасное"),
  greatMoodFace ("\u{1F603}", "отличное"),
  excellentMoodFace ("\u{1F604}", "превосходное"),
  ecstaticFace ("\u{1F929}", "восторженное"),
  excitedFace ("\u{1F60E}", "взволнованное"),
  overTheMoonFace ("\u{1F92F}", "полный разнос");

  final String emoji;
  final String description;
  const Emojis(this.emoji, this.description);
}

// руна - целое число представляющее собой кодовую точку
// кодовая точка - число представляющее символ в стандарте Unicode
// строка - последовательность символов в UTF-16


void displayComplexEmoji(String emoji) {
  print('Анализ строки "$emoji" ');

  print('${emoji.codeUnits.length} байт в UTF-16');
  print(" - 16-битных единиц: ${emoji.runes.length}");
  print(" - Кодовых точек: ${emoji.characters.length}");
  print(" - Реальных символов: ${emoji.characters.length}");
}

void unicodeDisplay(String emoji) {
  print("Подробный вывод юникода:");
  for (int i = 0; i < emoji.runes.length; i++) {
    int rune = emoji.runes.elementAt(i);
    print("Символ ${i+1} - ${String.fromCharCode(rune)} -> U+${rune.toRadixString(16).toUpperCase()}");
  }
}