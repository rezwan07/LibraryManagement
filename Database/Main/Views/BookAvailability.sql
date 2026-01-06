CREATE VIEW Main.BookAvailability
AS
SELECT
    b.BookId,
    b.Title,
    b.Author,
    b.TotalCopies,
    Main.GetAvailableCopies(b.BookId) AS AvailableCopies
FROM Main.Books b;