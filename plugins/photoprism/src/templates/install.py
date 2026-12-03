"""Insert the Hub phone scripts into the PhotoPrism index template."""
from pathlib import Path

ROOT = Path("/opt/photoprism/assets/templates/index.gohtml")
HERE = Path(__file__).resolve().parent


def insert(text: str, marker: str, snippet: str, needle: str) -> str:
    if marker in text:
        return text
    if needle not in text:
        raise SystemExit(f"missing {needle} in index.gohtml")
    return text.replace(needle, snippet.strip() + "\n" + needle, 1)


def main() -> None:
    text = ROOT.read_text()
    text = insert(text, "homelab-count-headers", (HERE / "count-headers.html").read_text(), "</head>")
    text = insert(text, "homelab-name-people", (HERE / "name-people.html").read_text(), "</body>")
    ROOT.write_text(text)
    ROOT.chmod(0o644)


if __name__ == "__main__":
    main()
