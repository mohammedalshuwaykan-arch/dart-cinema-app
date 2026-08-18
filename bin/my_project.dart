import 'dart:io';

void main() {
  // قيمة العمر
  const MINIMUM_AGE = 15;

  // طلب من العميل الاسم
  print("Enter your Name");
  String? customerName = stdin.readLineSync();
  // طلب من العميل العمر
  print("Enter your age");
  int customerAge = int.parse(stdin.readLineSync()!);
  // التحقق من العمر
  String ageAcspt = (MINIMUM_AGE <= customerAge)
      ? "you can buy tiekt"
      : "Sorry, this movie is for ages $MINIMUM_AGE and above";
  String? typTikt;

  if (ageAcspt == "you can buy tiekt") {
    print('\nWelcome! Please choose a ticket type: \n1-VIP\n2-IMAX \n3-Standard');
    typTikt = stdin.readLineSync();
  } else {
    print("We are sorry $ageAcspt");
    return;
  }

  // اختيار نوع التذكرة


  int ticketPrice = 0;
  String ticketType = "";
  switch (typTikt) {
    case "1":
      ticketPrice = 75;
      ticketType = "VIP";
      break;

    case "2":
      ticketPrice= 60;
      ticketType = "IMAX";
      break;
    case "3":
      ticketPrice= 40;
      ticketType = "Standard";
      break;

    default:
      print("Invalid Ticket Type");
      break;
  }

  // قيمة التذكرة
  print("Enter quantity:");
  int quantity = int.parse(stdin.readLineSync()!);
    // احتساب مجموع التذاكر
  int total = quantity * ticketPrice;
    // التحقق من شرط الهدية
  var Gift = (total >= 200) ? "Free Popcorn" : "No Free Popcorn";
  // تجميع المتغيرات لطباعتهم في متغير واحد 
  String Invoice =
      """
    <----------Cinema Ticket---------->
      Name:$customerName
      Ticket Type:$ticketType
      Quantity:$quantity
      Total Price: $total SAR
      Gift: $Gift
      ------------------
    """;

  print(Invoice);
}
