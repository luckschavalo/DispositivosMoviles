import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EjerciciosRecord extends FirestoreRecord {
  EjerciciosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ImagenEjer" field.
  String? _imagenEjer;
  String get imagenEjer => _imagenEjer ?? '';
  bool hasImagenEjer() => _imagenEjer != null;

  // "NombreEjer" field.
  String? _nombreEjer;
  String get nombreEjer => _nombreEjer ?? '';
  bool hasNombreEjer() => _nombreEjer != null;

  // "DescripcionEjer" field.
  String? _descripcionEjer;
  String get descripcionEjer => _descripcionEjer ?? '';
  bool hasDescripcionEjer() => _descripcionEjer != null;

  // "ConsejoEjer" field.
  String? _consejoEjer;
  String get consejoEjer => _consejoEjer ?? '';
  bool hasConsejoEjer() => _consejoEjer != null;

  // "ParteCuerpo" field.
  String? _parteCuerpo;
  String get parteCuerpo => _parteCuerpo ?? '';
  bool hasParteCuerpo() => _parteCuerpo != null;

  void _initializeFields() {
    _imagenEjer = snapshotData['ImagenEjer'] as String?;
    _nombreEjer = snapshotData['NombreEjer'] as String?;
    _descripcionEjer = snapshotData['DescripcionEjer'] as String?;
    _consejoEjer = snapshotData['ConsejoEjer'] as String?;
    _parteCuerpo = snapshotData['ParteCuerpo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ejercicios');

  static Stream<EjerciciosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EjerciciosRecord.fromSnapshot(s));

  static Future<EjerciciosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EjerciciosRecord.fromSnapshot(s));

  static EjerciciosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EjerciciosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EjerciciosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EjerciciosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EjerciciosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EjerciciosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEjerciciosRecordData({
  String? imagenEjer,
  String? nombreEjer,
  String? descripcionEjer,
  String? consejoEjer,
  String? parteCuerpo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ImagenEjer': imagenEjer,
      'NombreEjer': nombreEjer,
      'DescripcionEjer': descripcionEjer,
      'ConsejoEjer': consejoEjer,
      'ParteCuerpo': parteCuerpo,
    }.withoutNulls,
  );

  return firestoreData;
}

class EjerciciosRecordDocumentEquality implements Equality<EjerciciosRecord> {
  const EjerciciosRecordDocumentEquality();

  @override
  bool equals(EjerciciosRecord? e1, EjerciciosRecord? e2) {
    return e1?.imagenEjer == e2?.imagenEjer &&
        e1?.nombreEjer == e2?.nombreEjer &&
        e1?.descripcionEjer == e2?.descripcionEjer &&
        e1?.consejoEjer == e2?.consejoEjer &&
        e1?.parteCuerpo == e2?.parteCuerpo;
  }

  @override
  int hash(EjerciciosRecord? e) => const ListEquality().hash([
        e?.imagenEjer,
        e?.nombreEjer,
        e?.descripcionEjer,
        e?.consejoEjer,
        e?.parteCuerpo
      ]);

  @override
  bool isValidKey(Object? o) => o is EjerciciosRecord;
}
