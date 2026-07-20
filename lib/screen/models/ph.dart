enum Photo {
  number1(image: "assets2/images/102.png"),
  number2(image: "assets2/images/103.png"),
  number3(image: "assets2/images/104.png"),
  number4(image: "assets2/images/136.png"),
  number5(image: "assets2/images/167.png");

  const Photo({required this.image});

  final String image;
}

class Information {
  Information({
    required this.FirstandLastName,
    required this.Nickname,
    required this.Age,
    required this.hometown,
    required this.Favoritefood,
    required this.Favoriteactivities,
    required this.photo,
  });

  String FirstandLastName;
  String Nickname;
  int Age;
  String hometown;
  String Favoritefood;
  String Favoriteactivities;
  Photo photo;
}

List<Information> emp = [
  Information(
    FirstandLastName: "นายกฤติน สิทธิสงค์",
    Nickname: "บอส",
    Age: 20,
    hometown: "หัวหิน",
    Favoritefood: "ไส้กรอก",
    Favoriteactivities: "เล่นเกม",
    photo: Photo.number1,
  ),

  Information(
    FirstandLastName: "กฤตภาส สิทธิสงค์",
    Nickname: "บูม",
    Age: 20,
    hometown: "หัวหิน",
    Favoritefood: "ผัดกระเพราหมู",
    Favoriteactivities: "เล่นเกม",
    photo: Photo.number2,
  ),
  Information(
    FirstandLastName: "พงษ์พิพัฒน์ ศศิธร",
    Nickname: "พัดลม",
    Age: 20,
    hometown: "ทับสะแก",
    Favoritefood: "มาม่าที่โซเดียมเยอะๆ",
    Favoriteactivities: "เล่นคนเดียว",
    photo: Photo.number4,
  ),

];