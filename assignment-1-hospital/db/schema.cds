namespace hospital.management;

type Name        : String(100);
type Phone       : String(15);
type Email       : String(100);
type Amount      : Decimal(10,2);
type MedicalNote : String(500);


type Gender : String enum {
    Male; Female; Other;
}

type BloodGroup : String enum {
    APlus  = 'A+';
    AMinus = 'A-';
    BPlus  = 'B+';
    BMinus = 'B-';
    OPlus  = 'O+';
    OMinus = 'O-';
    ABPlus = 'AB+';
    ABMinus= 'AB-';
}

type AppointmentStatus : String enum {
    Scheduled; Completed; Cancelled; NoShow;
}


entity Departments {
    key ID       : UUID;
    name         : String(100) not null;
    floor        : Integer;
    head         : Name;
    capacity     : Integer;
    phone        : Phone;
    isActive     : Boolean default true;
}

entity Doctors {
    key ID             : UUID;
    firstName          : Name not null;
    lastName           : Name not null;
    specialization     : String(100);
    qualification      : String(100);
    experience         : Integer;
    fee                : Amount;
    departmentId       : UUID;
    phone              : Phone;
    email              : Email;
    availableDays      : String(50);
    isActive           : Boolean default true;
}

entity Patients {
    key ID               : UUID;
    firstName            : Name not null;
    lastName             : Name not null;
    dateOfBirth          : Date;
    gender               : Gender;
    bloodGroup           : BloodGroup;
    phone                : Phone;
    email                : Email;
    address              : String(300);
    emergencyContact     : Phone;
    registrationDate     : Date;
}

entity Appointments {
    key ID               : UUID;
    patientId            : UUID;
    doctorId             : UUID;
    appointmentDate      : Date;
    appointmentTime      : Time;
    status               : AppointmentStatus default 'Scheduled';
    reason               : String(300);
    notes                : MedicalNote;
    fee                  : Amount;
}

entity MedicalRecords {
    key ID               : UUID;
    patientId            : UUID;
    doctorId             : UUID;
    appointmentId        : UUID;
    diagnosis            : String(300);
    prescription         : MedicalNote;
    testRecommended      : String(200);
    recordDate           : Date;
}