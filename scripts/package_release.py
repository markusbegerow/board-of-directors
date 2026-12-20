"""Build distributable Board of Directors release archives."""

import re
import subprocess
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"

version = (ROOT / "VERSION").read_text(
    encoding="utf-8"
).strip()

if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    raise SystemExit(f"Invalid version: {version}")

DIST.mkdir(exist_ok=True)

PACKAGE_NAME = f"board-of-directors-{version}"

PACKAGE_PATHS = [
    ".agents",
    ".claude",
    ".opencode",
    "assets",
    "references",
    "scripts",
    "AGENTS.md",
    "CLAUDE.md",
    "CHANGELOG.md",
    "CODE_OF_CONDUCT.md",
    "CONTRIBUTING.md",
    "EVAL_RESULTS.md",
    "INSTALLATION.md",
    "QUICKSTART.md",
    "SKILLS.md",
    "README.md",
    "LICENSE",
    "THIRD_PARTY_NOTICES.md",
    "requirements.txt",
    "VERSION",
]

for entry in PACKAGE_PATHS:
    if not (ROOT / entry).exists():
        raise SystemExit(f"Required package entry missing: {entry}")

for archive_format, extension in [
    ("zip", "zip"),
    ("tar.gz", "tar.gz"),
]:
    output = DIST / f"{PACKAGE_NAME}.{extension}"

    subprocess.run(
        [
            "git",
            "archive",
            f"--format={archive_format}",
            "--prefix=board-of-directors/",
            f"--output={output}",
            "HEAD",
            "--",
            *PACKAGE_PATHS,
        ],
        cwd=ROOT,
        check=True,
    )

    print(f"Created: {output}")

zip_path = DIST / f"{PACKAGE_NAME}.zip"

with zipfile.ZipFile(zip_path) as archive:
    entries = set(archive.namelist())

    required = [
        "board-of-directors/LICENSE",
        "board-of-directors/THIRD_PARTY_NOTICES.md",
        "board-of-directors/VERSION",
        "board-of-directors/AGENTS.md",
    ]

    for entry in required:
        if entry not in entries:
            raise SystemExit(f"Archive entry missing: {entry}")

    archived_version = archive.read(
        "board-of-directors/VERSION"
    ).decode("utf-8").strip()

    if archived_version != version:
        raise SystemExit("Committed version does not match VERSION")

print(f"Packaging completed successfully: {version}")
