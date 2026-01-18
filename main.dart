
import 'dart:io';
//Osama Abo Jalambo
void main(){

  var pizza = Item(1,"Pizza",35, 1);
  var burger = Item(2,"Burger",25, 4);
  var juice = Item(1,"Juice",10, 3);
//اضافة العناصر للسلة
  var addToCheck = Checkout();
  addToCheck.addItem(pizza);
  addToCheck.addItem(burger);
  addToCheck.addItem(pizza);
  addToCheck.removeItem(1);

  //طباعة

  addToCheck.printCart();
  addToCheck.printInvoice();




}


class Item {
  int id;
  String name;
  double price;
  int qty;


  Item(this.id, this.name, this.price, this.qty);

  void printItem() {
    print(" id => $id name => $name prise =>$price gty = > $qty \n total => ${qty * price}");
  }
}


class Cart{
  List<Item>items =[];

  void addItem(Item item) {
    var e = items.where((i) => i.id == item.id);
    if (e.isNotEmpty) {
      e.first.qty += item.qty;
    } else {
      items.add(item);
    }
  }

  void removeItem(int id) {
    for (int i = 0; i < items.length; i++) {
      if (items[i].id == id) {  items[i].qty -= 1;  if (items[i].qty <= 0) {  items.removeAt(i);}
        break;
      }
    }
  }

  double get subtotal {
    double sum = 0;
    for (var item in items) {
      sum += (item.price * item.qty);
    }
    return sum;
  }

  void printCart() {
    print("all items in cart");
    for (var item in items) {
      item.printItem();
    }
    print("Subtotal = ${subtotal}");
  }

  void clearCart() {
    items.clear();
  }


}



class Checkout extends Cart {
  double deliveryFee = 10; //حق التوصيل

  double get tax => subtotal * 0.10; // بترجع الضريبة 10 %

  double get total => subtotal + tax + deliveryFee;  // مجموعهم

  void printInvoice() {
    print("\nfinal total");
    for (var item in items) {
      item.printItem();
    }
    print("Subtotal : ${subtotal}");
    print("Tax : ${tax}");
    print("delivery : ${deliveryFee}");
    print("total ${total}");
  }
}










