class Student {
  int? id;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? gender;
  String? address;


  Student({
    this.id,
    this.lastName,
    this.firstName,
    this.phoneNumber,
    this.gender,
    this.address,
  });


  Student.setNameFull({this.id, this.firstName, this.lastName});

  void setId(int id) => this.id = id;
  int getId() => this.id ?? 0;


  void setFirstName(String name) => this.firstName = name;
  String getFirstName() => this.firstName ?? "";


  void setLastName(String name) => this.lastName = name;
  String getLastName() => this.lastName ?? "";
}