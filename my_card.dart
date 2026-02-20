import 'package:flutter/material.dart';

class MyCard extends StatefulWidget {
  final String taskName;
  final bool isChecked;

  const MyCard({super.key, required this.taskName, required this.isChecked});

  @override
  State<MyCard> createState() => _MyCardState();
}

class _MyCardState extends State<MyCard> {
  late bool currChecked;

  @override
  void initState() {
    super.initState();
    currChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      margin: EdgeInsets.all(4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(widget.taskName, style: TextStyle(fontSize: 24)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Checkbox(
                  value: currChecked,
                  onChanged: (value) {
                    currChecked = value!;
                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
