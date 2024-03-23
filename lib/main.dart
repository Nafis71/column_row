import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Column Row App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromRGBO(215, 15, 100,100)),
        useMaterial3: true,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget{
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Panda",style: TextStyle(
          color: Colors.white,
          fontSize: 18
        ),),
        leading: const Icon(Icons.fastfood_outlined,color: Colors.white,size: 30,),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(onPressed:purchase, icon: const Icon(Icons.shopping_basket,color: Colors.white,))
        ],
        elevation: 1,
      ),
      body: const SizedBox(
        height: 180,
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                 children: [
                   Column(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       Text("Pizzaburg",style: TextStyle(
                         fontWeight: FontWeight.bold
                       ),),
                       SizedBox(
                         width: 190,
                        child: Text("Order your food or groceries from Pizza Burg - Mirpur in Dhaka ✓ Delivery to your home or office ✓ Check full menu and items ✓ Safe & easy payment",
                        maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.justify,
                        ),
                       )
                     ],
                   ),
                   Column(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       Image(image: AssetImage("images/pizzaburg.png"),width: 180,height: 180,fit: BoxFit.scaleDown,)
                     ],
                   ),
                 ],
               ),
                
            ]
          )
      )
    );
  }
  void purchase(){

  }
}