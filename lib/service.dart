import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> regsign(
  String name,
  String reg,
  String course,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("datas").add({
      "Name": name,
      "Reg": reg,
      "Course": course,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Student Registration completed")));
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
  }
}

Stream<QuerySnapshot> getdata() {
  return FirebaseFirestore.instance.collection("datas").snapshots();
}

Future<void> deletestudent(String id) async {
  await FirebaseFirestore.instance.collection("datas").doc(id).delete();
}

Future<void> updatestudent(
  String name,
  String reg,
  String course,
  String id,
) async {
  await FirebaseFirestore.instance.collection("datas").doc(id).update({
    "Name": name,
    "Reg": reg,  
    "Course": course,
  });
}
