import { useEffect, useState } from "react";
import { Link } from "react-router-dom";

function BorrowedBooks() {
    const [borrowedBooks, setBorrowedBooks] = useState([]);
    const [viewMode, setViewMode] = useState("all");
    const [loading, setLoading] = useState(true);
    const [loadError, setLoadError] = useState("");
    const [needsLogin, setNeedsLogin] = useState(false);
    const [returningId, setReturningId] = useState(null);
    const [deletingId, setDeletingId] = useState(null);
    const [feedback, setFeedback] = useState(null);

    useEffect(() => {
        const controller = new AbortController();

        async function loadBorrowedBooks() {
            const token = localStorage.getItem("access_token");
            if (!token) {
                setBorrowedBooks([]);
                setNeedsLogin(true);
                setLoading(false);
                return;
            }

            setNeedsLogin(false);
            setLoadError("");
            setLoading(true);

            try {
                const endpoint = viewMode === "current"
                    ? "http://localhost:8000/onlyborrowedbooks"
                    : "http://localhost:8000/users/me/borrowed-books";
                const response = await fetch(endpoint, {
                    headers: {
                        Authorization: `Bearer ${token}`,
                    },
                    signal: controller.signal,
                });
                const data = await response.json();

                if (!response.ok) {
                    throw new Error(data.detail || `Request failed (${response.status})`);
                }
                if (!Array.isArray(data)) {
                    throw new Error("The borrowed books response was not a list.");
                }

                setBorrowedBooks(data);
            } catch (error) {
                if (error.name !== "AbortError") {
                    setLoadError(error.message || "Unable to load borrowed books.");
                }
            } finally {
                if (!controller.signal.aborted) {
                    setLoading(false);
                }
            }
        }

        void loadBorrowedBooks();
        return () => controller.abort();
    }, [viewMode]);

    async function handleReturn(book) {
        const token = localStorage.getItem("access_token");
        if (!token) {
            setNeedsLogin(true);
            return;
        }

        setReturningId(book.transaction_id);
        setFeedback(null);

        try {
            const response = await fetch(
                `http://localhost:8000/transactions/${book.transaction_id}/return`,
                {
                    method: "POST",
                    headers: {
                        Authorization: `Bearer ${token}`,
                    },
                }
            );
            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.detail || `Return failed (${response.status})`);
            }

            if (viewMode === "current") {
                setBorrowedBooks((currentBooks) =>
                    currentBooks.filter((currentBook) =>
                        currentBook.transaction_id !== book.transaction_id
                    )
                );
            } else {
                setBorrowedBooks((currentBooks) => currentBooks.map((currentBook) =>
                    currentBook.transaction_id === book.transaction_id
                        ? { ...currentBook, return_date: data.return_date, late_fee: 0 }
                        : currentBook
                ));
            }
            setFeedback({
                type: "success",
                message: data.message || "Book returned successfully.",
            });
        } catch (error) {
            setFeedback({
                type: "error",
                message: error.message || "Unable to return this book.",
            });
        } finally {
            setReturningId(null);
        }
    }

    async function handleDelete(book) {
        if (!window.confirm("Delete this returned transaction from your history?")) {
            return;
        }

        const token = localStorage.getItem("access_token");
        if (!token) {
            setNeedsLogin(true);
            return;
        }

        setDeletingId(book.transaction_id);
        setFeedback(null);

        try {
            const response = await fetch(
                `http://localhost:8000/transactions/${book.transaction_id}`,
                {
                    method: "DELETE",
                    headers: {
                        Authorization: `Bearer ${token}`,
                    },
                }
            );
            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.detail || `Delete failed (${response.status})`);
            }

            setBorrowedBooks((currentBooks) =>
                currentBooks.filter((currentBook) =>
                    currentBook.transaction_id !== book.transaction_id
                )
            );
            setFeedback({
                type: "success",
                message: data.message || "Returned transaction deleted.",
            });
        } catch (error) {
            setFeedback({
                type: "error",
                message: error.message || "Unable to delete this transaction.",
            });
        } finally {
            setDeletingId(null);
        }
    }

    return (
        <section className="borrowed-books" aria-labelledby="borrowed-books-title">
            <h2 id="borrowed-books-title">Your borrowed books</h2>
            <div className="borrowed-books-filter" aria-label="Borrowed books view">
                <button
                    type="button"
                    className={viewMode === "all" ? "active" : ""}
                    aria-pressed={viewMode === "all"}
                    onClick={() => setViewMode("all")}
                >
                    All borrowed
                </button>
                <button
                    type="button"
                    className={viewMode === "current" ? "active" : ""}
                    aria-pressed={viewMode === "current"}
                    onClick={() => setViewMode("current")}
                >
                    Currently borrowed
                </button>
            </div>

            {feedback && (
                <p
                    className={`borrowed-books-feedback borrowed-books-feedback-${feedback.type}`}
                    role={feedback.type === "error" ? "alert" : "status"}
                >
                    {feedback.message}
                </p>
            )}
            {loading && <p>Loading your borrowed books...</p>}
            {needsLogin && (
                <p>
                    <Link to="/login">Sign in</Link> to view your borrowed books.
                </p>
            )}
            {loadError && <p className="borrowed-books-feedback-error" role="alert">{loadError}</p>}
            {!loading && !needsLogin && !loadError && borrowedBooks.length === 0 && (
                <p>You have not borrowed any books yet.</p>
            )}

            {borrowedBooks.length > 0 && (
                <ul className="borrowed-books-list">
                    {borrowedBooks.map((book) => (
                        <li className="borrowed-book-item" key={book.transaction_id}>
                            <div>
                                <h3>{book.book_title}</h3>
                                <p>Borrowed: {String(book.borrowed_date).slice(0, 10)}</p>
                                <p>Return by: {String(book.return_by_date).slice(0, 10)}</p>
                                {book.return_date ? (
                                    <p>Returned: {String(book.return_date).slice(0, 10)}</p>
                                ) : (
                                    <p>Late fee: {book.late_fee}</p>
                                )}
                            </div>
                            {!book.return_date && (
                                <button
                                    className="book-return-button"
                                    type="button"
                                    onClick={() => handleReturn(book)}
                                    disabled={returningId === book.transaction_id}
                                >
                                    {returningId === book.transaction_id ? "Returning..." : "Return book"}
                                </button>
                            )}
                            {book.return_date && viewMode === "all" && (
                                <button
                                    className="book-return-button book-delete-button"
                                    type="button"
                                    onClick={() => handleDelete(book)}
                                    disabled={deletingId === book.transaction_id}
                                >
                                    {deletingId === book.transaction_id
                                        ? "Deleting..."
                                        : "Delete from history"}
                                </button>
                            )}
                        </li>
                    ))}
                </ul>
            )}
        </section>
    );
}

export default BorrowedBooks;
