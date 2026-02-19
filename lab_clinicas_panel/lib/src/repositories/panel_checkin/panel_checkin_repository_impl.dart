import 'package:dio/dio.dart';
import 'package:lab_clinicas_core/lab_clinicas_core.dart';
import 'package:lab_clinicas_panel/src/core/env.dart';
import 'package:lab_clinicas_panel/src/models/panel_checkin_model.dart';
import 'package:lab_clinicas_panel/src/repositories/panel_checkin/panel_checkin_repository.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:intl/intl.dart';

class PanelCheckinRepositoryImpl implements PanelCheckinRepository {
  final RestClient restClient;

  PanelCheckinRepositoryImpl({required this.restClient});

  @override
  ({WebSocketChannel channel, Function dispose}) openChannelSocket() {
    final channel = WebSocketChannel.connect(Uri.parse('${Env.wsBackendBaseUrl}?tables=painelCheckin'));
    return (
      channel: channel,
      dispose: () => channel.sink.close(),
    );
  }

  @override
  Stream<List<PanelCheckinModel>> getTodayPanel(WebSocketChannel channel) async* {
    yield await _requestData();
    yield* channel.stream.asyncMap((_) async => _requestData());
  }

  Future<List<PanelCheckinModel>> _requestData() async {
    final dateFormat = DateFormat('y-MM-dd');

    final Response(:List data) = await restClient.auth.get('/painelCheckin', queryParameters: {
      'time_called': dateFormat.format(DateTime.now()),
    });

    return data.reversed.take(7).map((e) => PanelCheckinModel.fromJson(e)).toList();
  }
}
