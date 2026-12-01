import 'package:flutter/material.dart';
import 'package:prayer_app/Models/PrayerModel.dart';
import 'package:prayer_app/Services/PrayerService.dart';

class PrayerProvider extends ChangeNotifier {
  PrayerModel? prayerModel;

  Future<void> fetchPrayer() async{
    prayerModel = await PrayerService.getPrayer();
    notifyListeners();
  }
}