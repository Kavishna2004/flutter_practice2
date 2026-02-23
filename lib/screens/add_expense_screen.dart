import 'package:flutter/material.dart';
import '../models/expense_model.dart';


class AddExpenseScreen extends StatefulWidget{
  const AddExpenseScreen ({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseState();
 
}

class _AddExpenseState extends State<AddExpenseScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selecedDate;
   
  final _formKey = GlobalKey<FormState>();

  void showDatepicker() async {
    final pickedDate = await showDatePicker(
      context: context, 
      firstDate: DateTime(2020), 
      lastDate: DateTime.now(),
      initialDate: _selecedDate ?? DateTime.now(), //: _selecedDate , // namma screen la select pannina date la nikkanum today date la nikka koodathu
    );

    // update panra date ah screen la show panna vaikkum 
    if (pickedDate != null){
      setState(() {
        _selecedDate = pickedDate;
      });
    }

    debugPrint("Selected Date $pickedDate");
  }

  void submitForm(){
    if((_formKey.currentState?.validate() ?? false) && _selecedDate != null) {
      final title = _titleController.text;
      final amount = double.parse(_amountController.text);
      //print("Title: $title, Amount: $amount, Date: $_selecedDate");

      // final newExpense = {
      //   "Title" : title,  
      //   "Amount" : amount, 
      //   "Date" : _selecedDate
      // };

      final newExpense = ExpenseModel(
        title: title,
        amount: amount,
        date: _selecedDate,
      );
      Navigator.pop(context, newExpense);
    }
  }

  void resetForm(){
    _formKey.currentState?.reset();
    _titleController.clear();
    _amountController.clear();
    setState(() {
    _selecedDate = null;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("Add Expense"),
      ),
      body: Form(
        key: _formKey ,
        child: Column(
          children: [
            TextFormField(
              controller: _titleController, 
              decoration: InputDecoration(labelText:"Title"),
              validator: (value) {
                if (value == null || value.isEmpty){
                  return "Title is required";
                }
                return null;
              },
            ),
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number, 
              decoration: InputDecoration(labelText:"Amount"),
              validator: (value) {
                if (value == null || value.isEmpty){
                  return "Amount is required";
                }
                if (double.tryParse(value) == null){
                  return "Enter the numbers";
                }
                return null;
              },
            ),
            Text(
              _selecedDate == null? 
              "No Date Chosen"
              : "Picked Date: ${_selecedDate!.day}/${_selecedDate!.month}/${_selecedDate!.year}"),

            TextButton(
              onPressed: () => showDatepicker(), 
              child: Text("Choose Date"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => submitForm(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                  ),
                  child: Text("Add Expense"),
                ),
                SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () => resetForm(), 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                  ),
                  child: Text("Reset"),
                ),
              ],
            )
          ],
       )),
    );
  }
}
