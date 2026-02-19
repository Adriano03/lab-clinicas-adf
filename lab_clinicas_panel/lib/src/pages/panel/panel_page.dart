import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:lab_clinicas_core/lab_clinicas_core.dart';
import 'package:lab_clinicas_panel/src/models/panel_checkin_model.dart';
import 'package:lab_clinicas_panel/src/pages/panel/panel_controller.dart';
import 'package:lab_clinicas_panel/src/pages/panel/widgets/panel_principal_widget.dart';
import 'package:lab_clinicas_panel/src/pages/panel/widgets/password_tile.dart';
import 'package:signals_flutter/signals_flutter.dart';

class PanelPage extends StatefulWidget {
  const PanelPage({super.key});

  @override
  State<PanelPage> createState() => _PanelPageState();
}

class _PanelPageState extends State<PanelPage> {
  final controller = Injector.get<PanelController>();

  @override
  void initState() {
    controller.listenerPanel();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizeOf = MediaQuery.sizeOf(context);

    final PanelCheckinModel? current;
    final PanelCheckinModel? lastCall;
    final List<PanelCheckinModel>? others;

    final listPanel = controller.panelData.watch(context);

    current = listPanel.firstOrNull;
    if (listPanel.isNotEmpty) {
      listPanel.removeAt(0);
    }

    lastCall = listPanel.firstOrNull;
    if (listPanel.isNotEmpty) {
      listPanel.removeAt(0);
    }

    others = listPanel;

    return Scaffold(
      appBar: LabClinicasAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 32),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  lastCall != null
                      ? SizedBox(
                          width: sizeOf.width * .4,
                          child: PanelPrincipalWidget(
                            passwordLabel: 'Senha anterior',
                            password: lastCall.password,
                            deskNumber: lastCall.attendantDesk.toString().padLeft(2, '0'),
                            labelColor: LabClinicasTheme.orangeColor,
                            buttonColor: LabClinicasTheme.blueColor,
                          ),
                        )
                      : const SizedBox.shrink(),
                  const SizedBox(width: 100),
                  current != null
                      ? SizedBox(
                          width: sizeOf.width * .4,
                          child: PanelPrincipalWidget(
                            passwordLabel: 'Chamando senha',
                            password: current.password,
                            deskNumber: current.attendantDesk.toString().padLeft(2, '0'),
                            labelColor: LabClinicasTheme.blueColor,
                            buttonColor: LabClinicasTheme.orangeColor,
                          ),
                        )
                      : const SizedBox.shrink(),
                ],
              ),
              const Divider(color: LabClinicasTheme.orangeColor, height: 110),
              const Text(
                'Ùltimos chamados',
                style: TextStyle(color: LabClinicasTheme.orangeColor, fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              Wrap(
                runAlignment: WrapAlignment.center,
                runSpacing: 10,
                spacing: 10,
                children: others
                    .map((p) => PasswordTile(password: p.password, deskNumber: p.attendantDesk.toString()))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
