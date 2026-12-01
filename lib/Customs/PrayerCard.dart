import 'package:flutter/material.dart';

class Prayercard extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  Prayercard({super.key, required this.prayerName, required this.prayerTime});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
      ),
      child: ListTile(
        leading: CircleAvatar(child: Icon(Icons.mosque),),
        title: Text(prayerName),
        trailing: Text(prayerTime, style: TextStyle(fontWeight: .bold),),
      ),
    );
  }
}