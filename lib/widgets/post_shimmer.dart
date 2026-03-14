import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PostShimmer extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Shimmer.fromColors(
      baseColor: Colors.grey.shade800,
      highlightColor: Colors.grey.shade700,

      child: Column(
        children: [

          ListTile(
            leading: CircleAvatar(backgroundColor: Colors.white),
            title: Container(height:10,color:Colors.white),
          ),

          Container(
            height:350,
            color:Colors.white,
          ),

          const SizedBox(height:20)

        ],
      ),
    );
  }
}