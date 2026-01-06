CREATE PROCEDURE Main.BorrowBook
    @BookId INT,
    @MemberId INT
AS
BEGIN
    SET NOCOUNT ON;

    IF (Main.GetAvailableCopies(@BookId) <= 0)
    BEGIN
        RAISERROR('No copies available', 16, 1);
        RETURN;
    END

    INSERT INTO Main.BorrowRecords
        (BookId, MemberId, BorrowDate)
    VALUES
        (@BookId, @MemberId, GETDATE());
END;