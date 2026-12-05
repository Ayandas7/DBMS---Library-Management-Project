import { useState } from "react";
import { Link } from "react-router-dom";

function BorrowBookButton({ isbn, title, available, userId, onBorrowed }) {
    const [isBorrowing, setIsBorrowing] = useState(false);
    const [feedback, setFeedback] = useState(null);

    async function handleBorrow() {
        if (userId === null) {
            setFeedback({
                type: "error",
                message: "Sign in to borrow this book.",
                needsLogin: true,
            });
            return;
        }

        const token = localStorage.getItem("access_token");
        if (!token) {
            setFeedback({
                type: "error",
                message: "Your session has expired. Sign in again to borrow this book.",
                needsLogin: true,
            });
            return;
        }

        setIsBorrowing(true);
        setFeedback(null);

        try {
            const response = await fetch("http://localhost:8000/borrow", {
                method: "POST",
                headers: {
                    Authorization: `Bearer ${token}`,
                    "Content-Type": "application/json",
                },
                body: JSON.stringify({ isbn }),
            });
            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.detail || `Borrow failed (${response.status})`);
            }

            onBorrowed(isbn);
            setFeedback({
                type: "success",
                message: data.message || "Book borrowed successfully.",
            });
        } catch (error) {
            setFeedback({
                type: "error",
                message: error.message || "Unable to borrow this book.",
            });
        } finally {
            setIsBorrowing(false);
        }
    }

    return (
        <>
            <button
                className="book-borrow-button"
                type="button"
                onClick={handleBorrow}
                disabled={available <= 0 || isBorrowing}
                aria-label={`Borrow ${title}`}
            >
                {isBorrowing ? "Borrowing..." : "Borrow"}
            </button>
            {feedback && (
                <p
                    className={`book-borrow-feedback book-borrow-feedback-${feedback.type}`}
                    role={feedback.type === "error" ? "alert" : "status"}
                >
                    {feedback.message}{" "}
                    {feedback.needsLogin && <Link to="/login">Sign in</Link>}
                </p>
            )}
        </>
    );
}

export default BorrowBookButton;
