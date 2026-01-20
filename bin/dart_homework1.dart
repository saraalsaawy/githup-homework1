
void main(List<String> arguments) {
  int swap1=swapNumber(0);
  print(swap1);
  int swap2=swapNumber(1);
  print(swap2);

  bool check1=checkLetters("toosmallword");
  print(check1); 
  bool check2=checkLetters("abcdefghijklmNOPQRSTUVWXYZ");
  print(check2); 
  bool check3=checkLetters("The quick brown fox jumps over three meter and better than a lazy dog");
  print(check3);

  countLetters("mississippi");
  countLetters("successful");
  countLetters("irresistibility");

  countLettersList("mississippi");
  countLettersList("successful");
  countLettersList("irresistibility");
}

int swapNumber(int number){
  if(number==0)
  return 1;
  else 
  return 0;
}

bool checkLetters(String str) {
  str = str.toLowerCase();
  Set<String> letters = {};

  for (int i = 0; i < str.length; i++) {
    String c = str[i];

    if (c.compareTo('a') >= 0 && c.compareTo('z') <= 0) {
      letters.add(c);
    }
  }

  return letters.length==26;
}

void countLetters(String str) {
  Map<String, int> map = {};
  str=str.toLowerCase();

  for (int i = 0; i < str.length; i++) {
    String c = str[i];

    if (c.compareTo('a') >= 0 && c.compareTo('z') <= 0) {
      if (map.containsKey(c)) {
        map[c] = map[c]! + 1;
      } else {
        map[c] = 1;
      }
    }
  }

  print(map);
  }

  void countLettersList(String str) {
    List<int> counts = List.filled(26, 0);
    str = str.toLowerCase();

    for (int i = 0; i < str.length; i++) {
      String c = str[i];

      if (c.compareTo('a') >= 0 && c.compareTo('z') <= 0) {
        int index = c.codeUnitAt(0) - 'a'.codeUnitAt(0);
        counts[index]++;
      }
    }

    String alphabet = 'abcdefghijklmnopqrstuvwxyz';

    for (int i = 0; i < 26; i++) {
      if (counts[i] > 0) {
        print('${alphabet[i]}: ${counts[i]}');
      }
    }

  }
