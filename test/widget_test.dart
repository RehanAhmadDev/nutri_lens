import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_lens/domain/food_model.dart';

void main() {
  test('mixed numeric and string values become integer estimates', () {
    final item = FoodModel.fromJson({
      'food_name': 'Sample', 'calories': '120', 'protein': 4,
      'carbs': '20', 'fats': 2,
    });
    expect(item.calories, 120);
    expect(item.carbs, 20);
    expect(item.protein, 4);
    expect(FoodModel.fromJson(item.toJson()).toJson(), item.toJson());
  });

  test('missing names and invalid values use model defaults', () {
    final item = FoodModel.fromJson({'calories': 'unknown'});
    expect(item.foodName, 'Unknown Food');
    expect(item.calories, 0);
    expect(item.fats, 0);
  });
}
