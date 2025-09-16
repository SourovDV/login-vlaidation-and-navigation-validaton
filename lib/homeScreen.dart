import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator_project/DimeData/data.dart';
import 'package:navigator_project/Routers/router.dart';

class homeScreen extends StatelessWidget {
   homeScreen({super.key});

  final contain = DummyData().dataList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:ListView.builder(
        itemCount: DummyData().dataList.length,
          itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                 onTap:()=>context.goNamed(AppRouter.details,queryParameters: {
                   "title":"${contain[index].title}",
                   "author":"${contain[index].author}",
                   "id"  :"${contain[index].id}",
                   "detail":"${contain[index].details}"

                 }),
                child: Container(
                    color: Colors.yellow,
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(contain[index].title,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                        Text("Author : ${contain[index].author}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                        Text("${contain[index].details}",maxLines: 2,)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
          }

      ),
    );
  }
}
