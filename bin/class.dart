import 'package:characters/characters.dart';

void main(){
  statusShow(1);
  statusShow1(Status.processing);
  Days today = Days.wednesday;
  switch (today){
    case Days.monday:
      print("Понедельник, 4 пары");
      break;
    case Days.tuesday:
      print("Вторник, 4 пары");
      break;
    case Days.wednesday:
      print("Среда, 4 пары");
      break;
    case Days.thursday:
      print("Четверг, 3 пары");
      break;
    case Days.friday:
      print("Пятница, 3 пары");
      break;
    case Days.saturday:
      print("Суббота, нет пар");
      break;
    case Days.sunday:
      print("Воскресенье, нет пар");
      break;
  }

  for (var day in Days.values){
    print(day);
    print(day.index);
  }

  String s = "ABC";
  print(s);
  print(s.runes);
  print(s.runes.first.toRadixString(16));

  print(String.fromCharCode(65));

  String smile = "💤";
  print(smile);
  print(smile.runes);
  print(smile.length);

  String family = "👨‍👩‍👧‍👦";
  print(family);
  print(family.runes);
  print(family.length);
  print(family.runes.first.toRadixString(16));

  String f ="\u{1f468}";
  print(f);

  String exhalingFace = '\u{1F62E}\u{200D}\u{1F4A8}';
  print(exhalingFace);
  String heartOnFire = '❤️\u{200D}💥';
  print(heartOnFire);

  print(family.length);
  print(family.runes);
  print(family.characters.length);





}










enum Status{
  processing,
  ready
}

enum Days{
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday;
}





enum Role{
    admin('admin',1),
    user('user',3),
    owner('owner',2);

    final String login;
    final int priority;
    
    const Role(this.login, this.priority);
  }

  enum Trass{
    red,
    yellow,
    green;
    bool get canGo=> this == Trass.green;
  }


void statusShow(int status){
  if(status==1){
    print("Обработка");
  }
  else if (status == 2){
    print("Готово");
  }
}

void statusShow1(Status status){
  if(status==Status.processing){
    print("Обработка");
  }
  else if (status == Status.ready){
    print("Готово");
  }
}
