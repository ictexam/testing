import 'package:flutter/material.dart';
import 'second.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'userdetils.dart';


void main() async {
  await Supabase.initialize(
    url: 'https://rxsiowefxlpkqujrvwdh.supabase.co',
    anonKey: 'sb_publishable_jUGW8llmgkgZ2MDPaTVODA_gQxLiksv',
  );

  runApp(MaterialApp(home: Mysecapp()));

  print("Connection Success");
}

class Mysecapp extends StatelessWidget {
  const Mysecapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Secondpage()),
            );
          },
          icon: Icon(Icons.next_week_sharp),
        ),

        title: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('Hi'), SizedBox(width: 10), Text('How')],
            ),
          ),
        ),

        actions: [
          Row(
            children: [
              Icon(Icons.notifications),
              SizedBox(width: 10),
              Icon(Icons.person),
            ],
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 223, 223, 223),
      ),

      body: MysecBody(),
    );
  }
}

class MysecBody extends StatelessWidget {
  const MysecBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('For You'),
                  SizedBox(width: 10),

                  Text('Top Chart'),
                  SizedBox(width: 10),

                  Text('Kids'),
                  SizedBox(width: 10),

                  Text('Premium'),
                  SizedBox(width: 10),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
              child: Divider(
                color: const Color.fromARGB(255, 75, 75, 75),
                thickness: 3,
              ),
            ),

            Image.asset(
              'assets/a.jpeg',
              width: 400,
              height: 250,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 20),

            Container(
              width: double.infinity,

              child: Text(
                'Expore more game',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              child: Container(
                width: double.infinity,
                height: 80,

                child: Icon(Icons.flag),
              ),
            ),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),

              child: Container(
                width: double.infinity,
                height: 80,

                child: Icon(Icons.sports),
              ),
            ),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              child: Container(
                width: double.infinity,
                height: 80,

                child: Icon(Icons.business),
              ),
            ),

            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Secondpage()),
                );
              },
              child: Icon(Icons.electric_meter),
            ),

            SizedBox(height: 10,),

            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Userdetails()),
                );
              },
              child: Text("User Details"),
            ),
          ],
        ),
      ),
    );
  }
}
