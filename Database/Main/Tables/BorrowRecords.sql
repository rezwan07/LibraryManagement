CREATE TABLE [Main].[BorrowRecords]
(
    BorrowId INT IDENTITY(1,1) NOT NULL,
    BookId   INT NOT NULL,
    MemberId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE NULL,

    CONSTRAINT [PK_BorrowRecords]
        PRIMARY KEY CLUSTERED (BorrowId),

    CONSTRAINT [FK_Borrow_Book]
        FOREIGN KEY (BookId)
        REFERENCES [Main].[Books](BookId),

    CONSTRAINT [FK_Borrow_Member]
        FOREIGN KEY (MemberId)
        REFERENCES [Main].[Members](MemberId)
);