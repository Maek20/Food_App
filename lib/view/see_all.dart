// ignore_for_file: unnecessary_string_interpolations, must_be_immutable, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foods_app/bloc/cart/cart_bloc.dart';
import 'package:foods_app/models/category.dart';
import 'package:foods_app/models/foods.dart';
import 'package:foods_app/service/food_services.dart';
import 'package:foods_app/view/detail_screen.dart';
import 'package:foods_app/view/filter_products.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

class SeeAll extends StatelessWidget {
  String categoryname;
  SeeAll({super.key, required this.categoryname});
  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartBloc>();
    return Scaffold(
      appBar: AppBar(
        title: Text("All Foods", style: TextStyle(fontWeight: FontWeight.w500)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: FoodServices.getFood(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("${snapshot.error.toString()}"));
            }
            if (!snapshot.hasData) {
              return Center(child: Text("No data"));
            }
            return Column(
              children: [
                SizedBox(
                  height: 70,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: category.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FilterProducts(
                                  categoryname: category[index].name,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            width: 125,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.grey.withOpacity(0.4),
                              ),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "${category[index].image}",
                                  width: 50,
                                  height: 50,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "${category[index].name}",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 3,
                    crossAxisSpacing: 3,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final items = snapshot.data![index];
                    return Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: ((context) =>
                                  DetailScreen(foods: items)),
                            ),
                          );
                        },
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(color: Colors.grey, blurRadius: 1.5),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Image.network(
                                    "${items.img}",
                                    width: 120,
                                    height: 120,
                                  ),
                                ),
                                Text(
                                  "${items.name}",
                                  style: GoogleFonts.monomakh(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                  maxLines: 1,
                                ),

                                Row(
                                  children: [
                                    Text(
                                      "\$${items.price}",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17,
                                      ),
                                    ),
                                    Spacer(),
                                    IconButton(
                                      onPressed: () {
                                        cart.add(
                                          Addtocart(
                                            items: Foods(
                                              id: items.id,
                                              name: items.name,
                                              price: items.price,
                                              qty: items.qty,
                                              img: items.img,
                                              description: items.description,
                                              category: items.category,
                                              special: items.special,
                                            ),
                                            count: 0,
                                          ),
                                        );
                                        QuickAlert.show(
                                          context: context,
                                          type: QuickAlertType.success,
                                          title: 'Cart',
                                          text: 'Your foods Added Success',
                                          onConfirmBtnTap: () {
                                            Navigator.pop(
                                              context,
                                            ); // close alert
                                          },
                                        );
                                      },
                                      icon: Icon(
                                        Icons.add_circle_outline,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
