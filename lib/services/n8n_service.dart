import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ticket_response.dart';

class N8nService {
  final String webhookUrl = 'https://lxrdamian.app.n8n.cloud/webhook/registrar-solicitud';

  Future<TicketResponse> sendRequest({
    required String nombre,
    required String programa,
    required String tipoSolicitud,
    required String descripcion,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'nombre': nombre,
          'programa': programa,
          'tipoSolicitud': tipoSolicitud,
          'descripcion': descripcion,
        }),
      );

      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);

        if (data is Map<String, dynamic>) {
          final String mensaje =
              data['mensaje']?.toString() ??
                  data['message']?.toString() ??
                  'Solicitud enviada con éxito';

          final String? siguientePaso =
          data['siguientePaso']?.toString();

          return TicketResponse(
            success: true,
            message: mensaje,
            siguientePaso: siguientePaso,
          );
        }

        return TicketResponse(
          success: true,
          message: response.body.toString(),
        );
      } else {
        return TicketResponse(
          success: false,
          message: 'Error HTTP: ${response.statusCode}',
        );
      }
    } catch (e) {
      return TicketResponse(
        success: false,
        message: 'Error de conexión: $e',
      );
    }
  }
}