import 'package:get/get.dart';
import '../../../data/dummy_data.dart';
import '../../../data/models/cooking_tip.dart';

class TipsController extends GetxController {
  final tips = <CookingTip>[].obs;
  final selectedCategory = 'Semua'.obs;

  final categories = [
    'Semua',
    'Teknik Memasak',
    'Bahan Makanan',
    'Penyimpanan',
    'Bumbu & Rempah',
  ];

  @override
  void onInit() {
    super.onInit();
    loadTips();
  }

  void loadTips() {
    tips.value = DummyData.cookingTips;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  List<CookingTip> get filteredTips {
    if (selectedCategory.value == 'Semua') {
      return tips.toList();
    }
    return tips
        .where((tip) => tip.category == selectedCategory.value)
        .toList();
  }
}
