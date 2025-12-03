import 'package:flutter/cupertino.dart';

class CurrencyCupertinoPage extends StatefulWidget {
  const CurrencyCupertinoPage({super.key});

  @override
  State<CurrencyCupertinoPage> createState() => _CurrencyCupertinoPageState();
}

class _CurrencyCupertinoPageState extends State<CurrencyCupertinoPage> {

  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: CupertinoColors.systemGrey3,
        navigationBar: const CupertinoNavigationBar(
          backgroundColor: CupertinoColors.transparent,
          middle: Text(
            'Currency Converter',
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  'INR ${result != 0 ? result.toStringAsFixed(2) : result.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 255, 255, 255)
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CupertinoTextField(
                  controller: textEditingController,
                  style: const TextStyle(
                      color: CupertinoColors.black,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  placeholder: 'Please enter the amount in USD',
                  prefix: Icon(CupertinoIcons.money_dollar),
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: CupertinoButton(
                  color: CupertinoColors.black,
                  onPressed: () {
                    setState(() {
                      result = double.parse(textEditingController.text) * 89.91;
                    });
                  },
                  child: const Text(
                    'Convert',
                    style: TextStyle(
                      color: CupertinoColors.white
                    ),
                  ),

                ),
              ),
            ],
          ),
        )
    );
  }
}
