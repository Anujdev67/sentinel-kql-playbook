CREATE DATABASE CrimeAnalysisDB;
USE CrimeAnalysisDB;

-- Create Victims table
CREATE TABLE Victims (
    VictimID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    ContactInfo VARCHAR(255)
);

-- Create Suspects table
CREATE TABLE Suspects (
    SuspectID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    ContactInfo VARCHAR(255)
);

-- Create LawEnforcementAgencies table
CREATE TABLE LawEnforcementAgencies (
    AgencyID INT PRIMARY KEY AUTO_INCREMENT,
    AgencyName VARCHAR(100),
    Jurisdiction VARCHAR(100),
    ContactInfo VARCHAR(255)
);

-- Create Officers table
CREATE TABLE Officers (
    OfficerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BadgeNumber VARCHAR(50),
    Officer_Rank VARCHAR(50),
    ContactInfo VARCHAR(255),
    AgencyID INT,
    FOREIGN KEY (AgencyID) REFERENCES LawEnforcementAgencies(AgencyID)
);

DROP TABLE IF EXISTS Officers;
DROP TABLE IF EXISTS LawEnforcementAgencies;
CREATE TABLE LawEnforcementAgencies (
    AgencyID INT PRIMARY KEY AUTO_INCREMENT,
    AgencyName VARCHAR(100),
    Jurisdiction VARCHAR(100),
    ContactInfo VARCHAR(255)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS Officers (
    OfficerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BadgeNumber VARCHAR(50),
    Officer_Rank VARCHAR(50),
    ContactInfo VARCHAR(255),
    AgencyID INT,
    FOREIGN KEY (AgencyID) REFERENCES LawEnforcementAgencies(AgencyID)
) ENGINE=InnoDB;



SHOW TABLE STATUS WHERE Name = 'LawEnforcementAgencies';




-- Create Incidents table
CREATE TABLE Incidents (
    IncidentID INT PRIMARY KEY AUTO_INCREMENT,
    IncidentType VARCHAR(100),
    IncidentDate DATE,
    Location VARCHAR(255),
    Description TEXT,
    Status VARCHAR(50),
    VictimID INT,
    SuspectID INT,
    FOREIGN KEY (VictimID) REFERENCES Victims(VictimID),
    FOREIGN KEY (SuspectID) REFERENCES Suspects(SuspectID)
);

-- Create Evidence table
CREATE TABLE Evidence (
    EvidenceID INT PRIMARY KEY AUTO_INCREMENT,
    Description TEXT,
    LocationFound VARCHAR(255),
    IncidentID INT,
    FOREIGN KEY (IncidentID) REFERENCES Incidents(IncidentID)
);

-- Create Reports table
CREATE TABLE Reports (
    ReportID INT PRIMARY KEY AUTO_INCREMENT,
    IncidentID INT,
    ReportingOfficer INT,
    ReportDate DATE,
    ReportDetails TEXT,
    Status VARCHAR(50),
    FOREIGN KEY (IncidentID) REFERENCES Incidents(IncidentID),
    FOREIGN KEY (ReportingOfficer) REFERENCES Officers(OfficerID)
);

-- insert data into Victims table


INSERT INTO Victims (FirstName, LastName, DateOfBirth, Gender, ContactInfo) 
VALUES ('Ankit', 'Sharma', '1990-05-15', 'Male', '123 MG Road, Bhopal, 9876543210');

INSERT INTO Victims (FirstName, LastName, DateOfBirth, Gender, ContactInfo) 
VALUES ('Sakshi', 'Jain', '1992-08-20', 'Female', '45 GTB Nagar, Indore, 9123456789');

-- insert data into Suspects table
INSERT INTO Suspects (FirstName, LastName, DateOfBirth, Gender, ContactInfo) 
VALUES ('Ravi', 'Verma', '1988-12-01', 'Male', '22 Laxmi Nagar, Bhopal, 3216549870');

INSERT INTO Suspects (FirstName, LastName, DateOfBirth, Gender, ContactInfo) 
VALUES ('Pooja', 'Singh', '1995-09-15', 'Female', '67 Nehru Colony, Jabalpur, 9876543211');

-- LawEnforce

INSERT INTO LawEnforcementAgencies (AgencyName, Jurisdiction, ContactInfo) 
VALUES ('Madhya Pradesh Police', 'Bhopal', 'Police Headquarters, Bhopal, 9876541234');

INSERT INTO LawEnforcementAgencies (AgencyName, Jurisdiction, ContactInfo) 
VALUES ('Indore City Police', 'Indore', 'Indore City Center, Indore, 9123454321');

-- Officers

INSERT INTO Officers (FirstName, LastName, BadgeNumber, Officer_Rank, ContactInfo, AgencyID) 
VALUES ('Rajesh', 'Kumar', 'MP001', 'Inspector', '9876541230', 1);

INSERT INTO Officers (FirstName, LastName, BadgeNumber, Officer_Rank, ContactInfo, AgencyID) 
VALUES ('Neha', 'Chaudhary', 'MP002', 'Sub-Inspector', '9123459876', 2);

-- Incidents
INSERT INTO Incidents (IncidentType, IncidentDate, Location, Description, Status, VictimID, SuspectID) 
VALUES ('Robbery', '2024-07-25', 'New Market, Bhopal', 'A robbery took place at New Market.', 'Open', 1, 1);

INSERT INTO Incidents (IncidentType, IncidentDate, Location, Description, Status, VictimID, SuspectID) 
VALUES ('Assault', '2024-08-10', 'Rajwada, Indore', 'An assault occurred at Rajwada.', 'Under Investigation', 2, 2);

-- Evidence
INSERT INTO Evidence (Description, LocationFound, IncidentID) 
VALUES ('CCTV footage', 'New Market, Bhopal', 1);

INSERT INTO Evidence (Description, LocationFound, IncidentID) 
VALUES ('Fingerprint samples', 'Rajwada, Indore', 2);


-- Reports 
INSERT INTO Reports (IncidentID, ReportingOfficer, ReportDate, ReportDetails, Status) 
VALUES (1, 1, '2024-08-01', 'Initial report submitted by Inspector Rajesh Kumar.', 'Draft');

INSERT INTO Reports (IncidentID, ReportingOfficer, ReportDate, ReportDetails, Status) 
VALUES (2, 2, '2024-08-15', 'Follow-up report by Sub-Inspector Neha Chaudhary.', 'Finalized');



