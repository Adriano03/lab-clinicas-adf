import 'package:flutter/material.dart';

class CheckinImageDialog extends AlertDialog {
  // static const _baseUrlHome = 'http://192.168.3.52:8080'; // casa
  static const _baseUrlOffice = 'http://192.168.10.48:8080'; // trabalho
  CheckinImageDialog(BuildContext context, {super.key, required String pathImage})
      : super(
          content: Image.network(
            // '${Env.backendBaseUrl}/$pathImage',
            // '$baseUrlHome/$pathImage',
            '$_baseUrlOffice/$pathImage',
            fit: BoxFit.cover,
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fechar')),
          ],
        );
}
