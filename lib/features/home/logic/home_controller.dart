import 'package:get/get.dart';
import 'package:getxnetflix/core/constants/api_constants.dart';

import '../../../core/network/dio_client.dart';
import '../data/movies_model.dart';


class HomeController extends GetxController {
  final dio = DioClient.getInstance();

  // Now Playing
  var nowPlayingMovies = <Results>[].obs;
  var isNowPlayingLoading = false.obs;
  var nowPlayingError = ''.obs;

  // Popular
  var popularMovies = <Results>[].obs;
  var isPopularLoading = false.obs;
  var popularError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getNowPlaying();
    getPopular();
  }

  Future getNowPlaying() async {
    isNowPlayingLoading.value = true;
    nowPlayingError.value = '';
    try {

      final response = await dio.get(ApiConstants.nowPlaying);
      if (response.statusCode == 200) {
        nowPlayingMovies.value =
            MoviesModel.fromJson(response.data).results ?? [];
      }
    } catch (e) {
      nowPlayingError.value = e.toString();
    } finally {
      isNowPlayingLoading.value = false;
    }
  }

  Future getPopular() async {
    isPopularLoading.value = true;
    popularError.value = '';
    try {
      final response = await dio.get(ApiConstants.popular);
      if (response.statusCode == 200) {
        popularMovies.value =
            MoviesModel.fromJson(response.data).results ?? [];
      }
    } catch (e) {
      popularError.value = e.toString();
    } finally {
      isPopularLoading.value = false;
    }
  }
}
