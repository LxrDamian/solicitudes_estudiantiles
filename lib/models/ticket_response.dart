class TicketResponse {
  final bool success;
  final String message;
  final String? siguientePaso;

  TicketResponse({
    required this.success,
    required this.message,
    this.siguientePaso,
  });
}