import 'package:flutter/material.dart';

class CounterFunctionsScreen extends StatefulWidget 
{
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

 class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> 
 {
  int clickCounter = 0;


  void IncrementButton ()
  {
    clickCounter++;
    setState(() {});
  }

  void DecrementButton ()
  {
    if (clickCounter == 0) return;
    clickCounter--;
    setState(() {});
  }
  void ResetButton ()
  {
    clickCounter = 0;
    setState(() {});
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSeparado(),
      body: BodySeparado(),
      floatingActionButton: ButtonsSeparados(),
    );
  }

  AppBar AppBarSeparado() {
    return AppBar(
      title: const Text(
        'Counter Functions Clash Royale',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh_rounded),
          onPressed: ResetButton,
        ),
      ],
    );
  }

  Widget BodySeparado() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$clickCounter',
            style: const TextStyle(fontSize: 160, fontWeight: FontWeight.w100),
          ),
          Text(
            'Click${clickCounter == 1 ? '' : 's'}',
            style: const TextStyle(fontSize: 25),
          ),
        ],
      ),
    );
  }

  Widget ButtonsSeparados() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        CustomButton(
          icon: Icons.refresh_rounded,
          onPressed: ResetButton,
        ),
        const SizedBox(height: 10),
        CustomButton(
          icon: Icons.exposure_minus_1_rounded,
          onPressed: DecrementButton,
        ),
        const SizedBox(height: 10),
        CustomButton(
          icon: Icons.plus_one,
          onPressed: IncrementButton,
        ),
      ],
    );
  }
}


class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      enableFeedback: true,
      elevation: 5,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}