class Users{
  String uname,password,email;

 Users(this.uname,this.email,this.password) ;
 Map<String,dynamic>toJson()=>{
   'UserName':uname,
   'Password':password,
   'Email':email,

 };
}