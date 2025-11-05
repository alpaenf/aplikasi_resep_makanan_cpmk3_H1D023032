import 'package:get/get.dart';
import '../../../data/models/recipe.dart';

class DetailController extends GetxController {
  Recipe get recipe => Get.arguments as Recipe;
  final currentTab = 0.obs;

  void changeTab(int index) {
    currentTab.value = index;
  }
}
