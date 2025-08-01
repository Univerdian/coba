import 'package:coba/components/button.dart';
import 'package:coba/model/shop.dart';
import 'package:coba/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../model/food.dart';

class Foodetailspage extends StatefulWidget {
  final Food food;
  const Foodetailspage({super.key, required this.food});

  @override
  State<Foodetailspage> createState() => _FoodetailspageState();
}

class _FoodetailspageState extends State<Foodetailspage> {
  //quantity
  int quantitycount = 0;

  //decrement quantity
  void decrementquantity() {
    setState(() {
      if (quantitycount > 0) {
        quantitycount--;
      }
    });
  }

  //increment quantity
  void incrementquantity() {
    setState(() {
      quantitycount++;
    });
  }

  //addtocart
  void addtocart() {
    if (quantitycount > 0) {
      //get access to the shop
      final shop = context.read<Shop>();

      //add to cart
      shop.addtocart(widget.food, quantitycount);
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle_outline, color: Colors.green, size: 60),
                const SizedBox(height: 15),
                const Text(
                  'Berhasil Ditambahkan',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Item telah berhasil ditambahkan ke keranjang Anda.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          //food detail
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: ListView(
                children: [
                  //image
                  Image.asset(widget.food.imagepath, height: 200),
                  const SizedBox(height: 25),
                  //rating
                  Row(
                    children: [
                      //star
                      Icon(Icons.star, color: Colors.yellow[800], size: 25),
                      const SizedBox(width: 5),
                      //ratingnumber
                      Text(
                        widget.food.rating,
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  //foodname
                  Text(
                    widget.food.name,
                    style: GoogleFonts.dmSerifDisplay(fontSize: 28),
                  ),
                  const SizedBox(height: 25),

                  //description
                  Text(
                    'description',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    widget.food.description,
                    style: TextStyle(color: Colors.grey[900], fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          //price+quantity + add to cart
          Container(
            color: primary,
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                //price+quantity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //price
                    Text(
                      widget.food.price,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    //quantity
                    Row(
                      children: [
                        //- button
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 118, 38, 96),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: decrementquantity,
                            color: Colors.white,
                            icon: Icon(Icons.remove),
                          ),
                        ),

                        //quantity cont
                        SizedBox(
                          width: 30,
                          child: Center(
                            child: Text(
                              quantitycount.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),

                        //+ button
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 118, 38, 96),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: incrementquantity,
                            color: Colors.white,
                            icon: Icon(Icons.add),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                //add to cart
                MyButton(text: 'Add To Cart', ontap: addtocart),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
