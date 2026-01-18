import 'package:async_notifier_provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        theme: ThemeData(
          textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 40)),
        ),
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer(
          builder: (context, ref, child) {
            final userAsync = ref.watch(userProvider);

            return userAsync.when(
              data: (data) => ListView.builder(
                itemBuilder: (context, index) =>
                    ListTile(title: Text(data[index].name)),
                itemCount: data.length,
              ),
              error: (error, stackTrace) =>
                  Center(child: Text("Error: $error")),
              loading: () =>
                  Center(child: CircularProgressIndicator(color: Colors.red)),
            );
          },
        ),
      ),
    );
  }
}
