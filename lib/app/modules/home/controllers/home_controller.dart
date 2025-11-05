import 'package:get/get.dart';
import '../../../data/dummy_data.dart';
import '../../../data/models/recipe.dart';

class HomeController extends GetxController {
  final recipes = <Recipe>[].obs;
  final selectedCategory = 'Semua'.obs;
  final searchQuery = ''.obs;

  final categories = [
    'Semua',
    'Makanan Utama',
    'Sup & Soto',
    'Salad',
    'Dessert',
  ];

  @override
  void onInit() {
    super.onInit();
    loadRecipes();
  }

  void loadRecipes() {
    recipes.value = DummyData.recipes;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  List<Recipe> get filteredRecipes {
    var result = recipes.toList();

    // Filter by category
    if (selectedCategory.value != 'Semua') {
      result = result
          .where((recipe) => recipe.category == selectedCategory.value)
          .toList();
    }

    // Filter by search query
    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((recipe) =>
              recipe.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              recipe.description.toLowerCase().contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    return result;
  }
}
