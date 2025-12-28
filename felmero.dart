import 'dart:io';

bool createFile(String fileName) {
  try {
    final file = File(fileName);
    if (!file.existsSync()) {
      file.createSync();
    }
    return true;
  } catch (e) {
    return false;
  }
}

bool deleteFile(String fileName) {
  try {
    final file = File(fileName);
    if (file.existsSync()) {
      file.deleteSync();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

List<String> readFile(String fileName) {
  final file = File(fileName);
  if (!file.existsSync()) return [];
  return file.readAsLinesSync();
}

void printContent(List<String> content) {
  for (var line in content) {
    print(line);
  }
}

void addNumbers(String fileName, List<int> numbers) {
  final file = File(fileName);
  final sink = file.openWrite(mode: FileMode.append);

  for (var number in numbers) {
    sink.writeln(number);
  }

  sink.close();
}

void printNumbers(List<String> content) {
  final numbers = content.map(int.parse).toList();
  numbers.sort();

  for (var number in numbers) {
    print(number);
  }
}

void main() {
  print(
    'players.txt létrehozása: ${createFile("players.txt") ? "sikeres" : "sikertelen"}',
  );
  print(
    'cars.txt létrehozása: ${createFile("cars.txt") ? "sikeres" : "sikertelen"}',
  );

  print(
    'players.txt törlése: ${deleteFile("players.txt") ? "sikeres" : "sikertelen"}',
  );

  print('\nEmployees.txt tartalma (nők, majd férfiak):');
  final employees = readFile('employees.txt');

  final women = employees
      .where((e) => e.toLowerCase().contains('female'))
      .toList();
  final men = employees.where((e) => e.toLowerCase().contains('male')).toList();

  printContent(women);
  printContent(men);

  final numbersToAdd = [8, 0, 5, 1, 3, 2, 11, 19, 1];
  addNumbers('numbers.txt', numbersToAdd);

  print('\nNumbers növekvő sorrendben:');
  final numbersFromFile = readFile('numbers.txt');
  printNumbers(numbersFromFile);
}
