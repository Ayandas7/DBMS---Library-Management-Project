import { useEffect, useMemo, useState } from "react";
import { Link, useSearchParams } from "react-router-dom";
import BorrowBookButton from "../components/BorrowBookButton";
import Header from "../components/Header";
import "../CSS/Books.css";

function BooksPage() {
    const [searchParams] = useSearchParams();
    const [books, setBooks] = useState([]);
    const [loading, setLoading] = useState(true);
    const [loadError, setLoadError] = useState("");
    const [userId, setUserId] = useState(null);
    const [query, setQuery] = useState(searchParams.get("q") || "");
    const [category, setCategory] = useState("All categories");
    const [availability, setAvailability] = useState("All");
    const [sortOrder, setSortOrder] = useState("most-popular");

    useEffect(() => {
        const controller = new AbortController();

        async function verifyLogin() {
            try {
                const token = localStorage.getItem("access_token");

                if (!token) {
                    return;
                }

                const response = await fetch("http://localhost:8000/users/me", {
                    method: "GET",
                    headers: {
                        Authorization: `Bearer ${token}`,
                    },
                    signal: controller.signal,
                });

                if (!response.ok) {
                    return;
                }

                const data = await response.json();
                if (!controller.signal.aborted) {
                    
                    setUserId(data.user_id);
                }
            } catch (error) {
                if (error.name !== "AbortError") {
                    console.error("Authentication check failed:", error);
                }
            }
        }

        async function loadBooks() {
            try {
                const response = await fetch("http://localhost:8000/books", {
                    signal: controller.signal,
                });
                if (!response.ok) {
                    throw new Error(`Request failed (${response.status})`);
                }

                const data = await response.json();
                if (!Array.isArray(data)) {
                    throw new Error("The books response was not a list.");
                }

                setBooks(data.map((book) => {
                    const popularity = Number(book.POPULARITY);

                    return {
                        id: book.ISBN,
                        title: book.TITLE,
                        author: Array.isArray(book.AUTHORNAME)
                            ? book.AUTHORNAME.join(", ")
                            : book.AUTHORNAME ?? "",
                        category: book.Genre,
                        year: book.Published_Year,
                        available: Number(book.AVAILABLE_COPIES),
                        popularity: Number.isFinite(popularity) ? popularity : 0,
                        cover: "default",
                    };
                }));
            } catch (error) {
                if (error.name !== "AbortError") {
                    setLoadError(error.message || "Unable to load books.");
                }
            } finally {
                if (!controller.signal.aborted) {
                    setLoading(false);
                }
            }
        }

        void verifyLogin();
        loadBooks();
        return () => controller.abort();
    }, []);

    function handleBookBorrowed(isbn) {
        setBooks((currentBooks) => currentBooks.map((book) =>
            book.id === isbn
                ? { ...book, available: Math.max(0, book.available - 1) }
                : book
        ));
    }

    const categories = ["All categories", ...new Set(books.map((book) => book.category))];

    const filteredBooks = useMemo(() => {
        const normalizedQuery = query.trim().toLowerCase();

        const matchingBooks = books.filter((book) => {
            const matchesQuery =
                !normalizedQuery ||
                book.title.toLowerCase().includes(normalizedQuery) ||
                book.author.toLowerCase().includes(normalizedQuery);
            const matchesCategory =
                category === "All categories" || book.category === category;
            const matchesAvailability =
                availability === "All" ||
                (availability === "Available" && book.available > 0) ||
                (availability === "Unavailable" && book.available === 0);

            return matchesQuery && matchesCategory && matchesAvailability;
        });

        return matchingBooks.sort((first, second) => {
            if (sortOrder === "title-asc") {
                return first.title.localeCompare(second.title);
            }
            if (sortOrder === "title-desc") {
                return second.title.localeCompare(first.title);
            }
            return sortOrder === "most-popular"
                ? second.popularity - first.popularity
                : first.popularity - second.popularity;
        });
    }, [books, query, category, availability, sortOrder]);

    return (
        <div className="books-page">
            <Header />

            <main className="books-main">
                <div className="books-heading">
                    <div>
                        <Link className="books-breadcrumb" to="/">Library</Link>
                        <span aria-hidden="true"> / </span>
                        <span>Catalogue</span>
                    </div>
                    <h1>Explore our books</h1>
                    <p>
                        {loading
                            ? "Loading books..."
                            : `${filteredBooks.length} title${filteredBooks.length === 1 ? "" : "s"} found`}
                    </p>
                </div>

                <section className="books-toolbar" aria-label="Book filters">
                    <label className="books-search">
                        <span className="visually-hidden">Search books</span>
                        <svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8">
                            <circle cx="10.8" cy="10.8" r="7.1" />
                            <path d="m16 16 5 5" />
                        </svg>
                        <input
                            type="search"
                            value={query}
                            onChange={(event) => setQuery(event.target.value)}
                            placeholder="Search by title or author"
                        />
                    </label>

                    <label className="books-select">
                        <span className="visually-hidden">Category</span>
                        <select value={category} onChange={(event) => setCategory(event.target.value)}>
                            {categories.map((item) => <option key={item}>{item}</option>)}
                        </select>
                    </label>

                    <label className="books-select">
                        <span className="visually-hidden">Availability</span>
                        <select value={availability} onChange={(event) => setAvailability(event.target.value)}>
                            <option>All</option>
                            <option>Available</option>
                            <option>Unavailable</option>
                        </select>
                    </label>

                    <label className="books-select">
                        <span className="visually-hidden">Sort books</span>
                        <select value={sortOrder} onChange={(event) => setSortOrder(event.target.value)}>
                            <option value="most-popular">Most popular</option>
                            <option value="least-popular">Least popular</option>
                            <option value="title-asc">Title (A-Z)</option>
                            <option value="title-desc">Title (Z-A)</option>
                        </select>
                    </label>
                </section>

                {loadError ? (
                    <section className="books-empty" role="alert">
                        <h2>Books could not be loaded</h2>
                        <p>{loadError}</p>
                    </section>
                ) : loading ? null : filteredBooks.length > 0 ? (
                    <section className="books-grid" aria-label="Library books">
                        {filteredBooks.map((book) => (
                            <article className="book-card" key={book.id}>
                                <div className={`book-cover book-cover-${book.cover}`} aria-label={`${book.title} cover`}>
                                    <div className="book-cover-lines" aria-hidden="true">
                                        <span />
                                        <span />
                                        <span />
                                    </div>
                                </div>
                                <div className="book-details">
                                    <span className="book-category">{book.category}</span>
                                    <h2>{book.title}</h2>
                                    <p className="book-author">by {book.author}</p>
                                    <div className="book-meta">
                                        <span>{book.year}</span>
                                        <span className={book.available ? "status-available" : "status-unavailable"}>
                                            {book.available ? `${book.available} available` : "Unavailable"}
                                        </span>
                                    </div>
                                    <BorrowBookButton
                                        isbn={book.id}
                                        title={book.title}
                                        available={book.available}
                                        userId={userId}
                                        onBorrowed={handleBookBorrowed}
                                    />
                                </div>
                            </article>
                        ))}
                    </section>
                ) : (
                    <section className="books-empty">
                        <h2>No books found</h2>
                        <p>Try a different title, author, or filter.</p>
                        <button type="button" onClick={() => {
                            setQuery("");
                            setCategory("All categories");
                            setAvailability("All");
                        }}>
                            Clear filters
                        </button>
                    </section>
                )}
            </main>
        </div>
    );
}

export default BooksPage;
