import 'package:flutter/material.dart';
import 'package:lab_clinicas_core/lab_clinicas_core.dart';
import 'package:lab_clinicas_panel/src/pages/panel/widgets/panel_principal_widget.dart';
import 'package:lab_clinicas_panel/src/pages/panel/widgets/password_tile.dart';

class PanelPage extends StatelessWidget {
  const PanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    var sizeOf = MediaQuery.sizeOf(context);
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
                  SizedBox(
                    width: sizeOf.width * .4,
                    child: const PanelPrincipalWidget(
                      passwordLabel: 'Senha anterior',
                      password: 'BG5898',
                      deskNumber: '03',
                      labelColor: LabClinicasTheme.orangeColor,
                      buttonColor: LabClinicasTheme.blueColor,
                    ),
                  ),
                  const SizedBox(width: 100),
                  SizedBox(
                    width: sizeOf.width * .4,
                    child: const PanelPrincipalWidget(
                      passwordLabel: 'Chamando senha',
                      password: 'BG5898',
                      deskNumber: '01',
                      labelColor: LabClinicasTheme.blueColor,
                      buttonColor: LabClinicasTheme.orangeColor,
                    ),
                  ),
                ],
              ),
              const Divider(color: LabClinicasTheme.orangeColor, height: 110),
              const Text(
                'Ùltimos chamados',
                style: TextStyle(color: LabClinicasTheme.orangeColor, fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              const Wrap(
                runAlignment: WrapAlignment.center,
                runSpacing: 10,
                spacing: 10,
                children: [
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                  PasswordTile(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
