import 'package:lab_clinicas_core/lab_clinicas_core.dart';
import 'package:lab_clinicas_self_service/src/model/patient_model.dart';
import 'package:lab_clinicas_self_service/src/repositories/patients/patient_repository.dart';
import 'package:signals_flutter/signals_flutter.dart';

class PatientController with MessageStateMixin {
  final PatientRepository _repository;
  PatientModel? patientModel;

  PatientController({required PatientRepository repository}) : _repository = repository;

  final _nextStep = signal<bool>(false);
  bool get nextStep => _nextStep();

  void goNextStep() {
    _nextStep.value = true;
  }

  Future<void> saveAndNext(RegisterPatientModel registerPatientModel) async {
    final result = await _repository.register(registerPatientModel);

    switch (result) {
      case Left():
        showError('Erro ao cadastrar paciente, chame o atendente');
      case Right(value: final patient):
        showSuccess('Paciente cadastrado com sucesso');
        patientModel = patient;
        goNextStep();
    }
  }

  Future<void> updateAndNext(PatientModel patient) async {
    final updateResult = await _repository.update(patient);
    switch (updateResult) {
      case Left():
        showError('Erro ao atualizar dados do paciente, chame o atendente');
      case Right():
        showSuccess('Paciente atualizado com sucesso');
        patientModel = patient;
        goNextStep();
    }
  }
}
