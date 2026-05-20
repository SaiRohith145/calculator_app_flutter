import 'package:calculator_app_flutter/widgets/bill_amount_field.dart';
import 'package:calculator_app_flutter/widgets/person_counter.dart';
import 'package:calculator_app_flutter/widgets/tip_Slider.dart';
import 'package:calculator_app_flutter/widgets/tip_row.dart';
import 'package:calculator_app_flutter/widgets/total_Per_Person.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      
      home: const UTip(),
    );
  }
}


class UTip extends StatefulWidget {
  const UTip({super.key});

  @override
  State<UTip> createState() => _UTipState();
}

class _UTipState extends State<UTip> {
  int _personCount = 1;

  double _tipPercentage = 0.0;
  double _billTotal = 100.0;
  double totalPerPerson(){
    return (((_billTotal*_tipPercentage)+_billTotal)/_personCount);
  }

  double tipCal(){
    return (_billTotal*_tipPercentage);
  }

  void increment(){
    setState(() {
      _personCount = _personCount+1;
    });
  }

  void decrement(){
    setState(() {
      if(_personCount > 1){
        _personCount = _personCount-1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    double total = totalPerPerson();
    double totalTip = tipCal();

    final style = theme.textTheme.titleMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );

    return Scaffold(
      appBar: AppBar(
        
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text("UTip"),
        ),
        
        // leading: Text("Head"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.0,
          children: [
            TotalPerPerson(theme: theme, style: style, total: total),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: theme.colorScheme.primary,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  BillAmountField(billAmount: _billTotal.toString(),onChanged: (String val){
                    setState(() {
                      _billTotal = double.parse(val);
                    });
                  },),
                  PersonCounter(theme: theme, personCount: _personCount, onDecrement: decrement, onIncrement: increment,),
                  // ------ Tip Section -------
                  TipRow(theme: theme, totalTip: totalTip),
                  Text("${(_tipPercentage*100).round()}%"),
                  // ----- Slider -------
                  TipSlider(tipPercentage: _tipPercentage, onChanged:(double value){
                    setState(() {
                      _tipPercentage = value;
                    });
                  } ,)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}



