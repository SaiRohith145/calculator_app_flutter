import 'package:flutter/material.dart';

class TipCalculatorModel with ChangeNotifier {
  int _personCount = 1;

  double _tipPercentage = 0.0;
  double _billTotal = 100.0;


  int get personCounter => _personCount;
  double get tipPercentage => _tipPercentage;
  double get billTotal => _billTotal;

  void updatePersonCount(int personCount){
    _personCount = personCount;
    notifyListeners();
  }

  void updateBillTotal(double billTotal){
    _billTotal = billTotal;
    notifyListeners();
  }

  void updateTipPercentage(double tipPercentage){
    _tipPercentage = tipPercentage;
    notifyListeners();
  }

  double get totalPerPerson => ((_billTotal*_tipPercentage)+_billTotal)/_personCount;

  double get tipCal => (_billTotal*_tipPercentage);
  


}