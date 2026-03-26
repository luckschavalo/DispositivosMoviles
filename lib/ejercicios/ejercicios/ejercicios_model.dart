import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'ejercicios_widget.dart' show EjerciciosWidget;
import 'package:flutter/material.dart';

class EjerciciosModel extends FlutterFlowModel<EjerciciosWidget> {
  ///  Local state fields for this page.

  String? searchText;

  String? filterParteCuerpo;

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
