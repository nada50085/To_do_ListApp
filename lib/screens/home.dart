import 'package:flutter/material.dart';
import 'package:to_dolist_app/db/db_helper.dart';

class HomePage extends StatefulWidget {
   final int userId;
  const HomePage({super.key, required this.userId});
 
@override
State<HomePage> createState() => MyAppState();

}

class MyAppState extends State<HomePage> {

  final DataBaseUser dbTasks = DataBaseUser.instance;

  final TextEditingController _taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      
      length: 2,
      child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 227, 223, 245),
        appBar:AppBar(
        backgroundColor: Color.fromARGB(255, 110, 48, 246),
        centerTitle: true,
        title: Text(
      'To-do List',
      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
        ),
      
          ),
      
        body: 
        Column(
        children: [
      SizedBox(height: 20,),
      Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: 
                  TextField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      labelText: 'Enter new Task',
                      border: OutlineInputBorder( borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                
             
            ),
          ),
           
            
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: SizedBox(
           width: 50,   
          height: 50, 
          child: ElevatedButton(
            onPressed: () async {
              if (_taskController.text.isNotEmpty) {
               await dbTasks.insertTaskForUser(_taskController.text, widget.userId);

                _taskController.clear();
                setState(() {});
              }
            },
            style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(
                color:  Color.fromARGB(255, 110, 48, 246), 
                width: 1.5,           
                 ),
          ),
          backgroundColor: const Color.fromARGB(255, 249, 249, 250),
          padding: EdgeInsets.zero,     
          alignment: Alignment.center,   
        ),
            child: const Icon(
              Icons.add,
              color:  Color.fromARGB(255, 110, 48, 246), 
              size: 28,
            ),
          ),
        ),
      ),
      
        ],
      ),
       SizedBox(height: 20,),
      
      Expanded(
        child: FutureBuilder(
         future: dbTasks.getTasksForUser(widget.userId),

          builder: (context, snapshot) {
      
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
      
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No Tasks Yet"));
            }
      
            final tasks = snapshot.data!;
      
        return ListView.builder(
         itemCount: tasks.length,
        itemBuilder: (context, index) {
      
      Color tileColor = const Color.fromARGB(255, 246, 245, 247); 
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: tileColor, 
            borderRadius: BorderRadius.circular(20), 
            border: Border.all(
              color:  Color.fromARGB(255, 110, 48, 246), 
              width: 1.5,        
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(2, 3), 
              ),
            ],
          ),
          child: Row(
            children: [
             
              Checkbox(
                fillColor: MaterialStateProperty.resolveWith<Color?>(
                   (states) {
                     if (states.contains(MaterialState.selected)) {
                     return const Color.fromARGB(255, 97, 234, 108); 
                         }
                           return  const Color.fromARGB(255, 227, 223, 245); 
                          },
                          ),
                checkColor: const Color.fromARGB(255, 247, 248, 247),
                value: tasks[index]['done'] == 1,
                onChanged: (value) async {
                  await dbTasks.updateTaskStatus(
                    tasks[index]['id'],
                    value! ? 1 : 0,
                  );
                  setState(() {});
                },
              ),
              SizedBox(width: 20,),
      
             
              Expanded(
                child: Text(
                  tasks[index]['taskname'],
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                    color:  Colors.black,
                  ),
                ),
              ),
      
              IconButton(
                icon: const Icon(Icons.edit, color: Color.fromARGB(255, 110, 48, 246), ),
                onPressed: () {
                  _editTaskDialog(
                    tasks[index]['id'],
                    tasks[index]['taskname'],
                  );
                },
              ),
      
              // Delete button
              IconButton(
                icon: const Icon(Icons.delete, color: Color.fromARGB(255, 9, 2, 1)),
                onPressed: () async {
                  await dbTasks.deleteTask(tasks[index]['id']);
                  setState(() {});
                },
              ),
            ],
          ),
        ),
      );
        },
      );
    
          },
        ),
      ),
        ],
      ),
      
      ),
    );
  }

/////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////
void _editTaskDialog(int id, String oldTask) {
  TextEditingController editController =
      TextEditingController(text: oldTask);

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Edit Task"),
      content: TextField(
        controller: editController,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () async {
            await dbTasks.updateTask(id, editController.text);
            Navigator.pop(context);
            setState(() {});
          },
          child: const Text("Save"),
        ),
      ],
    ),
  );
}

}
