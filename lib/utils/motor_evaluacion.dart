double calcularFactorEvaluacion(Map<String, double> factores) {
  double resultado = 1.0;

  for (double factor in factores.values) {
    resultado *= factor;
  }

  return resultado;
}

String clasificarEstado(double factor) {
  if (factor >= 0.90) {
    return "EXCELENTE";
  } else if (factor >= 0.85) {
    return "BUENO";
  } else if (factor >= 0.75) {
    return "REGULAR";
  } else {
    return "MALO";
  }
}