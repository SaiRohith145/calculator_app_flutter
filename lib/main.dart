import 'package:calculator_app_flutter/providers/ThemeProvider.dart';
import 'package:calculator_app_flutter/providers/TipCalculatorModel.dart';
import 'package:calculator_app_flutter/widgets/bill_amount_field.dart';
import 'package:calculator_app_flutter/widgets/person_counter.dart';
import 'package:calculator_app_flutter/widgets/tip_Slider.dart';
import 'package:calculator_app_flutter/widgets/tip_row.dart';
import 'package:calculator_app_flutter/widgets/toggle_theme_btn.dart';
import 'package:calculator_app_flutter/widgets/total_Per_Person.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => TipCalculatorModel()),
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: themeProvider.currentTheme,
      // theme: ThemeData(
        
      //   colorScheme: .fromSeed(seedColor: Colors.orange),
      //   useMaterial3: true,
      // ),
      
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

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<TipCalculatorModel>(context);
    var theme = Theme.of(context);

    final style = theme.textTheme.titleMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );

    return Scaffold(
      appBar: AppBar(
        
        title: Align(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("UTip"),
              ToggleThemeBtn()
            ],
          ),
        ),
        
        // leading: Text("Head"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.0,
          children: [
            TotalPerPerson(theme: theme, style: style, total: model.totalPerPerson),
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
                  BillAmountField(billAmount: model.billTotal.toString(),onChanged: (String val){
                    model.updateBillTotal(double.parse(val));
                  },),
                  PersonCounter(theme: theme, personCount: model.personCounter, onDecrement: (){
                    if(model.personCounter>1){
                      model.updatePersonCount(model.personCounter-1);
                    }
                  }, onIncrement: (){
                    model.updatePersonCount(model.personCounter+1);
                  },),
                  // ------ Tip Section -------
                  TipRow(theme: theme, totalTip: model.tipCal),
                  Text("${(model.tipPercentage*100).round()}%"),
                  // ----- Slider -------
                  TipSlider(tipPercentage: model.tipPercentage, onChanged:(double value){
                    model.updateTipPercentage(value);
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



