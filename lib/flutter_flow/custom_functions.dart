import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

List<EjerciciosRecord>? filterEjercicios(
  List<EjerciciosRecord>? ejercicios,
  String? searchText,
) {
  List<EjerciciosRecord> filterEjercicios(
    List<EjerciciosRecord> ejercicios,
    String searchText,
  ) {
    if (searchText.isEmpty) return ejercicios;

    return ejercicios
        .where((e) =>
            e.nombreEjer.toLowerCase().contains(searchText.toLowerCase()))
        .toList();
  }
}

String? searchEnd(String? searchText) {
  String searchEnd(String searchText) {
    return searchText.toLowerCase() + '\uf8ff';
  }
}

String? searchStart(String? searchText) {
  String searchStart(String searchText) {
    return searchText.toLowerCase();
  }
}

String? todosBusqueda() {
  String filterValue(String filterParteCuerpo) {
    if (filterParteCuerpo.isEmpty) return "all_exercises";
    return filterParteCuerpo;
  }
}
