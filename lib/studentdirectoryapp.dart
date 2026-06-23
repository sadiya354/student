import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:student/service.dart';

class Studentdirectoryapp extends StatefulWidget {
  const Studentdirectoryapp({super.key});

  @override
  State<Studentdirectoryapp> createState() => _StudentdirectoryappState();
}

class _StudentdirectoryappState extends State<Studentdirectoryapp> {
  TextEditingController namec = TextEditingController();

  TextEditingController regc = TextEditingController();

  TextEditingController coursec = TextEditingController();

  void editbox(DocumentSnapshot doc) {
    namec.clear();
    regc.clear();
    coursec.clear();

    namec.text = doc["Name"];
    regc.text = doc["Reg"];
    coursec.text = doc["Course"];
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          children: [
            Text("Name"),
            TextField(controller: namec),
            Text("Reg"),
            TextField(controller: regc),
            Text("Course"),
            TextField(controller: coursec),
            ElevatedButton(
             
              onPressed: () {
                updatestudent(namec.text, regc.text, coursec.text, doc.id);
              },
              child: Text("Edit"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 150,
        child: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text("Add student"),
                  content: Column(
                    mainAxisSize: .min,
                    children: [
                      Text("Name"),
                      TextField(controller: namec),
                      Text("Reg"),
                      TextField(controller: regc),
                      Text("Course"),
                      TextField(controller: coursec),
                      ElevatedButton(
                        onPressed: () {
                          regsign(namec.text, regc.text, coursec.text, context);
                        },
                        child: Text("Add student"),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          backgroundColor: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text("Add student")],
          ),
        ),
      ),
      appBar: AppBar(
        shadowColor: Colors.black,
        backgroundColor: Colors.blue,
        elevation: 4,
        leading: Icon(Icons.call, color: Colors.white),
        title: Text(
          "Student Directory",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder(
        stream: getdata(),
        builder: (context, asyncSnapshot) {
          final studentdata = asyncSnapshot.data!.docs;
          return ListView.builder(
            itemCount: studentdata.length,
            itemBuilder: (context, index) {
              return ListTile(
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        editbox(studentdata[index]);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () {
                        deletestudent(studentdata[index].id);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
                title: Text(studentdata[index]["Name"]),
                subtitle: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(studentdata[index]["Reg"]),
                    Text(studentdata[index]["Course"]),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
