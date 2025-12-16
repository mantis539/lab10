import 'package:flutter/material.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _textController = TextEditingController(text: 'Demo');
  double _fontSize = 20.0;
  final double _minFontSize = 10.0;
  final double _maxFontSize = 100.0;

  void _showResultDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: SizedBox(
            width: 40.0,
            height: 40.0,
            child: Image.network("https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090",
            ),
          ),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _navigateToSecondScreen() async {
    final text = _textController.text;

    if (text.isEmpty) {
      _showResultDialog("Enter some text.");
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondScreen(text: text, fontSize: _fontSize),
      ),
    );

    String message;
    if (result == 'ok') {
      message = 'Cool!';
    } else if (result == 'cancel') {
      message = 'Let’s try something else.';
    } else {
      message = "Don't know what to say.";
    }

    _showResultDialog(message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text previewer'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[

            TextField(
              controller: _textController,
              decoration: InputDecoration(
                labelText: 'text',
                hintText: 'Enter some text',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                ),
              ),
            ),

            const SizedBox(height: 40),


            Row(
              children: [
                Text(
                  'Font size: ${_fontSize.round()}',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Slider(
                    value: _fontSize,
                    min: _minFontSize,
                    max: _maxFontSize,
                    activeColor: Theme.of(context).primaryColor,
                    onChanged: (double newValue) {
                      setState(() {
                        _fontSize = newValue;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),


            Center(
              child: SizedBox(
                width: 150,
                child: ElevatedButton(
                  onPressed: _navigateToSecondScreen,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  child: const Text('Preview'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}