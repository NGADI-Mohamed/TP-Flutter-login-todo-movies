class User {
  String id;
  String name;
  String email;
  String password;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
  });

  String getInitials(){
    // store the name words in a list
    List<String> names = name.trim().split(' ');
    // if there is 2 words or more => return the first letter from the first 2 words
    if(names.length >= 2){
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return names[0][0].toUpperCase();
  }

}
