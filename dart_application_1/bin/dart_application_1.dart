class Cup{
  int water=250;  
  void drink(int ml){
    water = water - ml;
  }
}
class Drink{
  void drinkWater(Cup cup, int ml){
    cup.drink(ml);
  }
}


// 2. Реализуйте класс «Шкаф», в состав которого входит несколько
// систем хранения. У пользователя должна быть возможность
// поместить вещи в шкаф и забрать их оттуда. 
enum Storage{
    shelf,
    hanger, 
    box
  }

class Shkaf{
  List <String> shelf = [];
  List <String> hanger = [];
  List <String> box = [];

  void put(Storage st, String clotting){
    if(st == Storage.shelf){
      shelf.add(clotting); 
      print(shelf);
    }else if(st == Storage.hanger){
      hanger.add(clotting); 
      print(hanger);
    }else{
      box.add(clotting); 
      print(box);
    } 
  }
  void take(Storage st, String clotting){ 
    if(st == Storage.shelf){
      shelf.remove(clotting); 
      print("Забрали $clotting");
    }else if(st == Storage.hanger){
      hanger.remove(clotting); 
      print("Забрали $clotting");
    }else if(st == Storage.box){
      box.remove(clotting); 
      print("Забрали $clotting");
    } 
  } 
  void show(Storage st){ 

    if(st == Storage.shelf){
      print("На полке $shelf");
    }else if(st == Storage.hanger){
      print("На вешалке $hanger");
    }else if(st == Storage.box){ 
      print("В ящике $box");
    } 
  }


  }

  
// 3. Реализуйте класс «Гриф» и «Блин». На гриф с левой и с правой
// стороны можно навешивать блины. В конструкторе класса «Гриф»
// передавайте параметр максимальной загрузки грифа по весу. 

class Blin{
  int weight;
  Blin(this.weight); 
} 

class Grif{
  int maxWeight;
  List<int> leftWeights = []; 
  List<int> rightWeights = []; 
  
  Grif(this.maxWeight);
  
  void addLeft(Blin b){
    int currentTotal = totalWeight();
    if(currentTotal + b.weight <= maxWeight){
      leftWeights.add(b.weight); 
      print("Добавлен блин ${b.weight}кг слева");
    } else if(currentTotal + b.weight >= maxWeight){
      print("Превышение максималнього веса");
    }
  }
  
  int totalWeight(){
    int leftSum = 0;
    for(int w in leftWeights){ 
      leftSum += w;
    }
    
    int rightSum = 0;
    for(int w in rightWeights){
      rightSum += w;
    }
    
    return leftSum + rightSum;
  }
}

class Converter {
  double usdToRub = 100;
  
  double convert(double amount, String from, String to) {
    if (from == "usd" && to == "rub") {
      return amount * usdToRub;           // 100 * 100 = 10000
    }
    if (from == "rub" && to == "usd") {
      return amount / usdToRub;           // 10000 / 100 = 100
    }
    return amount;
  }
}
// 5. Посредством дженериков реализуйте класс «Гараж», где можно
// хранить различные объекты. 

class Garage<T> {
  List<T> items = [];
  void add(T item) {
    items.add(item);
    print(items);
  }
  T get(int index) {
    return items[index];
  }
}

// 7. Напишите класс «Автомобиль», для таких состояний, как: стоп,
// ехать, повернуть, используйте перечисления.

enum CarState { 
  stop, 
  go, 
  turn 
  }

class Car {
  CarState state = CarState.stop;
  
  void start() {
    state = CarState.go;
    print("Машина едет");
  }
  
  void stop() {
    state = CarState.stop;
    print("Машина стоит");
  } 
  void turn() {
    state = CarState.turn;
    print("Машина поворачивает");
  }
}

// 8. Напишите базовый класс «Геометрическая фигура» и несколько
// производных классов (прямоугольник, треугольник, окружность и т.
// д.).

abstract class Shape { 
  double getArea();        
} 
 
class Rectangle extends Shape { 
  double width; 
  double height; 
  Rectangle(this.width, this.height); 
  
  @override
  double getArea() {
    return width * height;
  }
}

class Circle extends Shape { 
  double radius; 
  Circle(this.radius); 
  
  @override 
  double getArea() { 
    return 3.14 * radius * radius; 
  } 
} 


// 9. Напишите класс для перевода значения числа из одной системы
// счисления (десятичная, шестнадцатеричная и восьмеричная) в
// другую.

class NumberConverter {
  int number;
  NumberConverter(this.number);
  
  String toBinary() {
    return number.toRadixString(2);
  }
  
  String toHex() {
    return number.toRadixString(16);
  }
  
  String toEight() {
    return number.toRadixString(8);
  }
}

// 10. Напишите класс, который содержит список с геометрическими
// фигурами и позволяет находить фигуру с максимальной площадью.

class Shapes {
  List<Shape> shapes = [];
  
  void add(Shape shape){
    shapes.add(shape);
  }
  
  Shape getMaxArea(){
    Shape maxShape = shapes[0];
    for (var shape in shapes) {
      if (shape.getArea()> maxShape.getArea()) {
        maxShape = shape;
      }
    }
    return maxShape;
  }
}

// 11. Напишите класс «Стол», на который можно ставить различные
// столовые приборы (производные классы от базового) и убирать их
// со стола. 

class Pribor {
  String name;
  Pribor(this.name);
}

class Fork extends Pribor {
  Fork(String name) : super(name);
}

class Spoon extends Pribor {
  Spoon(String name) : super(name);
}

class Knife extends Pribor {
  Knife(String name) : super(name);
}

class Table {
  List<Pribor> pribors = []; 

  void put(Pribor p){ 
    pribors.add(p); 
    print("Поставили ${p.name} на стол"); 
  }
  
  void take(Pribor p){
    pribors.remove(p);
    print("Убрали ${p.name} со стола");
  }
  
  void showAll(){
    print("На столе ${pribors.map((p) => p.name).toList()}");
  }
}

void main(){
  print("Задание1");
  Cup cup = Cup();
  Drink drink = Drink(); 
  print("Было ${cup.water} мл"); 
  drink.drinkWater(cup, 100);
  print("Стало ${cup.water} мл"); 

  print("Задание2"); 
  Shkaf cl = Shkaf(); 
  cl.put(Storage.hanger, "рубашка"); 
  cl.put(Storage.box,"Носки"); 
  cl.put(Storage.shelf,"галстук"); 
  cl.put(Storage.hanger, "пиджак"); 
  cl.take(Storage.box, "Носки"); 
  cl.put(Storage.box,"ремень");
  cl.show(Storage.shelf); 
  cl.show(Storage.hanger); 
  cl.show(Storage.box); 

  print("Задание3"); 
  
  Blin blin1 = Blin(15);
  Blin blin2 = Blin(50); 
  Blin blin3 = Blin(10);
  Grif grif = Grif(50);
  grif.addLeft(blin1); 
  grif.addLeft(blin3); 
  grif.addLeft(blin2); 

  print("Задание4");
  Converter conv = Converter();
  print(conv.convert(100, "usd", "rub"));
  print(conv.convert(10000, "rub", "usd"));
  
  print("Задание5");
  Garage<String> garage = Garage();
  garage.add("машина");
  garage.add("мотоцикл");
  print(garage.get(0));
  
  print("Задание6");
  
  print("Задание7");
  Car car = Car();
  car.start();
  car.stop(); 
  car.turn(); 

  
  print("Задание8");
  Rectangle rect = Rectangle(5, 10);
  Circle circle = Circle(7);
  print(rect.getArea());
  print(circle.getArea()); 
  
  print("Задание9");
  NumberConverter nc = NumberConverter(255);
  print("Двоичная: ${nc.toBinary()}");
  print("Шестнадцатеричная: ${nc.toHex()}");
  print("Восьмеричная: ${nc.toEight()}");
  
  print("Задание10");
  Shapes sh = Shapes();
  sh.add(Rectangle(5, 10));
  sh.add(Circle(7));
  Shape maxShape = sh.getMaxArea();
  print(maxShape.getArea());
  
  print("Задание11");
  Table table = Table();
  Fork fork = Fork("вилка");
  Spoon spoon = Spoon("ложка");
  table.put(fork);
  table.put(spoon);
  table.showAll();
  table.take(fork);
  table.showAll();

} 




