import 'package:lab_clinicas_panel/src/models/panel_checkin_model.dart';
import 'package:lab_clinicas_panel/src/repositories/panel_checkin/panel_checkin_repository.dart';
import 'package:signals_flutter/signals_flutter.dart';

class PanelController {
  final PanelCheckinRepository _repository;

  PanelController({required PanelCheckinRepository repository}) : _repository = repository;

  Function? _socketDispose;

  final panelData = listSignal<PanelCheckinModel>([]);

  Connect? _panelConnect;

  void listenerPanel() {
    // Abrir canal de conexão com websocket e guarda o dispose
    final (:channel, :dispose) = _repository.openChannelSocket();
    _socketDispose = dispose;

    // Cria uma conexão com a váriavel de estado
    _panelConnect = connect(panelData);
    // obtém o fluxo de dados do panel
    final panelStream = _repository.getTodayPanel(channel);
    // associa o fluxo de dados ao signal
    _panelConnect!.from(panelStream);
  }

  void dispose() {
    _panelConnect?.dispose();
    if (_socketDispose != null) {
      _socketDispose!();
    }
  }
}
