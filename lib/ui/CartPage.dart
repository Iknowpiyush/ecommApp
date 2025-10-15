import 'package:flutter/material.dart';

import '../core/api/get_products_api.dart';
import '../models/product_model.dart';
import 'Homepage.dart';

class CartPage extends StatefulWidget {
  final Map<int, int> counterMap;
  const CartPage({super.key, required this.counterMap});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  List<ProductsModel>? productData;
  // Map<int,int> counterMap = {};
  bool value = false;


  @override
  void initState() {
    // TODO: implement initState
    getProds();
    super.initState();
  }

  getProds() async {
    productData = await ProductApi.getProducts();
    setState(() {

    });
    // log(productData.toString());

  }


  @override
  Widget build(BuildContext context) {
    final items = widget.counterMap.entries
        .where((entry) => entry.value > 0)
        .map((e) => e.key)
        .toList();
    return Scaffold(
        appBar: AppBar(
          title: Text("Shopping Bag"),

          leading: GestureDetector(
              onTap: (){
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back)),
        ),
        body:  Center(
          child: items.isEmpty ?  Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Image.network("https://constant.myntassets.com/checkout/assets/img/empty-bag.png",height: 150,),
              ),
              RichText(
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 2,
                softWrap: true,
                text:  TextSpan(
                    text: "Hey, it feels so light!",
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold
                    ),
                    children: [
                      TextSpan(
                        text: "\n There is nothing in your bag, Let's add some items.",
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w300
                        ),

                      )

                    ]
                ),


              ),
            ],
          ) :
          productData == null ? Center(child: CircularProgressIndicator()):
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {

                  final prodData = productData;
                  final prodId = items[index];
                  // final item = <int,int>{int.parse(productData![index].id.toString()) : 0};
                  // this.counterMap.addEntries(item.entries);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.network("${prodData?[index].image}",
                            height: 70,
                            width: MediaQuery.of(context).size.width * 0.2,
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.8,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text( "${prodData?[index].title}",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black,
                                      overflow: TextOverflow.ellipsis,
                                      fontWeight: FontWeight.bold
                                  )),
                                Text("${prodData?[index].category}",
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w300
                                  ),

                                ),
                                Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Text("\n₹ ${prodData?[index].price}",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.black,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 15),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                          onTap: (){
                                            // _decrementCounter(prodId : prodData?[index].id);
                                          },
                                          child: Icon(Icons.remove_circle_outline)),
                                      Text(
                                        "    ${widget.counterMap[prodId] ?? 0}    ", // Added '?? 0' for a default value if the key isn't found
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold
                                        ),
                                      ),
                                      GestureDetector(
                                          onTap: (){
                                            // _incrementCounter(prodId : prodData?[index].id);
                                          },
                                          child: Icon(Icons.add_circle_outline)),
                                    ],
                                  ),
                                ),
                                Divider()
                              ],
                            ),
                          ),

                        ],
                      ),



                    ],
                  );
                }),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: EdgeInsets.all(10),
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Text("Checkout",style: TextStyle(color: Colors.white),)),
                ),
              )
            ],
          ),
        ),);
  }
}
