// lib/tablas/tabla_condiciones.dart
final Map<String, Map<String, double>> tablaCondiciones = {
  "PANTALLA": {
    "Pantalla original": 1.0,
    "Pantalla cambiada original": 0.95,
    "Pantalla genérica": 0.75,
    "Pantalla con manchas": 0.70,
    "Pantalla con líneas": 0.70,
    "Quemada (ghosting)": 0.70,
    "Sin True Tone": 0.85,
    "Touch falla": 0.70,
    "Pantalla rota": 0.70,
  },

  "BATERIA": {
    "Condición 100%": 1.0,
    "Condición >95%": 0.98,
    "Condición 90-94%": 0.97,
    "Condición 88-89%": 0.94,
    "Condición <87%": 0.89,
    "Batería con mensaje": 0.85,
    "Batería Servicio": 0.85,

  },

  "PUERTO DE CARGA": {
    "Puerto carga óptimo": 1.0,
    "Puerto carga mantenimiento": 0.98,
    "Carga falla": 0.85,
  },

  "BIOMETRICOS": {
    "Face ID óptimo": 1.0,
    "Face ID malo": 0.75,
    "Proximidad / TrueDepth falla": 0.75,
  },

  "CAMARAS": {
    "Cámaras óptimas": 1.0,
    "Cámara trasera falla": 0.85,
    "Cámara estabilizador falla": 0.85,
    "Cámara frontal falla": 0.75,
    "Flash falla": 0.85,
  },

  "AUDIO": {
    "Altavoz óptimo": 1.0,
    "Altavoz mantenimiento": 0.99,
    "Altavoz falla": 0.93,
  },

  "MICROFONO": {
    "Micrófono óptimo": 1.0,
    "Micrófono mantenimiento": 0.99,
    "Micrófono malo": 0.90,
  },

  "BOTONES": {
    "Botones óptimos": 1.0,
    "Botón power falla": 0.93,
    "Vibración volumen falla": 0.90,
    "Pasador silencio falla": 0.90,
  },

  "CONECTIVIDAD": {
    "Señal óptima": 1.0,
    "Señal se cae (intermitente)": 0.60,
    "No reconoce SIM": 0.60,
    "Wifi falla": 0.77,
    "Bluetooth malo": 0.77,
  },

  "ESTETICA": {
    "Carcasa 10/10": 1.0,
    "Carcasa 9/10": 0.95,
    "Carcasa 8/10": 0.90,
    "Carcasa regular": 0.90,
    "Carcasa cambio": 0.85,
    "Tornillos faltantes": 0.98,
  },

  "SOFTWARE": {
    "iCloud libre": 1.0,
    "iCloud recuperación": 0.96,
    "IMEI bloqueo no registro": 0.90,
  },

  "MARGEN DE GANANCIA": {
  "GAMA ALTA": 0.89,
  "GAMA MEDIA ALTA": 0.86,
  "GAMA MEDIA": 0.85,
  "GAMA MEDIA BAJA": 0.83,
  "GAMA BAJA": 0.80,
},
};
