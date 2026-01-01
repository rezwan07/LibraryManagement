using LibraryManagement.Models;
using LibraryManagement.Services;
using Microsoft.AspNetCore.Mvc;

namespace LibraryManagement.Controllers
{
    [ApiController]
    [Route("api/library")]
    public class LibraryController : ControllerBase
    {
        private readonly LibraryService _service;

        public LibraryController(LibraryService service)
        {
            _service = service;
        }

        [HttpGet("books")]
        public IActionResult GetBooks()
        {
            return Ok(_service.GetBooks());
        }

        [HttpPost("books")]
        public IActionResult AddBook(Book book)
        {
            _service.AddBook(book);
            return Ok();
        }

        [HttpPost("borrow")]
        public IActionResult BorrowBook(int bookId, int memberId)
        {
            var success = _service.BorrowBook(bookId, memberId);
            return success ? Ok() : BadRequest("No copies available.");
        }
    }
}
