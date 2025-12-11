import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Counter: ${state.counter}",
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    context.read<AppCubit>().increment();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Counter bertambah!")),
                    );
                  },
                  child: const Text("Tambah Counter"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
