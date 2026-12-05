import { useEffect, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import "../CSS/AccountMenu.css";

function AccountMenu() {
    const navigate = useNavigate();
    const [isSignedIn, setIsSignedIn] = useState(
        () => Boolean(localStorage.getItem("access_token"))
    );

    useEffect(() => {
        function syncAuthentication() {
            setIsSignedIn(Boolean(localStorage.getItem("access_token")));
        }

        window.addEventListener("storage", syncAuthentication);
        return () => window.removeEventListener("storage", syncAuthentication);
    }, []);

    function handleSignOut() {
        localStorage.removeItem("access_token");
        setIsSignedIn(false);
        navigate("/", { replace: true });
    }

    return (
        <div className="account-menu">
            <Link
                className="account-button"
                to={isSignedIn ? "/profile" : "/login"}
                aria-label={isSignedIn ? "Account, view profile" : "Account, sign in"}
                aria-describedby="account-popover"
            >
                <svg
                    aria-hidden="true"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    strokeWidth="1.8"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                >
                    <circle cx="12" cy="8" r="4" />
                    <path d="M5 21v-2a7 7 0 0 1 14 0v2" />
                </svg>
            </Link>
            <nav className="account-popover" id="account-popover" aria-label="Account options">
                {isSignedIn ? (
                    <>
                        <strong>Your account</strong>
                        <Link className="account-menu-link" to="/profile">Profile</Link>
                        <button className="account-menu-signout" type="button" onClick={handleSignOut}>
                            Sign out
                        </button>
                    </>
                ) : (
                    <>
                        <strong>Account</strong>
                        <span>Sign in to access your library profile.</span>
                        <Link className="account-menu-link" to="/login">Sign in</Link>
                    </>
                )}
            </nav>
        </div>
    );
}

export default AccountMenu;
