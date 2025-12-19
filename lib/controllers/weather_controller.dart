import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather_model.dart';

class WeatherController extends GetxController {
  var isLoading = false.obs;
  var weatherList = <WeatherModel>[].obs;

  final String apiKey = "e19fdb1404fe8be5fb3f993818bd5d86";
  final List<String> cities = ["Dhaka", "Chittagong", "Sylhet", "Rajshahi", "Khulna","Tangail","Balla"];

  @override
  void onInit() {
    fetchAllCitiesWeather();
    super.onInit();
  }

  Future<void> fetchAllCitiesWeather() async {
    try {
      isLoading(true);
      List<WeatherModel> tempList = [];

      for (String city in cities) {
        final url = "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          tempList.add(WeatherModel.fromJson(json.decode(response.body)));
        }
      }
      weatherList.assignAll(tempList);
    } catch (e) {
      Get.snackbar("Error", "Check Internet Connection",
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }
}