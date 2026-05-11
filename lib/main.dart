import 'package:flutter/material.dart';

void main() {

  // Starting the Flutter application
  runApp(const MeasuresConverterApp());
}

class MeasuresConverterApp extends StatelessWidget {
  const MeasuresConverterApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Building the main application widget
    return MaterialApp(
      title: 'Measures Converter',

      // Removing the debug banner
      debugShowCheckedModeBanner: false,

      // Applying the application theme
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      // Setting the home page
      home: const ConverterHomePage(),
    );
  }
}

class ConverterHomePage extends StatefulWidget {
  const ConverterHomePage({super.key});

  @override
  State<ConverterHomePage> createState() =>
      _ConverterHomePageState();
}

class _ConverterHomePageState
    extends State<ConverterHomePage> {

  // Creating the controller for the text field
  final TextEditingController _valueController =
      TextEditingController();

  // Storing the default unit selections
  String _fromUnit = 'meters';
  String _toUnit = 'feet';

  // Storing the conversion result
  String _result = '';

  // Storing all available units
  final List<String> _units = [
    'meters',
    'kilometers',
    'feet',
    'miles',
    'kilograms',
    'pounds',
  ];

  // Storing conversion values relative to base units
  final Map<String, double> _conversionToBase = {
    'meters': 1.0,
    'kilometers': 1000.0,
    'feet': 0.3048,
    'miles': 1609.34,
    'kilograms': 1.0,
    'pounds': 0.453592,
  };

  // Grouping units into categories
  final Map<String, String> _unitType = {
    'meters': 'distance',
    'kilometers': 'distance',
    'feet': 'distance',
    'miles': 'distance',
    'kilograms': 'weight',
    'pounds': 'weight',
  };

  // Performing the conversion process
  void _convert() {

    // Reading and converting the user input into double
    final double? inputValue =
        double.tryParse(_valueController.text);

    // Checking whether the input is valid
    if (inputValue == null) {

      setState(() {

        // Displaying an error message for invalid input
        _result = 'Please enter a valid number.';
      });

      return;
    }

    // Checking whether both units belong to same category
    if (_unitType[_fromUnit] != _unitType[_toUnit]) {

      setState(() {

        // Displaying category mismatch message
        _result =
            'Please choose units from the same category.';
      });

      return;
    }

    // Converting the input into a base unit
    final double baseValue =
        inputValue * _conversionToBase[_fromUnit]!;

    // Converting the base unit into target unit
    final double convertedValue =
        baseValue / _conversionToBase[_toUnit]!;

    // Updating the UI with final result
    setState(() {

      _result =
          '${inputValue.toStringAsFixed(1)} $_fromUnit are '
          '${convertedValue.toStringAsFixed(3)} $_toUnit';
    });
  }

  @override
  void dispose() {

    // Releasing the controller memory
    _valueController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // Building the screen layout
    return Scaffold(

      // Creating the top application bar
      appBar: AppBar(
        title: const Text('Measures Converter'),
        centerTitle: true,
      ),

      // Creating padding around the body
      body: Padding(
        padding: const EdgeInsets.all(24.0),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            // Displaying the value label
            const Text(
              'Value',
              style: TextStyle(fontSize: 16),
            ),

            // Creating the input text field
            TextField(
              controller: _valueController,

              // Allowing only numeric keyboard
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                // Showing hint text inside the field
                hintText: 'Enter value',
              ),
            ),

            const SizedBox(height: 24),

            // Displaying the From label
            const Text(
              'From',
              style: TextStyle(fontSize: 16),
            ),

            // Creating dropdown for From unit
            DropdownButton<String>(
              value: _fromUnit,
              isExpanded: true,

              items: _units.map((String unit) {

                // Creating dropdown item for each unit
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(unit),
                );

              }).toList(),

              onChanged: (String? newValue) {

                setState(() {

                  // Updating selected From unit
                  _fromUnit = newValue!;
                });

              },
            ),

            const SizedBox(height: 24),

            // Displaying the To label
            const Text(
              'To',
              style: TextStyle(fontSize: 16),
            ),

            // Creating dropdown for To unit
            DropdownButton<String>(
              value: _toUnit,
              isExpanded: true,

              items: _units.map((String unit) {

                // Creating dropdown item for each unit
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(unit),
                );

              }).toList(),

              onChanged: (String? newValue) {

                setState(() {

                  // Updating selected To unit
                  _toUnit = newValue!;
                });

              },
            ),

            const SizedBox(height: 24),

            // Creating the Convert button
            ElevatedButton(
              onPressed: _convert,

              child: const Text('Convert'),
            ),

            const SizedBox(height: 24),

            // Displaying the conversion result
            Text(
              _result,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}