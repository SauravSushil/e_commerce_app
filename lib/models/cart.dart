import 'package:e_commerce_app/models/shoe.dart';
import 'package:flutter/cupertino.dart';

class Cart extends ChangeNotifier{
  // list of shoes on sale
  List<Shoe> shoeShop = [
    Shoe(
        name: 'Air Max',
        price: '250',
        imagePath: 'lib/images/air-max.png',
        description: 'Made for champions'
    ),
    Shoe(
        name: 'Air Jordans',
        price: '300',
        imagePath: 'lib/images/red-and-white.webp',
        description: 'Worn by Jordan'
    ),
    Shoe(
        name: 'Zoom',
        price: '165',
        imagePath: 'lib/images/Green shoe.jpeg',
        description: 'Made for athletes'
    ),
    Shoe(
        name: 'Skate Sneakers',
        price: '125',
        imagePath: 'lib/images/sneakers-skate-shoe.png',
        description: 'Made for skaters'
    ),
  ];

  // list of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }
}
