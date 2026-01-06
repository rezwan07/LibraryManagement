CREATE FUNCTION Main.GetAvailableCopies
(
    @BookId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @Available INT;

    SELECT @Available =
        b.TotalCopies - COUNT(br.BorrowId)
    FROM Main.Books b
    LEFT JOIN Main.BorrowRecords br
        ON b.BookId = br.BookId
        AND br.ReturnDate IS NULL
    WHERE b.BookId = @BookId
    GROUP BY b.TotalCopies;

    RETURN ISNULL(@Available, 0);
END;