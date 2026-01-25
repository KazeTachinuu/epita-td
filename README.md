# epita-td

Template for EPITA TD documents.


## Dependencies

### Typst

This template requires [Typst](https://typst.app/) to compile documents.

**Installation:**
- [Typst Installation Guide](https://github.com/typst/typst#installation)
- macOS: `brew install typst`
- Windows: `winget install --id Typst.Typst`
- Linux: See [releases](https://github.com/typst/typst/releases)

### Fonts

The following fonts must be installed on your system:

| Font | Purpose | Installation |
|------|---------|--------------|
| [Inter](https://rsms.me/inter/) | Main document text | [Download](https://github.com/rsms/inter/releases) |
| [JetBrains Mono](https://www.jetbrains.com/lp/mono/) | Code blocks | [Download](https://github.com/JetBrains/JetBrainsMono/releases) |

**Quick install (macOS with Homebrew):**
```bash
brew install --cask font-inter font-jetbrains-mono
```

**Quick install (Linux):**
```bash
# Debian/Ubuntu
sudo apt install fonts-inter fonts-jetbrains-mono

# Or download manually and install to ~/.local/share/fonts/
```

### Typst Packages

These packages are automatically downloaded by Typst on first compile:

| Package | Version | Purpose |
|---------|---------|---------|
| [fontawesome](https://typst.app/universe/package/fontawesome) | 0.6.0 | Icons |
| [cetz](https://typst.app/universe/package/cetz) | 0.3.4 | Diagrams (optional) |

## Usage

Compile:
```bash
typst compile main.typ
```

Watch (auto-recompile on changes):
```bash
typst watch main.typ
```

## Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `title` | str | "Document" | Document title |
| `subtitle` | str/none | none | Optional subtitle |
| `course` | str | "EPITA" | Course or institution name |
| `term` | str/none | none | Academic term (e.g., "S7") |
| `authors` | array | () | List of author names |
| `group` | str/none | none | Group identifier |
| `date` | datetime | today | Document date |
| `logo` | content/str/none | none | Logo image or path |
| `confidentiality` | str/none | none | Confidentiality notice |
| `toc` | bool | false | Show table of contents |
| `lang` | str | "fr" | Document language code |

## Documentation

- [Typst Documentation](https://typst.app/docs/)

## Example

See [exemple/example.pdf](exemple/example.pdf)
