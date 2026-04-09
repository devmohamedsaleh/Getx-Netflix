import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/api_constants.dart';
import '../../logic/home_controller.dart';


class PopularWidget extends StatelessWidget {
  const PopularWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Padding(
      padding: const EdgeInsets.only(right: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Popular",
            style: TextStyle(
              fontSize: 20.92,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Obx(() {
            if (controller.isPopularLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
            if (controller.popularError.value.isNotEmpty) {
              return Center(
                child: Text(
                  controller.popularError.value,
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            if (controller.popularMovies.isEmpty) return SizedBox();

            return SizedBox(
              height: 171,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.popularMovies.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {},
                    child: Image.network(
                      "${ApiConstants.imageUrl}${controller.popularMovies[index].posterPath}",
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
