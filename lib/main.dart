import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'screens/add_expense_screen.dart';
import 'screens/home_screen.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appDocDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocDir.path);
  Hive.registerAdapter(ExpenseModelAdapter());
  await Hive.openBox<ExpenseModel>("expenses");
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget{
  //ExpenseApp ({Key? key}) : super (key: key); // Old version
  const ExpenseApp ({super.key});//New Version (StatelessWidgetn ku ExpenseApp da ket pass aaguradhu) 
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/" : (context) => HomeScreen(),
        "/add-expense" : (context) => AddExpenseScreen()
      },
    );
  } 
}


  

