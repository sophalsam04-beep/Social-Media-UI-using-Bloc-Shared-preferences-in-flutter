class PostModel{
    final String name;
    final String profileImage;
    final String postImage;
    final String caption;

    PostModel({required this.name, required this.profileImage, required this.postImage, required this.caption});


    Map<String, dynamic> toJson(){
        return {
          'name' : name,
          'profileImage' : profileImage,
          'postImage' : postImage,
          'caption' : caption,
        };
    }

    factory PostModel.fromJson(Map<String,dynamic> json){
        return PostModel(
          name: json['name'],
           profileImage: json['profileImage'],
            postImage: json['postImage'],
             caption: json['caption']
             );
    }
}