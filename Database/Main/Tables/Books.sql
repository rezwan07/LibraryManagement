CREATE TABLE [Main].[Books]
(
	[BookId] int IDENTITY(1,1) NOT NULL,
	[Title] NVARCHAR(200) NOT NULL,
	[Author]       NVARCHAR(150) NOT NULL,
    [TotalCopies]  INT NOT NULL,
    [AvailableCopies] INT NOT NULL,

    CONSTRAINT [PK_Books] PRIMARY KEY CLUSTERED ([BookId])
)
