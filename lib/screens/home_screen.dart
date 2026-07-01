import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final TextEditingController title = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F8F2),
      appBar: AppBar(
        centerTitle: true,
          backgroundColor: Color(0xFF3A5337),
        title: const Text(
          "ToDo",
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
          actions: [
            IconButton(
              onPressed: () {
                context.read<TaskCubit>().clearTasks();
              },
              icon: Icon(Icons.delete_forever),
            ),
          ]
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<TaskCubit, TaskState>(
          builder: (context, state) {
            if (state is TaskInitial) {
              return const Center(
                child: Text("No Tasks Yet"),
              );
            }

            if (state is TaskUpdate) {
              return Column(
                children: [
                  Text("Total Tasks: ${state.tasks.length}",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3A5337))),
                  SizedBox(height: 50,),
                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) =>
                      const SizedBox(height: 15),
                      itemCount: state.tasks.length,
                      itemBuilder: (context, index) => Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xFFA7C1A8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Text(
                                state.tasks[index].title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Spacer(),

                              IconButton(
                                onPressed: () {
                                  context.read<TaskCubit>().deleteTask(index);
                                },
                                icon: const Icon(
                                  Icons.cancel,
                                  color: Color(0xFFD9534F),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                    Icons.edit,
                                  color: Color(0xFF3A5337),
                                ),
                                onPressed: () {
                                  title.text = state.tasks[index].title;

                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      content: TextField(controller: title),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            context.read<TaskCubit>().editTask(index, title.text);
                                            title.clear();
                                            Navigator.pop(context);
                                          },
                                          child: Text("Save"),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),

                              Checkbox(
                                side: const BorderSide(color: Colors.white),
                                value: state.tasks[index].checked,
                                onChanged: (value) {
                                  context
                                      .read<TaskCubit>()
                                      .updateTask(index, value!);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return Container();
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF3A5337),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Color(0xFFA7C1A8),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Add New Task",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextField(
                    controller: title,
                    decoration: const InputDecoration(
                      labelText: "title",
                      labelStyle: TextStyle(
                        color: Color(0xFF3A5337),
                        fontSize: 20,
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      MaterialButton(
                        color: Colors.black,
                        onPressed: () {
                          context.read<TaskCubit>().addTask(title.text);
                          title.clear();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Add",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      MaterialButton(
                        color: Color(0xFFD9534F),
                        onPressed: () {
                          title.clear();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}