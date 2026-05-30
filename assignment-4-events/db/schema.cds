namespace platform.events;

type Email  : String(100);
type Phone  : String(15);
type Amount : Decimal(10,2);
type Rating : Decimal(2,1);
type Name   : String(100);
type URL    : String(300);

type VenueType : String enum {
    Auditorium; ConferenceHall; Outdoor; Virtual;
}

type EventType : String enum {
    Conference; Workshop; Seminar; Webinar; Meetup;
}

type EventStatus : String enum {
    Draft; Published; Ongoing; Completed; Cancelled;
}

type TicketType : String enum {
    General; VIP; Student;
}

type RegistrationStatus : String enum {
    Confirmed; Cancelled; Waitlisted; Attended;
}

entity Venues {
    key ID            : UUID;
    name              : Name not null;
    address           : String(300);
    city              : String(100);
    capacity          : Integer;
    type              : VenueType;
    amenities         : String(300);
    hourlyRate        : Amount;
    contactPerson     : Name;
    phone             : Phone;
    isActive          : Boolean default true;
}

entity Events {
    key ID            : UUID;
    title             : String(200) not null;
    description       : String(500);
    eventType         : EventType;
    venueId           : UUID;
    startDate         : Date;
    endDate           : Date;
    startTime         : Time;
    endTime           : Time;
    maxAttendees      : Integer;
    registeredCount   : Integer default 0;
    ticketPrice       : Amount;
    status            : EventStatus default 'Draft';
    organizerName     : Name;
    organizerEmail    : Email;
    tags              : String(200);
}

entity Speakers {
    key ID            : UUID;
    name              : Name not null;
    email             : Email;
    phone             : Phone;
    bio               : String(500);
    company           : String(100);
    designation       : String(100);
    expertise         : String(200);
    photoUrl          : URL;
    rating            : Rating;
    totalTalks        : Integer;
    isActive          : Boolean default true;
}

entity EventSpeakers {
    key eventId         : UUID;
    key speakerId       : UUID;
    topic               : String(200);
    sessionTime         : Time;
    sessionDuration     : Integer;
    roomNumber          : String(20);
}

entity Registrations {
    key ID              : UUID;
    eventId             : UUID;
    attendeeName        : Name;
    attendeeEmail       : Email;
    attendeePhone       : Phone;
    company             : String(100);
    ticketType          : TicketType;
    registrationDate    : Date;
    status              : RegistrationStatus default 'Confirmed';
    amountPaid          : Amount;
    paymentId           : String(50);
}

entity Feedback {
    key ID              : UUID;
    eventId             : UUID;
    attendeeEmail       : Email;
    overallRating       : Rating;
    contentRating       : Rating;
    venueRating         : Rating;
    speakerRating       : Rating;
    comment             : String(500);
    submittedAt         : DateTime;
}