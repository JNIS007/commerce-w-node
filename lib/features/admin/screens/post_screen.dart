import 'package:amazonclonewithadmin/common/widgets/loader.dart';
import 'package:amazonclonewithadmin/features/account/widgets/single_product.dart';
import 'package:amazonclonewithadmin/features/admin/screens/add_product_screen.dart';
import 'package:amazonclonewithadmin/features/admin/services/admin_services.dart';
import 'package:amazonclonewithadmin/models/product_model.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  List<ProductModel>? products;
  final AdminServices adminServices = AdminServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchAllProducts();
  }

  void fetchAllProducts() async {
   products = await adminServices.getAllProducts(context);
    setState(() {});
  }

  void navigateToAddProduct() {
    Navigator.pushNamed(context, AddProductScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return products == null
        ? Loader()
        : Scaffold(
          
            body: GridView.builder(
              itemCount: products!.length,
               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2), 
            itemBuilder: (context, index) {
              final productData = products![index];
              return Column(
                children: [
                  SizedBox(height: 140,
                  child: SingleProduct(image: productData.images[0]),),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(child: Text(productData.name, overflow: TextOverflow.ellipsis, maxLines: 2,),
                        
                    
                      ),    
                      IconButton(onPressed: () {}, icon: Icon(Icons.delete_outline)),
                    
                  ],)

                ],
              );
            },),

            floatingActionButton: FloatingActionButton(
              tooltip: 'Add a Product',
              onPressed: () {
                navigateToAddProduct();
              },
              child: Icon(Icons.add),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
          );
  }
}
