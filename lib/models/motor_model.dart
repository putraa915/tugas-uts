class MotorModel {
  final String id;
  final String name;
  final String image;
  final String price;
  final String short;
  final String? desc;

  MotorModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.short,
    this.desc,
  });
}
