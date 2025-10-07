import 'package:intl/intl.dart';

class Orders {
  final bool? isVeg;
  final String? description;
  final double? range;
  final DateFormat? date;

  Orders({
    this.range,
    this.isVeg,
    this.description,
    this.date,
  });
}
