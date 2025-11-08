import 'package:avodha/core/colors.dart';
import 'package:flutter/material.dart';

class GitTextRowWidget extends StatelessWidget {
  final String title;
  final String data;
  const GitTextRowWidget({super.key, required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 2, color: AppPallete.gradient2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.grey),
          ),
          SizedBox(height: 6,),
          Text(
            maxLines: 3,
            data == "" ? "No $title" : data, 
            style: TextStyle(fontSize: 25)),
        ],
      ),
    );
  }
}
