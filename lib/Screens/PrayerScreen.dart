import 'package:flutter/material.dart';
import 'package:prayer_app/Customs/PrayerCard.dart';
import 'package:prayer_app/Providers/PrayerProvider.dart';
import 'package:provider/provider.dart';

class Prayerscreen extends StatelessWidget {
  Prayerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal ,title: Text("Prayer App", style: TextStyle(color: Colors.white),), centerTitle: true,),
      body: Consumer<PrayerProvider>(
        builder: (context, provider, child) {
          final prayerTimes = provider.prayerModel;
          if (prayerTimes == null){
            provider.fetchPrayer();
            return Center(child: CircularProgressIndicator(),);
          }
          else {
            return ListView.separated(
                itemBuilder: (context, index) {
                    final prayerName = prayerTimes.data.keys;
                    final prayerTime = prayerTimes.data.values;

                    return Prayercard(prayerName: prayerName.elementAt(index), prayerTime: prayerTime.elementAt(index));
                },
                separatorBuilder: (context, index) {
                 return SizedBox(height: 20,);
                },
                itemCount: prayerTimes.data.length,
            );
          }
        },
      ),
    );
  }
}