import 'package:flutter/material.dart';
import 'package:to_do/shared_preferences_functions.dart';

class DialogBox extends StatefulWidget {
  const DialogBox({super.key});

  @override
  State<DialogBox> createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  final TextEditingController _textEditingController = TextEditingController();

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Note'),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.3,
        minWidth: MediaQuery.of(context).size.width * 0.8,
      ),
      content: Column(
        children: [
          TextField(
            controller: _textEditingController,
            decoration: InputDecoration(hintText: 'Note'),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
          Row(
            children: [
              Text('Finish by: '),
              Expanded(
                child: Center(child: Text(_selectedTime.format(context))),
              ),
              ElevatedButton(
                onPressed: () {
                  _selectTime(context);
                },
                child: Text('Set Time'),
              ),
            ],
          ),
          FloatingActionButton(
            onPressed: () {
              if (_textEditingController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Task Cannot be empty'))
                );
                return;
              }
              addTask(_textEditingController.text);
              Navigator.pop(context);
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}
