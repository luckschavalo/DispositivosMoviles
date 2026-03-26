import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cambiar_contrasena_widget.dart' show CambiarContrasenaWidget;
import 'package:flutter/material.dart';

class CambiarContrasenaModel extends FlutterFlowModel<CambiarContrasenaWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ContrasenaCamel widget.
  FocusNode? contrasenaCamelFocusNode1;
  TextEditingController? contrasenaCamelTextController1;
  String? Function(BuildContext, String?)?
      contrasenaCamelTextController1Validator;
  // State field(s) for ContrasenaCamel widget.
  FocusNode? contrasenaCamelFocusNode2;
  TextEditingController? contrasenaCamelTextController2;
  String? Function(BuildContext, String?)?
      contrasenaCamelTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    contrasenaCamelFocusNode1?.dispose();
    contrasenaCamelTextController1?.dispose();

    contrasenaCamelFocusNode2?.dispose();
    contrasenaCamelTextController2?.dispose();
  }
}
