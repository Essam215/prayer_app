import 'package:dio/dio.dart';
import 'package:prayer_app/Models/PrayerModel.dart';

class PrayerService {
  static Dio dio = Dio();
   
   static Future<PrayerModel> getPrayer() async {
    try{
        Response response = await dio.get("https://api.aladhan.com/v1/timingsByCity/01-12-2026?city=Giza&country=Egypt&method=2");

        return PrayerModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
   }
}