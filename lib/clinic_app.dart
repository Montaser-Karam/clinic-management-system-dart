// Clinic System OOP Task Completed Successfully
enum Specialization { general, pediatric, surgery }

abstract class Person {
  String name;
  int age;

  static int personCount = 0;

  Person(this.name, this.age) {
    personCount++;
  }

  void displayInfo();
}

abstract class Insurable {
  void applyInsurance();
}

class Doctor extends Person {
  Specialization specialization;

  Doctor(super.name, super.age, this.specialization);

  @override
  void displayInfo() {
    print('Doctor Name: $name | Age: $age | Specialization: $specialization');
  }
}

class Patient extends Person implements Insurable {
  String? insuranceCompany;

  Patient(super.name, super.age, {this.insuranceCompany});

  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print('$name has insurance with $insuranceCompany');
    } else {
      print('$name does not have insurance');
    }
  }

  @override
  void displayInfo() {
    print(
      'Patient Name: $name | Age: $age | Insurance: ${insuranceCompany ?? "No Insurance"}',
    );
  }
}

void main() {
  Doctor doctor1 = Doctor("Ahmed Ali", 45, Specialization.surgery);

  Doctor doctor2 = Doctor("Sara Mohamed", 38, Specialization.pediatric);

  Patient patient1 = Patient("Omar Hassan", 20, insuranceCompany: "AXA");

  Patient patient2 = Patient("Mona Adel", 30);

  List<Person> clinicPeople = [doctor1, doctor2, patient1, patient2];

  for (var person in clinicPeople) {
    person.displayInfo();

    if (person is Patient) {
      person.applyInsurance();
    }

    print('----------------------');
  }

  print('Total Persons in System: ${Person.personCount}');
}
