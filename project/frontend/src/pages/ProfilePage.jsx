import { Link, Navigate } from "react-router-dom";
import BorrowedBooks from "../components/BorrowedBooks";
import Header from "../components/Header";
import "../CSS/Profile.css";

function getLibraryId(token) {
    try {
        const encodedPayload = token.split(".")[1];
        if (!encodedPayload) {
            return null;
        }

        const base64Payload = encodedPayload.replace(/-/g, "+").replace(/_/g, "/");
        const paddedPayload = base64Payload.padEnd(
            base64Payload.length + ((4 - (base64Payload.length % 4)) % 4),
            "="
        );
        const payload = JSON.parse(atob(paddedPayload));

        return typeof payload.sub === "string" ? payload.sub : null;
    } catch {
        return null;
    }
}

function ProfilePage() {
    const token = localStorage.getItem("access_token");
    if (!token) {
        return <Navigate to="/login" replace />;
    }

    const libraryId = getLibraryId(token);

    return (
        <div className="profile-page">
            <Header />
            <main className="profile-main">
                <Link className="profile-back-link" to="/">Back to library</Link>
                <section className="profile-card" aria-labelledby="profile-title">
                    <h1 id="profile-title">Your profile</h1>
                    {libraryId ? (
                        <p><strong>Library ID:</strong> {libraryId}</p>
                    ) : (
                        <p role="alert">
                            Your library ID could not be read from this session. Please sign in again.
                        </p>
                    )}
                </section>
                <BorrowedBooks />
            </main>
        </div>
    );
}

export default ProfilePage;
