# epita-td

Typst template for EPITA TD documents: title page, auto-numbered questions, and colored semantic boxes.

<p align="center">
  <a href="example/example.pdf"><img src="thumbnail.png" alt="Title page" width="45%"></a>
  <a href="example/example.pdf"><img src="images/preview.png" alt="Question and answer boxes" width="45%"></a>
</p>

Full rendering: [example/example.pdf](example/example.pdf)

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
| [Font Awesome Free](https://fontawesome.com/download) | Box icons (tested with version 7) | [Download](https://fontawesome.com/download) |

**Quick install (macOS with Homebrew):**
```bash
brew install --cask font-inter font-jetbrains-mono
```

**Quick install (Linux):**
```bash
# Debian/Ubuntu
sudo apt install fonts-inter fonts-jetbrains-mono

# Arch
sudo pacman -S inter-font ttf-jetbrains-mono otf-font-awesome

# Or download manually and install to ~/.local/share/fonts/
```

### Typst Packages

These packages are automatically downloaded by Typst on first compile:

| Package | Version | Purpose |
|---------|---------|---------|
| [fontawesome](https://typst.app/universe/package/fontawesome) | 0.6.2 | Icons |
| [cetz](https://typst.app/universe/package/cetz) | 0.5.3 | Diagrams (only used by the example) |

## Usage

`main.typ` is the example document. Edit it, or start your own file (`template/main.typ` is the starter used by `typst init` once the package is on Typst Universe):

```typst
#import "src/lib.typ": *

#show: td.with(
  title: "Mon TD",
  subtitle: "TD 1",
  authors: ("Prénom Nom",),
  toc: true,
)

= Exercices

#question[Qu'est-ce que Typst ?]
#response[Un système de composition de documents.]
```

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
| `lang` | str | "fr" | Document language; box titles and labels switch for "fr" and "en" |
| `header-left` | auto/str/content | course | Left side of the page header |
| `header-right` | auto/str/content | date | Right side of the page header |
| `date-fmt` | str | "[day]/[month]/[year]" | Typst datetime format string |
| `titlepage-labels` | auto/dictionary | French labels | Override `authors`, `group`, `date` labels |

## Boxes

| Box | French alias | Purpose |
|-----|--------------|---------|
| `question` | `que` | Auto-numbered question |
| `question-num(n)` | | Question with an explicit number |
| `response` | `res`, `reponse` | Answer |
| `response-inline` | | Answer without title bar |
| `cmd` | `commande` | Terminal command or code |
| `result` | `resultat` | Expected output |
| `important` | | Critical warning |
| `tip` | `astuce` | Hint |
| `info` | | Supplementary information |
| `requirement` | `prerequis` | Prerequisites |
| `scope` | `perimetre` | What is covered |
| `example` | `exemple` | Demonstration |
| `custom-box` | | Any title, icon and color |
| `colorbox` | | Colored box without header |

Every titled box accepts `title`, `icon`, `color` and `breakable`. `question` also accepts `format` (for example `"Q{num}"`), and `#reset-questions(n)` restarts the counter. Defaults live in `src/config.typ` and `src/colors.typ`.

## Documentation

- [Typst Documentation](https://typst.app/docs/)
