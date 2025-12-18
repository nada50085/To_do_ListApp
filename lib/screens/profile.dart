import 'package:flutter/material.dart';
import 'package:to_dolist_app/db/db_helper.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';


class ProfilePage extends StatefulWidget {
  final int userId;
  const ProfilePage({super.key, required this.userId});
@override
State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final DataBaseUser dbTasks = DataBaseUser.instance;

  int doneCount = 0;
  int undoneCount = 0;
  String username = '';
  String email = '';
  String title = '';
  String? imagePath;


  @override
  void initState() {
    super.initState();
    
  _loadUserData();
    _loadTaskCounts();
  }

Future<void> _pickImage() async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(source: ImageSource.gallery);

  if (picked != null) {
  if (!mounted) return;

  setState(() {
    imagePath = picked.path;
  });

  await dbTasks.updateUserProfile(widget.userId, title, picked.path);
}
}

 Future<void> _loadUserData() async {
  final user = await dbTasks.getUserById(widget.userId);
  if (!mounted) return;

  if (user != null) {
    setState(() {
      username = user['username'];
      email = user['email'];
      title = user['title'] ?? 'Add your title';
      imagePath = user['imagePath'];
    });
  }
}

Future<void> _loadTaskCounts() async {
  int done = await dbTasks.getDoneTasksCount(widget.userId);
  int undone = await dbTasks.getUndoneTasksCount(widget.userId);

  if (!mounted) return;

  setState(() {
    doneCount = done;
    undoneCount = undone;
  });
}


  @override
  Widget build(BuildContext context) {
    
  ImageProvider avatarImage;
  if (imagePath != null &&
      imagePath!.isNotEmpty &&
      File(imagePath!).existsSync()) {
    avatarImage = FileImage(File(imagePath!));
  } else {
    avatarImage =
        const AssetImage("images/Screenshot 2025-04-27 145329.png");
  }


    return  DefaultTabController(
      length: 2,
      child: Scaffold(
         backgroundColor: const Color.fromARGB(255, 227, 223, 245),
         
        appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 110, 48, 246),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
      'Profile',
      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
        ),
      ),
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20,),
          CircleAvatar(
            radius: 70,
            backgroundImage: avatarImage,
          ),
          
           SizedBox(height: 5),
            GestureDetector(
              onTap: _pickImage,
              child: Text("Edit",
              style: TextStyle(
                color:const Color.fromARGB(255, 118, 68, 255) ,
                fontSize:15 ,
                 fontWeight: FontWeight.bold,
                 ),),
            ),

          SizedBox(height: 20),
         Text("Welcome back ,$username",
         style: TextStyle(
          fontSize: 22,
           fontWeight: FontWeight.bold),
           ),
           SizedBox(height: 25),
           Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: Container(
               padding: EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              height: 50,
               decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 230, 240, 248),      
                  borderRadius: BorderRadius.circular(15),
                   ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 Icon(Icons.person, 
                 color: const Color.fromARGB(255, 15, 16, 120), 
                 size: 30),
                  Text(
                       title.isEmpty ? "Add your title" : title,
                       style: const TextStyle(
                         color:  const Color.fromARGB(255, 15, 16, 120), 
                         fontSize: 18, 
                         fontWeight: FontWeight.bold
                       ),
                     ),
                      IconButton(
                           icon: const Icon(
                             Icons.edit,
                             size: 20,
                             color: Color.fromARGB(255, 110, 48, 246),
                           ),
                           onPressed: _showEditTitleDialog,
                         ),
                ],
              ),
            ),
          ),
           SizedBox(height: 15,),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: Container(
               padding: EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              height: 50,
               decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 230, 240, 248),      
                  borderRadius: BorderRadius.circular(15),
                   ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 Icon(Icons.email, 
                 color: const Color.fromARGB(255, 15, 16, 120), 
                 size: 30),
                  Text(
                   email,
                    style: TextStyle(
                      color:  const Color.fromARGB(255, 15, 16, 120), 
                      fontSize: 18, 
                    fontWeight: FontWeight.bold),
                  ),
                   Icon(Icons.edit,
                   size: 20,color: const Color.fromARGB(255, 230, 240, 248), 
                         ),
                ],
              ),
            ),
          ),
           SizedBox(height: 15),
          Divider(color: Colors.grey,endIndent:30 ,indent: 30,) ,
           SizedBox(height: 15),
           
          //////////////////////////////////
          Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           SizedBox(
            width: double.infinity,
            child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Tasks",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold, ),),
               
                Text("${doneCount + undoneCount}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 10, 3, 3) ),),
              ],
            ),
          ),
          
            SizedBox(height: 15),
          SizedBox(
              width: double.infinity,
            child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Done Tasks",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold, ),),
              
                Text("$doneCount",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 117, 169, 57) ),),
              ],
            ),
          ),
            SizedBox(height: 15),
             SizedBox(
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Undone Tasks",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold, ),),
                
                Text("$undoneCount",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 221, 35, 35) ),),
              ],
            ),
          ),
          
            
        ],
      ),
            ),
      
           
        ],
      ),

      
      ),
    );
  }
  
////////////////////////////////////
////////////////////////////////////
void _showEditTitleDialog() {
  final TextEditingController titleController =
      TextEditingController(text: title);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit Title"),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(
            hintText: " ",
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text("Save"),
            onPressed: () async {
              final newTitle = titleController.text.trim();

              setState(() {
                title = newTitle;
              });

              await dbTasks.updateUserProfile(
                widget.userId,
                title,
                imagePath ?? '',
              );

              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
}

}