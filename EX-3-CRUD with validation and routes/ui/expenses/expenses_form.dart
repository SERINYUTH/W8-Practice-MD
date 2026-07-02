import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  // We use TextEditingControllers to read the field values only when
  // the user presses "Add Item" (Option 2), instead of rebuilding the
  // whole widget on every keystroke with state variables + onChanged.
  // This is lighter: the form doesn't need to react live to typing,
  // it only needs the final values once the user confirms.
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  // Error message is still handled through state, because it DOES need
  // to trigger a UI rebuild (to show/hide the red text) after validation.
  String? _errorMessage;

  void onCheckPressed() {
    final String title = _titleController.text;
    final String amountText = _amountController.text;

    final double? amount = double.tryParse(amountText);

    if (amount == null || amount < 0 || amount > 100) {
      setState(() {
        _errorMessage = 'Amount must be a number between 0 and 100';
      });
      return;
    }

    if (title.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Title cannot be empty';
      });
      return;
    }

    setState(() {
      _errorMessage = null;
    });

    Expense newExpense = Expense(
      amount: amount,
      title: title,
      category: Category.food,
      date: DateTime.now(),
    );

    Navigator.pop<Expense>(context, newExpense);
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(label: Text('Title')),
          ),

          const SizedBox(height: 20),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            controller: _amountController,
            maxLength: 50,
            decoration: InputDecoration(
              prefix: const Text("\$"),
              label: const Text('Amount'),
            ),
          ),

          if (_errorMessage != null) ...[
            const SizedBox(height: 10),
            Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
          ],

          const Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: onCancelPressed,
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: onCheckPressed,
                child: const Text("Add Item"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
