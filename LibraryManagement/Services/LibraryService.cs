using LibraryManagement.Models;

namespace LibraryManagement.Services
{
    public class LibraryService
    {
        private readonly List<Book> _books = [];
        private readonly List<Member> _members = [];
        private readonly List<BorrowRecord> _borrows = [];

        public IEnumerable<Book> GetBooks() => _books;

        public void AddBook(Book book)
        {
            book.BookId = _books.Count + 1;
            _books.Add(book);
        }

        public bool BorrowBook(int bookId, int memberId)
        {
            var book = _books.FirstOrDefault(b => b.BookId == bookId);
            if (book == null) return false;

            var borrowedCount = _borrows.Count(b =>
                b.BookId == bookId && b.ReturnDate == null);

            if (borrowedCount >= book.TotalCopies)
                return false;

            _borrows.Add(new BorrowRecord
            {
                BorrowRecordId = _borrows.Count + 1,
                BookId = bookId,
                MemberId = memberId,
                BorrowDate = DateTime.Now
            });

            return true;
        }
    }
}
