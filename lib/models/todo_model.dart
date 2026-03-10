 class Todo {
    String id;
    String title;
    bool isCompleted;


 Todo({
  required this.id,
  required this.title,
   this.isCompleted=false,
 });


 Todo copyWith({bool? isCompleted}){
  return Todo(
   id: this.id,
   title: this.title,
   isCompleted: isCompleted ?? this.isCompleted
  );}
}





