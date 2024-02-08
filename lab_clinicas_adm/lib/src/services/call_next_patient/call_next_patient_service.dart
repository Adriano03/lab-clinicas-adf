import 'dart:developer';

import 'package:lab_clinicas_adm/src/repositories/painel/painel_repository.dart';
import 'package:lab_clinicas_core/lab_clinicas_core.dart';

import 'package:lab_clinicas_adm/src/models/patient_information_form_model.dart';
import 'package:lab_clinicas_adm/src/repositories/attendant_desk_assignment/attendant_desk_assignment_repository.dart';
import 'package:lab_clinicas_adm/src/repositories/patient_information_form/patient_information_form_repository.dart';

class CallNextPatientService {
  final PatientInformationFormRepository patientInformationFormRepository;
  final AttendantDeskAssignmentRepository attendantDeskAssignmentRepository;
  final PainelRepository painelRepository;

  CallNextPatientService({
    required this.patientInformationFormRepository,
    required this.attendantDeskAssignmentRepository,
    required this.painelRepository,
  });

  Future<Either<RepositoryException, PatientInformationFormModel?>> execute() async {
    final result = await patientInformationFormRepository.callNextToCheckin();
    switch (result) {
      case Left(value: final exception):
        return Left(exception);
      case Right(value: final form?):
        return updatePanel(form);
      case Right():
        return Right(null);
    }
  }

  Future<Either<RepositoryException, PatientInformationFormModel?>> updatePanel(
    PatientInformationFormModel form,
  ) async {
    final resultDesk = await attendantDeskAssignmentRepository.getDeskAssigment();
    switch (resultDesk) {
      case Left(value: final exception):
        return Left(exception);
      case Right(value: final deskNumber):
        final panelResult = await painelRepository.callOnPanel(form.password, deskNumber);
        switch (panelResult) {
          case Left(value: final exception):
            const message = 'ATENÇÃO!!! Não foi possível chamar o paciente';
            log(message, error: exception, stackTrace: StackTrace.fromString(message));
            return Right(form);
          case Right():
            return Right(form);
        }
    }
  }
}
