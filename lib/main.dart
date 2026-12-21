import 'package:flutter/material.dart';
import 'rules.dart';

void main() => runApp(const MaterialApp(home: RegistrationPage()));

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _hours = TextEditingController();
  bool _final = false;
  bool _approval = false;
  String _result = '';

  @override
  void dispose() {
    _hours.dispose();
    super.dispose();
  }

  void _register() {
    final hours = int.tryParse(_hours.text);
    setState(() {
      _result = hours == null
          ? 'Enter a whole number'
          : isAllowed(hours, _final, _approval) ? 'Accepted' : 'Rejected';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Registration')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('hours'),
            controller: _hours,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Credit hours'),
          ),
          CheckboxListTile(
            title: const Text('Final-semester student'),
            value: _final,
            onChanged: (v) => setState(() => _final = v ?? false),
          ),
          CheckboxListTile(
            title: const Text('Advisor approval'),
            value: _approval,
            onChanged: (v) => setState(() => _approval = v ?? false),
          ),
          ElevatedButton(onPressed: _register, child: const Text('Register')),
          Text(_result, key: const Key('result'), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
