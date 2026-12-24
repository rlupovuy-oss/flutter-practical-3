import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  final _controller = TextEditingController();

  void _increment() {
    setState(() => _counter++);
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello Flutter')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Практична робота №3',
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                const Text('Дослідження Hot Reload'),
                const SizedBox(height: 28),
                Text('Лічильник: $_counter',
                    key: const Key('counter'),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    )),
                const SizedBox(height: 16),
                TextField(
                  key: const Key('message'),
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Введіть повідомлення',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    FilledButton(
                      key: const Key('increment'),
                      onPressed: _increment,
                      child: const Text('+1'),
                    ),
                    OutlinedButton(
                      key: const Key('reset'),
                      onPressed: _reset,
                      child: const Text('Скинути'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
