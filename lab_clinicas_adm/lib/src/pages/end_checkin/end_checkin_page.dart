import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:lab_clinicas_adm/src/pages/end_checkin/end_checkin_controller.dart';
import 'package:lab_clinicas_core/lab_clinicas_core.dart';
import 'package:signals_flutter/signals_flutter.dart';

class EndCheckinPage extends StatefulWidget {
  const EndCheckinPage({super.key});

  @override
  State<EndCheckinPage> createState() => _EndCheckinPageState();
}

class _EndCheckinPageState extends State<EndCheckinPage> with MessageViewMixin {
  final controller = Injector.get<EndCheckinController>();

  @override
  void initState() {
    messageListener(controller);

    effect(() {
      if (controller.informationForm() != null) {
        Navigator.of(context).pushReplacementNamed('/pre-checkin', arguments: controller.informationForm());
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LabClinicasAppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
            width: MediaQuery.sizeOf(context).width * .5,
            margin: const EdgeInsets.symmetric(vertical: 56),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LabClinicasTheme.orangeColor),
            ),
            child: Column(
              children: [
                Image.asset('assets/images/check_icon.png'),
                const SizedBox(height: 40),
                const Text('Atendimento finalizado com sucesso', style: LabClinicasTheme.titleSmallStyle),
                const SizedBox(height: 80),
                SizedBox(
                  height: 48,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => controller.callNextPatient(),
                    child: const Text('CHAMAR OUTRA SENHA'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
