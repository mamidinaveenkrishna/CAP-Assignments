namespace edu.university;

type Email      : String(100);
type Phone      : String(15);
type Percentage : Decimal(5,2);
type GradePoint : Decimal(3,1);
type Semester   : Integer;

type Designation : String enum {
    Assistant; Associate; Full; Distinguished;
}

type EnrollmentStatus : String enum {
    Enrolled; Dropped; Completed;
}

type Grade : String enum {
    A; B; C; D; F;
}

type ExamType : String enum {
    Midterm; Final; Quiz; Assignment;
}

entity Departments {
    key code          : String(10);
    name              : String(100) not null;
    building          : String(100);
    headProfessor     : String(100);
    establishedYear   : Integer;
}

entity Professors {
    key ID            : UUID;
    firstName         : String(100) not null;
    lastName          : String(100) not null;
    email             : Email;
    phone             : Phone;
    departmentCode    : String(10);
    designation       : Designation;
    joinDate          : Date;
    salary            : Decimal(10,2);
    officeRoom        : String(20);
    isActive          : Boolean default true;
}

entity Courses {
    key code          : String(10);
    title             : String(100) not null;
    description       : String(300);
    credits           : Integer;
    maxStudents       : Integer;
    currentEnrolled   : Integer default 0;
    semester          : Semester;
    departmentCode    : String(10);
    professorId       : UUID;
    schedule          : String(50);
    roomNumber        : String(20);
    isActive          : Boolean default true;
}

entity Students {
    key ID            : UUID;
    rollNumber        : String(20);
    firstName         : String(100) not null;
    lastName          : String(100) not null;
    email             : Email;
    phone             : Phone;
    dateOfBirth       : Date;
    admissionYear     : Integer;
    currentSemester   : Semester;
    cgpa              : GradePoint;
    departmentCode    : String(10);
    isActive          : Boolean default true;
}

entity Enrollments {
    key studentId     : UUID;
    key courseCode    : String(10);
    enrollmentDate    : Date;
    status            : EnrollmentStatus default 'Enrolled';
    grade             : Grade;
    gradePoints       : GradePoint;
    attendancePercent : Percentage;
}

entity Exams {
    key ID            : UUID;
    courseCode        : String(10);
    examType          : ExamType;
    date              : Date;
    maxMarks          : Integer;
    weightagePercent  : Percentage;
}