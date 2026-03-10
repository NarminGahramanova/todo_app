import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/provider/todo_rovider.dart';

class MyHomePage extends StatelessWidget {
   MyHomePage({super.key});

final _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
     final provider =context.watch<ToDOtProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('TO DO APP', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Enter a task ...',
                  border: OutlineInputBorder(),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(
                      right: 10.0,
                      top: 8,
                      bottom: 8,
                    ),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('ADD', style: TextStyle()),
                      onPressed: () {
                        context.read<ToDOtProvider>().addTodo( _controller.text);
                      },
                    ),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                 itemCount: provider.todos.length,
                  itemBuilder: (BuildContext context, int index) {
                     final todo = provider.todos[index];
                    return Card(
                      margin: EdgeInsets.all(20),
                      child: ListTile(
                        title: Text(todo.title),
                        leading: IconButton(
                          onPressed: () {
                            context.read<ToDOtProvider>().toggleTodo(todo.id);
                          },
                          icon: Icon(
                            todo.isCompleted
                            ?Icons.check_box
                            :Icons.check_box_outline_blank),
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            context.read<ToDOtProvider>().deletedTodo(todo.id);
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
