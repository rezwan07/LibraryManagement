CREATE TABLE Main.Members
(
    MemberId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150),
    JoinDate DATE NOT NULL,
    IsActive BIT NOT NULL
);