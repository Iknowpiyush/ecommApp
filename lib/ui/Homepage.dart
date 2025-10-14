import 'dart:developer';

import 'package:flutter/material.dart';

import '../core/api/get_products_api.dart';
import '../models/product_model.dart';
import 'CartPage.dart';

Map<int,int> counterMap = {};
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;


  void _incrementCounter({required int? prodId}) {
    debugPrint("prodId => $prodId");
    var value = counterMap[int.parse(prodId.toString())];
    setState(() {
      counterMap[int.parse(prodId.toString())] = (counterMap[prodId] ?? 0) + 1;
    });
    debugPrint("counterMap $counterMap");
  }
  void _decrementCounter({required int? prodId}) {
    setState(() {
      final current = (counterMap[prodId] ?? 0);
      if (current > 0) {
        counterMap[int.parse(prodId.toString())] = current - 1;
      }
    });
  }

  List<ProductsModel>? productData;


  @override
  void initState() {
    // TODO: implement initState
    getProds();
    super.initState();
  }

  getProds() async {
    productData = await ProductApi.getProducts();

    if (productData != null) {
      for (var p in productData!) {
        final id = int.parse(p.id.toString());
        // only set if not present (don't overwrite existing value)
        counterMap.putIfAbsent(id, () => 0);
      }
    }
    setState(() {

    });
    // log(productData.toString());

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.pink,
        leadingWidth: 140,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(widget.title,style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: 20
          ),),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.shopping_bag_outlined,color: Colors.white,),
          ),
        ],
      ),
      body: productData != null ?

      GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 3.5/5,
              crossAxisCount: 2),
          itemCount: productData?.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final prodData = productData;
            // final item = <int,int>{int.parse(productData![index].id.toString()) : 0};
            // counterMap.addEntries(item.entries);
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15,),
                Stack(
                  children: [
                    Image.network("${prodData?[index].image}",
                      height: 140,
                      width: MediaQuery.of(context).size.width * 0.45,
                    ),
                    Positioned(
                      bottom: 5,
                      left: 0,
                      child: Container(
                        padding: EdgeInsets.fromLTRB(7, 2, 7, 2),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text("${prodData?[index].rating?.rate} ",style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold
                            ),),
                            Icon(Icons.star,color: Colors.green,size: 11,),
                            Text(" | "),
                            Text("${prodData?[index].rating?.count} ",style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold
                            ),),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: RichText(
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    maxLines: 2,
                    softWrap: true,
                    text:  TextSpan(
                        text: "${prodData?[index].title}",
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.bold
                        ),
                        children: [
                          TextSpan(
                            text: "\n${prodData?[index].category}",
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w300
                            ),

                          )

                        ]
                    ),


                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                                _decrementCounter(prodId : prodData?[index].id);
                              },
                              child: Icon(Icons.remove_circle_outline)),
                          Text(
                            " ${counterMap[prodData?[index].id] ?? 0} ", // Added '?? 0' for a default value if the key isn't found
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          GestureDetector(
                              onTap: (){
                                _incrementCounter(prodId : prodData?[index].id);
                              },
                              child: Icon(Icons.add_circle_outline)),
                        ],
                      ),
                    ),
                    SizedBox()
                  ],
                ),


              ],
            );
          }
      ) : Center(child: CircularProgressIndicator()),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CartPage(counterMap : counterMap)),
          );
        },
        backgroundColor: Colors.pink,
        tooltip: 'Increment',
        child: const Icon(Icons.shopping_cart,color: Colors.white,),
      ),
    );
  }
}