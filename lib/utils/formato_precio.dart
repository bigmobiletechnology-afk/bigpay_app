import 'package:intl/intl.dart';

final formatoPrecio = NumberFormat.currency(
  locale: 'es_CO',
  symbol: '\$',
  decimalDigits: 0,
);
