"""Loads the MySQL login from a local file that is never committed to Git."""
import json
from pathlib import Path

CREDENTIALS_FILE = Path(__file__).resolve().parent.parent / "utils" / "mysql_credentials.json"


def mysql_credentials():
    """Return {"host", "user", "password"} for pymysql.connect()."""
    if not CREDENTIALS_FILE.exists():
        raise FileNotFoundError(
            f"MySQL login file not found: {CREDENTIALS_FILE}\n"
            f"Copy {CREDENTIALS_FILE.stem}.example.json to {CREDENTIALS_FILE.name} "
            "in the same folder and fill in your MySQL login."
        )
    with open(CREDENTIALS_FILE, "r", encoding="utf-8") as f:
        login = json.load(f)["mysql"]
    return {key: login[key] for key in ("host", "user", "password")}
