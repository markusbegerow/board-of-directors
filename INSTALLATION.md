# Installation Guide (Windows / macOS / Linux)

This guide explains how to set up Board of Directors
with Claude Code, Codex CLI or OpenCode.

## Prerequisites

- Access to Claude Code, Codex CLI or OpenCode.
- Git (optional, for cloning the repository).
- Access to a compatible AI model through your chosen tool.

## 1. Installation Packages

Prebuilt packages are available on the
[GitHub Releases page](https://github.com/markusbegerow/board-of-directors/releases).

| Platform | Package |
| --- | --- |
| Windows (x64) | `.msi` |
| macOS | `.pkg` |
| Linux | `.tar.gz` or `.zip` |
| All platforms | `.zip` |

### Windows

1. Download the MSI installer.
2. Run the installer.
3. Locate the installed project files.

Default installation directory:

`C:\Program Files\Board of Directors`

### macOS

1. Download the PKG installer.
2. Run the installer.
3. Locate the installed project files.

Default installation directory:

`/Library/Application Support/Board of Directors`

### Linux and Portable Installation

1. Download the ZIP or TAR.GZ archive.
2. Extract it into a directory of your choice.

### Important

Copy the installed project files, including hidden configuration
directories, into your own writable workspace before using them.

The installers provide the Board of Directors project files,
agents, skills, references and documentation.

They do not install AI models, AI coding tools or API credentials,
and do not modify global agent configurations.

## 2. Alternative: Clone the Repository

Board of Directors can also be used directly from its source code.
No additional plugin or marketplace installation is required.

Open PowerShell or Terminal and run:

    git clone https://github.com/markusbegerow/board-of-directors.git
    cd board-of-directors

Alternatively, select "Code" → "Download ZIP" on the GitHub
repository page and extract the archive.

## 3. Open Your Workspace

Open Claude Code, Codex CLI or OpenCode using the project
folder as your working directory.

### Claude Code

- Reads `CLAUDE.md`, which imports `AGENTS.md`.
- Discovers agents in `.claude/agents/`.
- Discovers skills in `.claude/skills/`.

### Codex CLI

- Reads `AGENTS.md`.
- Discovers project skills in `.agents/skills/`.

### OpenCode

- Reads `AGENTS.md`.
- Discovers skills in `.claude/skills/` and `.agents/skills/`.
- Discovers subagents in `.opencode/agent/`.
- Discovers commands in `.opencode/command/`.

## 4. First Test

1. Follow [QUICKSTART.md](QUICKSTART.md).
2. Run a simple decision question:

   "Use the Board of Directors orchestrator.
   Decision question: Should we build or buy our data infrastructure?"

   Alternatively, use `/board [question]` in Claude Code or OpenCode.

3. Check that the output includes:

   - The archetype disclaimer at the top.
   - A list of the selected directors and why they were chosen.
   - Individual director votes (thesis, argument, risk, next step).
   - A conflict matrix.
   - A synthesised decision proposal with a labelled recommendation
     (Act Now / Pilot / Investigate Further / Discard).

## 5. Package Verification

SHA-256 checksums are provided with each release
in `SHA256SUMS.txt`.

The Windows and macOS installers are currently unsigned.
The macOS installer is not notarized.

Verify the origin and checksum of downloaded packages
before installing them.

## 6. Common Issues

- **Context not active:** Check that the working directory contains
  `CLAUDE.md` and `AGENTS.md` at its root.
- **Skill not found:** Use the exact skill name listed in `SKILLS.md`.
  Names are kebab-case and lowercase.
- **Agent not loading (Claude Code):** Confirm that
  `.claude/agents/<name>.md` exists and its YAML frontmatter is valid.
  Run `python scripts/validate_yaml_frontmatter.py`.
- **Agent not loading (OpenCode):** Confirm that
  `.opencode/agent/<name>.md` exists.
- **Codex CLI / OpenCode not finding a skill:** Check the corresponding
  `.agents/skills/` or `.claude/skills/` directory.
- **Files out of sync:** Agents, skills and commands are manually
  maintained across the supported platforms.
  See [CONTRIBUTING.md](CONTRIBUTING.md).
- **Permission denied:** Copy the installed project into a writable
  workspace instead of editing files in the system installation
  directory.

## 7. License

Board of Directors is open-source software released under
the [MIT License](LICENSE).

Copyright (c) 2026 Markus Begerow.

Third-party components and materials remain subject to
their respective licenses.

See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## 8. Support

For questions, bug reports or feature requests, please open
an issue on GitHub:

https://github.com/markusbegerow/board-of-directors/issues
