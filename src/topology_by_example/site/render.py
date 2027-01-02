r"""Rendering of content bodies: Markdown with LaTeX mathematics and links between content files.

Mathematics in the content is TeX in ``$...$`` (inline) and ``$$...$$`` (display). Math spans
are cut out before Markdown runs (so ``_``, ``*`` and backslashes inside them are untouched) and
put back afterwards as ``<span class="math">\(...\)</span>`` and
``<span class="math math-display">\[...\]</span>`` (a span, so it may sit in a paragraph), HTML-escaped, for MathJax to typeset in the
browser. MathJax is configured to look only inside elements of class ``math``, so dollar signs or
TeX-like text anywhere else (prose, code) are never typeset. Code spans and fenced code blocks
are left alone.

Every formula is linted at build time: balanced braces, matching ``\left``/``\right`` and
``\begin``/``\end``, and it must convert without error with ``latex2mathml`` (used only as a
parser here; its output is discarded).

Links in a body are written between content files (``../sorgenfrey-plane/index.md``); they are
resolved relative to the file they occur in and rewritten to the page that shows the target. A
link to a content file that has no page, or to a file that does not exist, is an error, as is an
unterminated math span or a formula that fails the lint.
"""

from __future__ import annotations

import functools
import os
import posixpath
import re
import stat
from pathlib import Path
from typing import Any, Callable, Iterable
from xml.etree import ElementTree as ET

import markdown
from latex2mathml.converter import convert as latex_to_mathml
from markupsafe import Markup

from .. import _query


#: Convert Markdown with the Rust port of a subset of Python-Markdown where it applies (it hands
#: anything else back); ``tests/test_native_site.py`` compares the two.
NATIVE_MARKDOWN = True
#: the Rust port of :func:`extract_math`, when the extension has it
_NATIVE_EXTRACT = getattr(_query, "extract_math", None)
#: the whole of :meth:`Renderer.body` for a text of that subset (``_query.body_html``: the
#: mathematics cut out, the conversion, the links by what :meth:`Renderer._links` gives, the
#: mathematics put back), when the extension has it
_NATIVE_BODY = getattr(_query, "body_html", None)

#: Returned by a link resolver for a target this build does not list: the link becomes plain text.
EXCLUDED = object()


class SiteError(Exception):
    """A problem that makes the site build fail (broken reference, bad math, bad template)."""


_TOKEN = "@@TBXMATH{}@@"
_TOKEN_RE = re.compile(r"@@TBXMATH(\d+)@@")


def extract_math(text: str, where: str) -> tuple[str, list[tuple[str, bool]]]:
    """Replace math spans by placeholder tokens. Returns (text, [(latex, display), ...])."""
    if "$" not in text:
        return text, []  # nothing else is changed
    if NATIVE_MARKDOWN and _NATIVE_EXTRACT is not None:
        return _NATIVE_EXTRACT(text, where, SiteError)
    return _extract_math(text, where)


def _extract_math(text: str, where: str) -> tuple[str, list[tuple[str, bool]]]:
    """:func:`extract_math` in Python (the reference for the native port)."""
    out: list[str] = []
    spans: list[tuple[str, bool]] = []
    i, n = 0, len(text)
    at_line_start = True
    while i < n:
        ch = text[i]
        # fenced code block: copy through to the closing fence
        if at_line_start and text.startswith("```", i):
            end = text.find("\n```", i + 3)
            end = n if end < 0 else text.find("\n", end + 4)
            end = n if end < 0 else end
            out.append(text[i:end])
            i = end
            continue
        if ch == "`":
            run = len(text[i:]) - len(text[i:].lstrip("`"))
            fence = "`" * run
            end = text.find(fence, i + run)
            if end < 0:
                out.append(text[i:i + run])
                i += run
                continue
            out.append(text[i:end + run])
            i = end + run
            at_line_start = False
            continue
        if ch == "\\" and i + 1 < n and text[i + 1] == "$":
            out.append("$")
            i += 2
            continue
        if ch == "$":
            display = text.startswith("$$", i)
            delim = "$$" if display else "$"
            start = i + len(delim)
            end = text.find(delim, start)
            if not display:
                nl = text.find("\n\n", start)
                if end < 0 or (0 <= nl < end):
                    raise SiteError(f"{where}: unterminated $...$ math at offset {i}")
            elif end < 0:
                raise SiteError(f"{where}: unterminated $$...$$ math at offset {i}")
            latex = text[start:end].strip()
            if not latex:
                raise SiteError(f"{where}: empty math span at offset {i}")
            out.append(_TOKEN.format(len(spans)))
            spans.append((latex, display))
            i = end + len(delim)
            at_line_start = False
            continue
        out.append(ch)
        at_line_start = ch == "\n"
        i += 1
    return "".join(out), spans


_VALID_TEX: set[str] = set()
#: the native acceptor of plain formulas (None: every formula goes to the parser)
_PLAIN_TEX = getattr(_query, "plain_tex", None)


def lint_tex(latex: str, where: str) -> None:
    """Fail on obviously broken TeX: unbalanced braces or environments, or anything
    ``latex2mathml`` cannot parse."""
    if latex in _VALID_TEX:
        return
    if _PLAIN_TEX is not None and _PLAIN_TEX(latex):
        # of the small grammar the parser is known to take (``tbe_kernels::texlint``)
        _VALID_TEX.add(latex)
        return
    depth = 0
    i = 0
    while i < len(latex):
        ch = latex[i]
        if ch == "\\":
            i += 2  # skip the escaped character (\{, \}, \\, ...)
            continue
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth < 0:
                raise SiteError(f"{where}: unbalanced '}}' in math {latex!r}")
        i += 1
    if depth:
        raise SiteError(f"{where}: unbalanced '{{' in math {latex!r}")
    if len(re.findall(r"\\left(?![a-zA-Z])", latex)) != len(re.findall(r"\\right(?![a-zA-Z])", latex)):
        raise SiteError(f"{where}: unmatched \\left/\\right in math {latex!r}")
    if re.findall(r"\\begin\{([^}]*)\}", latex) != re.findall(r"\\end\{([^}]*)\}", latex)[::-1]:
        raise SiteError(f"{where}: unmatched \\begin/\\end in math {latex!r}")
    try:
        ml = latex_to_mathml(latex)
    except Exception as exc:  # latex2mathml raises a variety of exception types
        raise SiteError(f"{where}: cannot parse math {latex!r}: {exc}") from None
    if "<merror" in ml:
        raise SiteError(f"{where}: math {latex!r} does not parse")
    _VALID_TEX.add(latex)


def valid_formulas(texts: Iterable[str]) -> set[str]:
    """The formulas of ``texts`` that :func:`lint_tex` accepts. :func:`accept_formulas` of them
    spares the processes that render the pages from each parsing the same formulas; a formula
    that is not accepted is linted where it is rendered, and fails there."""
    out: set[str] = set()
    for text in texts:
        try:
            spans = extract_math(text, "")[1]
        except SiteError:
            continue
        for latex, _ in spans:
            if latex not in out:
                try:
                    lint_tex(latex, "")
                except SiteError:
                    continue
                out.add(latex)
    return out


def accept_formulas(formulas: Iterable[str]) -> None:
    """Record formulas :func:`lint_tex` has accepted (in another process)."""
    _VALID_TEX.update(formulas)


def math_html(latex: str, display: bool, where: str) -> str:
    """The HTML for one formula: TeX between MathJax's delimiters, inside a ``math`` element."""
    lint_tex(latex, where)
    tex = latex.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    if display:
        return f'<span class="math math-display">\\[{tex}\\]</span>'
    return f'<span class="math">\\({tex}\\)</span>'


_DISPLAY_P_RE = re.compile(r"<p>\s*(@@TBXMATH\d+@@)\s*</p>")


def restore_math(html: str, spans: list[tuple[str, bool]], where: str) -> str:
    def sub(m: re.Match) -> str:
        latex, display = spans[int(m.group(1))]
        return math_html(latex, display, where)

    # a display formula alone in a paragraph: drop the paragraph so the block is not inside <p>
    html = _DISPLAY_P_RE.sub(r"\1", html)
    return _TOKEN_RE.sub(sub, html)


# ----- plain text (for places that cannot hold markup: <title>, title= attributes)

_GREEK = dict(zip("alpha beta gamma delta epsilon zeta eta theta iota kappa lambda mu nu xi omicron pi rho "
                  "sigma tau upsilon phi chi psi omega".split(), "αβγδεζηθικλμνξοπρστυφχψω"))
_TEX_SYMBOLS: dict[str, str] = {
    **_GREEK,
    "varepsilon": "ε", "varphi": "φ", "vartheta": "θ", "varrho": "ϱ",
    "Gamma": "Γ", "Delta": "Δ", "Theta": "Θ", "Lambda": "Λ", "Pi": "Π", "Sigma": "Σ", "Phi": "Φ",
    "Psi": "Ψ", "Omega": "Ω", "ell": "ℓ", "ker": "ker", "max": "max",
    "aleph": "ℵ", "beth": "ℶ", "infty": "∞", "emptyset": "∅", "varnothing": "∅",
    "le": "≤", "leq": "≤", "ge": "≥", "geq": "≥", "ne": "≠", "neq": "≠", "lt": "<", "gt": ">",
    "in": "∈", "notin": "∉", "subseteq": "⊆", "subset": "⊂", "supseteq": "⊇", "setminus": "∖",
    "cup": "∪", "cap": "∩", "bigcup": "⋃", "bigcap": "⋂", "times": "×", "sqcup": "⊔", "cdot": "·",
    "vee": "∨", "bigvee": "⋁", "wedge": "∧", "bigwedge": "⋀", "oplus": "⊕", "bigoplus": "⨁",
    "cong": "≅", "simeq": "≃",
    "to": "→", "mapsto": "↦", "colon": ":", "mid": "∣", "neg": "¬", "dots": "…", "ldots": "…",
    "cdots": "⋯", "prec": "≺", "preceq": "≼", "{": "{", "}": "}", ",": " ", ";": " ", " ": " ",
    "!": "", "lbrace": "{", "rbrace": "}", "langle": "⟨", "rangle": "⟩", "|": "‖",
    "diamondsuit": "♢", "clubsuit": "♣", "square": "□", "#": "#",
}
_ALPHABETS = {
    "mathbb": {**{c: chr(0x1D538 + i) for i, c in enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZ")},
               "C": "ℂ", "H": "ℍ", "N": "ℕ", "P": "ℙ", "Q": "ℚ", "R": "ℝ", "Z": "ℤ"},
    "mathfrak": {**{c: chr(0x1D51E + i) for i, c in enumerate("abcdefghijklmnopqrstuvwxyz")},
                 **{c: chr(0x1D504 + i) for i, c in enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZ")},
                 "C": "ℭ", "H": "ℌ", "I": "ℑ", "R": "ℜ", "Z": "ℨ"},
    "mathcal": {**{c: chr(0x1D49C + i) for i, c in enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZ")},
                "B": "ℬ", "E": "ℰ", "F": "ℱ", "H": "ℋ", "I": "ℐ", "L": "ℒ", "M": "ℳ", "R": "ℛ"},
}
_PASS_THROUGH = {"mathrm", "mathsf", "text", "mathit", "mathbf", "operatorname", "overline", "left", "right", "bigl",
                 "bigr", "Bigl", "Bigr"}
_SUB = dict(zip("0123456789+-=()aehijklmnoprstuvx", "₀₁₂₃₄₅₆₇₈₉₊₋₌₍₎ₐₑₕᵢⱼₖₗₘₙₒₚᵣₛₜᵤᵥₓ"))
_SUP = dict(zip("0123456789+-=()n*", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁼⁽⁾ⁿ*"))


def _tex_group(latex: str, i: int) -> tuple[str, int]:
    """The argument starting at ``latex[i]``: a braced group (without its braces), a command or one
    character. Returns (argument, index after it)."""
    while i < len(latex) and latex[i] == " ":
        i += 1
    if i >= len(latex):
        return "", i
    if latex[i] == "{":
        depth, j = 0, i
        while j < len(latex):
            if latex[j] == "\\":
                j += 2
                continue
            depth += {"{": 1, "}": -1}.get(latex[j], 0)
            if depth == 0:
                return latex[i + 1:j], j + 1
            j += 1
        return latex[i + 1:], len(latex)
    if latex[i] == "\\":
        m = re.match(r"\\([A-Za-z]+|.)", latex[i:])
        return m.group(0), i + len(m.group(0))
    return latex[i], i + 1


_TEX_WS_RE = re.compile(r"\s+")
_TEX_TEXT_CACHE: dict[str, str] = {}
_PLAIN_TEXT_CACHE: dict[str, str] = {}


def tex_to_text(latex: str, where: str = "math") -> str:
    """A readable plain-text rendering of a short TeX formula, for places that cannot hold markup:
    ``G_\\delta`` → "Gδ", ``\\omega_1`` → "ω₁", ``2^{\\mathfrak{t}} \\le \\mathfrak{c}`` → "2^𝔱 ≤ 𝔠",
    ``X^{\\mathbb{N}}`` → "X^ℕ". Subscripts and superscripts become Unicode sub/superscript
    characters where every character has one; otherwise a subscript is written inline and a
    superscript after "^". An unknown command is an error (never a backslash in the output)."""
    cached = _TEX_TEXT_CACHE.get(latex)
    if cached is not None:
        return cached
    out: list[str] = []
    i = 0
    while i < len(latex):
        ch = latex[i]
        if ch in "_^":
            arg, i = _tex_group(latex, i + 1)
            text = tex_to_text(arg, where)
            table = _SUB if ch == "_" else _SUP
            if text and all(c in table for c in text):
                out.append("".join(table[c] for c in text))
            elif ch == "_":
                out.append(text)
            else:
                out.append("^" + (text if len(text) == 1 else f"({text})"))
            continue
        if ch == "{" or ch == "}":
            i += 1
            continue
        if ch == "\\":
            cmd, i = _tex_group(latex, i)
            name = cmd[1:]
            if name == "binom":
                top, i = _tex_group(latex, i)
                bottom, i = _tex_group(latex, i)
                out.append(f"({tex_to_text(top, where)} choose {tex_to_text(bottom, where)})")
            elif name in _ALPHABETS:
                arg, i = _tex_group(latex, i)
                out.append("".join(_ALPHABETS[name].get(c, c) for c in arg))
            elif name == "mathbin":
                arg, i = _tex_group(latex, i)
                out.extend((" ", tex_to_text(arg, where), " "))
            elif name in _PASS_THROUGH:
                if name in ("left", "right", "bigl", "bigr", "Bigl", "Bigr"):
                    continue  # the delimiter that follows is copied as itself
                arg, i = _tex_group(latex, i)
                out.append(tex_to_text(arg, where))
            elif name in _TEX_SYMBOLS:
                out.append(_TEX_SYMBOLS[name])
            else:
                raise SiteError(f"{where}: no plain-text form for \\{name} in {latex!r} (add it to render._TEX_SYMBOLS)")
            continue
        out.append(ch)
        i += 1
    res = _TEX_WS_RE.sub(" ", "".join(out)).strip()
    if len(_TEX_TEXT_CACHE) < 16384:
        _TEX_TEXT_CACHE[latex] = res
    return res


_PLAIN_EMPH_RE = re.compile(r"(?<!\w)[*_]{1,2}(?=\S)(.+?)(?<=\S)[*_]{1,2}(?!\w)")
_PLAIN_SPACE_RE = re.compile(r"[ \t]+")


def plain_text(text: str, where: str = "text") -> str:
    """A one-line string with inline TeX (a record's name) as plain text: each ``$…$`` span by
    :func:`tex_to_text`, the rest as written (Markdown emphasis markers dropped)."""
    cached = _PLAIN_TEXT_CACHE.get(text)
    if cached is not None:
        return cached
    if "$" not in text and "*" not in text and "_" not in text:
        if "\t" not in text and "  " not in text:
            res = text.strip()
        else:
            res = _PLAIN_SPACE_RE.sub(" ", text).strip()
        if len(_PLAIN_TEXT_CACHE) < 16384:
            _PLAIN_TEXT_CACHE[text] = res
        return res
    stripped, spans = extract_math(text, where)
    if "*" in stripped or "_" in stripped:
        stripped = _PLAIN_EMPH_RE.sub(r"\1", stripped)
    out = (
        _TOKEN_RE.sub(lambda m: tex_to_text(spans[int(m.group(1))][0], where), stripped)
        if spans
        else stripped
    )
    if "\t" not in out and "  " not in out:
        res = out.strip()
    else:
        res = _PLAIN_SPACE_RE.sub(" ", out).strip()
    if len(_PLAIN_TEXT_CACHE) < 16384:
        _PLAIN_TEXT_CACHE[text] = res
    return res


_ABSOLUTE_URL = re.compile(r"^[a-z][a-z0-9+.-]*:")
#: a link as the native Markdown conversion writes it (``tbe_kernels::md::LINK_OPEN``)
_NATIVE_LINK = re.compile("\x02([^\x03]+)\x03(.*?)\x02\x03", re.S)


def _escape_attr(value: str) -> str:
    """An attribute value as Python-Markdown's serializer writes it."""
    return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace('"', "&quot;")


class _LinkAndHeading(markdown.treeprocessors.Treeprocessor):
    def __init__(self, md, resolve: Callable[[str], str], shift: int):
        super().__init__(md)
        self.resolve = resolve
        self.shift = shift

    def run(self, root: ET.Element) -> None:
        for el in root.iter():
            if el.tag == "a" and "href" in el.attrib:
                target = self.resolve(el.get("href"))
                if target is EXCLUDED:
                    el.tag = "span"
                    del el.attrib["href"]
                    el.set("class", "excluded-ref")
                else:
                    el.set("href", target)
            if self.shift and re.fullmatch(r"h[1-6]", el.tag):
                el.tag = f"h{min(6, int(el.tag[1]) + self.shift)}"


class _Ext(markdown.Extension):
    def __init__(self, proc: _LinkAndHeading):
        super().__init__()
        self.proc = proc

    def extendMarkdown(self, md):  # noqa: N802 (Markdown's API)
        self.proc.md = md
        md.treeprocessors.register(self.proc, "tbx-links", 1)


_FENCED_CODE_RE = re.compile(r"(?m)^[ \t]*(`{3,}|~{3,})[^\n]*\n.*?\n[ \t]*\1[ \t]*$", re.S)
_INDENTED_CODE_RE = re.compile(r"(?m)^(?: {4}|\t)")
_INLINE_CODE_RE = re.compile(r"(`+)(?!`)(.+?)(?<!`)\1", re.S)
_INLINE_LINK_RE = re.compile(
    r"!?\[(?:[^\[\]]|\[[^\[\]]*\])*\]\(\s*(?:<([^>\n]+)>|([^)\s]+))(?:\s+(?:\"[^\"]*\"|'[^']*'))?\s*\)"
)
_URL_SCHEME_RE = re.compile(r"^[a-z][a-z0-9+.-]*:")


@functools.lru_cache(maxsize=None)
def _resolved_directory(directory: str) -> Path:
    parent, name = os.path.split(directory)
    if parent and parent != directory and name and name not in (".", ".."):
        try:
            if not stat.S_ISLNK(os.lstat(directory).st_mode):
                return _resolved_directory(parent) / name
        except OSError:
            pass
    return Path(directory).resolve()


@functools.lru_cache(maxsize=None)
def _plain_files(directory: str) -> frozenset[str]:
    """The names in ``directory`` that are not symbolic links (one reading of the directory, for
    all its files)."""
    try:
        with os.scandir(directory) as entries:
            return frozenset([e.name for e in entries if not e.is_symlink()])
    except OSError:
        return frozenset()


def _resolved_parent(path: Path) -> Path:
    """``path.resolve().parent``. A build asks it of every body with a link, tens of thousands
    of files in a few hundred directories: where the file is not itself a symbolic link, its
    directory is resolved (once) instead."""
    directory, name = os.path.split(path)
    if name in _plain_files(directory):
        return _resolved_directory(directory)
    try:
        if not stat.S_ISLNK(os.lstat(path).st_mode):
            return _resolved_directory(str(path.parent))
    except OSError:
        pass
    return path.resolve().parent


class Renderer:
    """Renders content bodies for pages.

    ``content_url(content_relative_path, fragment)`` maps a content file to its page path
    (relative to the site root) or returns None if it has no page; ``source_url(repo_relative
    path)`` gives the link for a repository file that is not content.
    """

    def __init__(self, content_root: Path, repo_root: Path,
                 content_url: Callable[[str], str | None], source_url: Callable[[str, str], str],
                 *, symlink_free_root: Path | None = None):
        self.content_root = content_root.resolve()
        self.repo_root = repo_root.resolve()
        self.content_url = content_url
        self.source_url = source_url
        self._symlink_free_root = symlink_free_root
        self._raw_content_prefix = (
            str(content_root).rstrip("/") + "/" if symlink_free_root is not None else ""
        )
        self._resolved_content_prefix = (
            str(self.content_root).rstrip("/") + "/" if symlink_free_root is not None else ""
        )
        self._link_proc = _LinkAndHeading(None, lambda h: h, 0)
        self._md_body = markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists", _Ext(self._link_proc)])
        self._md_plain = markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists"])
        self._md_inline = markdown.Markdown()

    def _base(self, source_file: Path, where: str) -> Path:
        """The directory the links of a body of ``source_file`` (``where``, as text) start from."""
        bases = self.__dict__.setdefault("_bases", {})
        base = bases.get(where)
        if base is None:
            sfr = self.__dict__.get("_symlink_free_root")
            if sfr is not None:
                s = str(source_file)
                if ".." not in s:
                    if s.startswith(self._resolved_content_prefix):
                        base = bases[where] = source_file.parent
                        return base
                    if s.startswith(self._raw_content_prefix):
                        rel = s[len(self._raw_content_prefix):]
                        slash = rel.rfind("/")
                        base = bases[where] = (
                            self.content_root / rel[:slash] if slash >= 0 else self.content_root
                        )
                        return base
            base = bases[where] = _resolved_parent(source_file)
        return base

    def _links(self, source_file: Path, root: str, where: str) -> tuple[Any, ...]:
        """For the native conversion of a body (``_query.body_html``): the links already resolved
        for bodies of this file's directory on pages at depth ``root``, each target as written to
        the start of its ``<a>`` tag, and a function that resolves another as :meth:`_resolver`
        does (and adds it to them), giving None for a target this build does not list. Such a
        target is asked again by each body, which records it; any other resolves the same for
        every body of the directory."""
        base = self._base(source_file, where)
        cur_where = self.__dict__.get("_cur_where")
        if cur_where is None:
            cur_where = self.__dict__["_cur_where"] = [where]
        else:
            cur_where[0] = where
        links_cache = self.__dict__.setdefault("_links_tuples", {})
        cached = links_cache.get((base, root))
        if cached is not None:
            return cached
        known = self.__dict__.setdefault("_link_starts", {}).setdefault((base, root), {})
        # ... and those resolved for any body on pages at this depth, by the content file they
        # lead to (its path below the content root): the native conversion works out where a
        # link of another directory leads and finds it here
        pages = self.__dict__.setdefault("_page_starts", {}).setdefault(root, {})
        targets = self.__dict__.setdefault("_targets", {}).setdefault(base, {})
        content_root = str(self.content_root)
        inside = self.__dict__.get("_inside")
        if inside is None:
            inside = self.__dict__["_inside"] = content_root.rstrip("/") + "/"
        base_str = str(base)

        def start(href: str) -> str | None:
            resolve = self._resolver(source_file, root, cur_where[0])
            target = resolve(href)
            if target is EXCLUDED:
                return None
            out = f'<a href="{_escape_attr(target)}">'
            if "@@TBXMATH" not in href:  # (a formula's token means another formula in another body)
                known[href] = out
                if "#" not in href:
                    hit = targets.get(href)
                    if hit is not None and hit[1] is not None and hit[0] is None:
                        pages[hit[1]] = out
            return out

        tup = (known, start, base_str, inside, pages)
        links_cache[(base, root)] = tup
        return tup

    def _resolver(self, source_file: Path, root: str, where: str) -> Callable[[str], str]:
        base = self._base(source_file, where)
        # where a link's path leads from this directory (the file and, if it is content, its
        # path relative to the content root): the same for every body of the directory
        targets = self.__dict__.setdefault("_targets", {}).setdefault(base, {})
        content_root = str(self.content_root)
        inside = content_root.rstrip("/") + "/"

        def resolve(href: str) -> str:
            if _ABSOLUTE_URL.match(href) or href.startswith("//"):
                return href  # absolute URL
            if href.startswith("#"):
                raise SiteError(f"{where}: in-page link {href!r} has no target in the generated page")
            path, _, frag = href.partition("#")
            hit = targets.get(path)
            if hit is None:
                # (the path below the content root, as ``Path.relative_to`` gives it, on text)
                name = posixpath.normpath(posixpath.join(str(base), path))
                if name.startswith(inside) and not name.startswith("//"):
                    hit = targets[path] = (None, name[len(inside):])
                else:
                    target = Path(name)
                    try:
                        rel = target.relative_to(self.content_root).as_posix()
                    except ValueError:
                        rel = None
                    hit = targets[path] = (target, rel)
            target, rel = hit
            if rel is not None:
                page = self.content_url(rel)
                if page is EXCLUDED:
                    return EXCLUDED
                if page is None:
                    raise SiteError(f"{where}: link {href!r} points to {rel}, which has no page")
                if frag:
                    raise SiteError(f"{where}: link {href!r}: fragments into content pages are not supported")
                return root + page
            if not target.exists():
                raise SiteError(f"{where}: link {href!r} points to a file that does not exist")
            try:
                repo_rel = target.relative_to(self.repo_root).as_posix()
            except ValueError:
                raise SiteError(f"{where}: link {href!r} points outside the repository") from None
            return self.source_url(repo_rel, root) + (f"#{frag}" if frag else "")

        return resolve

    def body(self, text: str, source_file: Path, root: str, shift: int = 0) -> Markup:
        """Render a Markdown body from ``source_file`` for a page at depth ``root`` ("" or "../")."""
        where = str(source_file)
        if NATIVE_MARKDOWN and _NATIVE_BODY is not None:
            done = _NATIVE_BODY(text, where, shift, _VALID_TEX, self._links, source_file, root, SiteError)
            if done is not None:
                html, spans = done
                return Markup(html if spans is None else restore_math(html, spans, where))
        stripped, spans = extract_math(text, where)
        html = _query.markdown_links(stripped, shift) if NATIVE_MARKDOWN and _NATIVE_BODY is None else None
        if html is None:
            self._link_proc.resolve = self._resolver(source_file, root, where)
            self._link_proc.shift = shift
            self._md_body.reset()
            html = self._md_body.convert(stripped)
        elif "\x02" in html:
            # the native conversion leaves each link's target to be resolved, as the tree
            # processor does for Python-Markdown, in the order of the text
            resolve = self._resolver(source_file, root, where)

            def link(m: re.Match) -> str:
                target = resolve(m.group(1))
                if target is EXCLUDED:
                    return f'<span class="excluded-ref">{m.group(2)}</span>'
                return f'<a href="{_escape_attr(target)}">{m.group(2)}</a>'

            html = _NATIVE_LINK.sub(link, html)
        return Markup(restore_math(html, spans, where))

    def content_links(self, text: str, source_file: Path) -> list[str]:
        """The content files a Markdown body links to, as paths relative to the content root, in
        order and without repetition: the links :meth:`body` resolves through ``content_url``
        (the same parse, so links in code or mathematics are not counted)."""
        if "](" not in text and "]:" not in text:
            return []
        where = str(source_file)
        base = _resolved_parent(source_file)
        root = Path(self.content_root)

        def relative(href: str) -> str | None:
            """The link's target relative to the content root; ``None`` for one outside it."""
            target = Path(posixpath.normpath(str(base / href.partition("#")[0])))
            try:
                return target.relative_to(root).as_posix()
            except ValueError:
                return None

        if os.name == "posix" and root.is_absolute():
            # (the same on plain strings: a body has many links, and the site tens of thousands)
            base_s, root_s = str(base), posixpath.normpath(str(root))
            inside = root_s.rstrip("/") + "/"

            def relative(href: str) -> str | None:  # noqa: F811
                path = href.partition("#")[0]
                target = posixpath.normpath(path if path.startswith("/") else f"{base_s}/{path}")
                if target.startswith("//"):
                    target = "/" + target.lstrip("/")
                if target == root_s:
                    return "."
                return target[len(inside):] if target.startswith(inside) else None

        stripped, _ = extract_math(text, where)
        # Fast path when no reference links, backslash-escaped brackets, or indented code blocks
        # are present; matches Python-Markdown's link extraction identically without running the
        # full block/inline HTML pipeline.
        if "]:" not in stripped and "\\[" not in stripped and "\\]" not in stripped and not _INDENTED_CODE_RE.search(stripped):
            cleaned = _FENCED_CODE_RE.sub("", stripped)
            cleaned = _INLINE_CODE_RE.sub("", cleaned)
            out: list[str] = []
            for m in _INLINE_LINK_RE.finditer(cleaned):
                href = m.group(1) or m.group(2)
                if not (_URL_SCHEME_RE.match(href) or href.startswith(("//", "#"))):
                    rel = relative(href)
                    if rel is not None and rel not in out:
                        out.append(rel)
            return out
        out = []

        def collect(href: str) -> str:
            if not (_URL_SCHEME_RE.match(href) or href.startswith(("//", "#"))):
                rel = relative(href)
                if rel is not None and rel not in out:
                    out.append(rel)
            return href

        self._link_proc.resolve = collect
        self._link_proc.shift = 0
        self._md_body.reset()
        self._md_body.convert(stripped)
        return out

    def markdown(self, text: str, where: str) -> Markup:
        """Render Markdown that is not a content body (a Lean docstring): mathematics typeset,
        links left as written."""
        stripped, spans = extract_math(text, where)
        html = _query.markdown(stripped) if NATIVE_MARKDOWN else None
        if html is None:
            self._md_plain.reset()
            html = self._md_plain.convert(stripped)
        return Markup(restore_math(html, spans, where))

    _PLAIN_INLINE = re.compile(
        r"^(?![0-9]+[.)])[A-Za-z0-9\u00a1-\u1fff\u2010-\u2027\u2030-\u2fff\u3001-\ufffd]"
        r"[A-Za-z0-9\u00a1-\u1fff\u2010-\u2027\u2030-\u2fff\u3001-\ufffd ,.;:()/+'-]*\Z"
    )

    def inline(self, text: str, where: str) -> Markup:
        """Render a one-line string (a name) with math; no block elements, no links. Memoised by
        the text (``where`` only names the string in an error, which the first rendering raises):
        a large site renders the same names tens of thousands of times."""
        cache = self.__dict__.setdefault("_inline_cache", {})
        hit = cache.get(text)
        if hit is not None:
            return hit
        if not text:
            out = cache[text] = Markup("")
            return out
        if not text.endswith(" ") and self._PLAIN_INLINE.match(text) is not None:
            out = cache[text] = Markup(text)
            return out
        stripped, spans = extract_math(text, where)
        html = _query.markdown(stripped) if NATIVE_MARKDOWN else None
        if html is None:
            self._md_inline.reset()
            html = self._md_inline.convert(stripped)
        html = html.strip()
        if html.startswith("<p>") and html.endswith("</p>"):
            html = html[3:-4]
        out = cache[text] = Markup(restore_math(html, spans, where))
        return out


# ----- informal notation (the open-problems catalogue)
#
# The catalogue's text (titles, statements, assumptions, notes) is plain text with informal TeX-like
# notation and no math delimiters: ``∏_{i ∈ I} X_i``, ``2^{aleph_0}``, ``C_p(X)``, ``omega_1``,
# ``e(X^2) <= aleph_0``, sometimes inside backticks (``\`2^{ℵ₀} = 2^{ℵ₁}\```). It is rendered
# here, not by MathJax: subscripts and superscripts become ``<sub>``/``<sup>``, spelled-out Greek
# letters and a few ASCII operators become their symbols, and backticks are dropped. Text that does
# use ``$...$`` is typeset by MathJax like the content bodies. URLs, dotted (Lean) names and
# snake_case identifiers are copied through unchanged.

_NOTATION_WORDS: dict[str, str] = {
    **{k: v for k, v in _GREEK.items() if k != "omicron"},
    "Gamma": "Γ", "Delta": "Δ", "Theta": "Θ", "Lambda": "Λ", "Xi": "Ξ", "Pi": "Π", "Sigma": "Σ",
    "Upsilon": "Υ", "Phi": "Φ", "Psi": "Ψ", "Omega": "Ω",
    "aleph": "ℵ", "beth": "ℶ", "infinity": "∞", "infty": "∞",
}
_NOTATION_OPS = (("|->", "↦"), ("<=", "≤"), (">=", "≥"), ("->", "→"), ("=>", "⇒"), ("!=", "≠"))
_NOTATION_SINGLE = set("*+•∞#∘′'")
#: copied through untouched: URLs, dotted names (``TopologyByExample.Foo.bar_baz``), and
#: snake_case identifiers of lower-case words none of which is a notation word
_NOTATION_PROTECT = re.compile(
    r"https?://\S+|[A-Za-z]\w*(?:\.[A-Za-z_]\w*)+\b|(?<![^\W_])[a-z][a-z0-9]*(?:_[a-z][a-z0-9]*)+(?![^\W_])")
_NOTATION_WORD = re.compile(r"[A-Za-z]+")
_NOTATION_ARG_WORD = re.compile(r"[-+−]?[^\W_]+")
_NOTATION_ESC_CH = {"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;"}


def _protected(token: str) -> bool:
    if token.startswith(("http://", "https://")):
        return True
    if "." in token:
        return "_" in token or token.count(".") >= 2
    parts = token.split("_")
    return all(len(p) >= 2 and p not in _NOTATION_WORDS for p in parts)


def _notation_arg(s: str, i: int) -> tuple[str, int] | None:
    """The argument of a ``_`` or ``^`` whose argument starts at ``s[i]``: a braced group (without
    its braces), a parenthesised or ``|…|`` group (with them), a run of letters and digits (with an
    optional sign), or one symbol such as ``*``. ``None`` if there is none."""
    if i >= len(s):
        return None
    ch = s[i]
    if ch == "{" or ch == "(":
        close = "}" if ch == "{" else ")"
        depth = 0
        for j in range(i, len(s)):
            c = s[j]
            if c == ch:
                depth += 1
            elif c == close:
                depth -= 1
                if depth == 0:
                    return (s[i + 1:j] if ch == "{" else s[i:j + 1]), j + 1
        return None
    if ch == "|":
        j = s.find("|", i + 1)
        return (s[i:j + 1], j + 1) if j > i + 1 and " " not in s[i:j] else None
    m = _NOTATION_ARG_WORD.match(s, i)
    if m is not None:
        return m.group(0), m.end()
    if ch in _NOTATION_SINGLE:
        return ch, i + 1
    return None


_NOTATION_OPS_BY_CH: dict[str, tuple[tuple[str, str], ...]] = {}
for _op in _NOTATION_OPS:
    _NOTATION_OPS_BY_CH.setdefault(_op[0][0], ())
    _NOTATION_OPS_BY_CH[_op[0][0]] += (_op,)


def _esc_html_str(t: str) -> str:
    if "&" in t:
        t = t.replace("&", "&amp;")
    if "<" in t:
        t = t.replace("<", "&lt;")
    if ">" in t:
        t = t.replace(">", "&gt;")
    if '"' in t:
        t = t.replace('"', "&quot;")
    return t


def _notation(s: str, html: bool) -> str:
    out: list[str] = []
    out_append = out.append
    i, n = 0, len(s)
    ops_by_ch = _NOTATION_OPS_BY_CH
    words = _NOTATION_WORDS
    protect_match = _NOTATION_PROTECT.match
    word_match = _NOTATION_WORD.match
    esc_ch = _NOTATION_ESC_CH.get
    while i < n:
        ch = s[i]
        prev = s[i - 1] if i else " "
        if ch == "`":
            j = s.find("`", i + 1)
            if j > i + 1:
                out_append(_notation(s[i + 1:j], html))
                i = j + 1
                continue
        if (ch == "_" or ch == "^") and not prev.isspace():
            arg = _notation_arg(s, i + 1)
            if arg is not None:
                inner = _notation(arg[0], html)
                if html:
                    tag = "sub" if ch == "_" else "sup"
                    out_append(f"<{tag}>{inner}</{tag}>")
                else:
                    table = _SUB if ch == "_" else _SUP
                    if inner and all(c in table for c in inner):
                        out_append("".join(table[c] for c in inner))
                    elif ch == "_" and (len(inner) == 1 or inner.isalnum()):
                        out_append(inner)
                    elif ch == "_":
                        out_append(f"_({inner})")
                    elif len(inner) == 1 or (inner[0] + inner[-1]) in ("()", "||"):
                        out_append("^" + inner)
                    else:
                        out_append(f"^({inner})")
                i = arg[1]
                continue
        if ("A" <= ch <= "Z" or "a" <= ch <= "z") and not (prev.isalnum() or prev == "_" or prev == "."):
            m = protect_match(s, i)
            if m is not None and _protected(m.group(0)):
                tok = m.group(0)
                out_append(_esc_html_str(tok) if html else tok)
                i = m.end()
                continue
        cands = ops_by_ch.get(ch)
        if cands is not None:
            matched_op = None
            for o in cands:
                if s.startswith(o[0], i):
                    matched_op = o
                    break
            if matched_op is not None:
                out_append(matched_op[1])
                i += len(matched_op[0])
                continue
        if ("A" <= ch <= "Z" or "a" <= ch <= "z") and not prev.isalnum():
            m = word_match(s, i)
            if m is not None:
                word = m.group(0)
                end = m.end()
                nxt = s[end] if end < n else " "
                out_append(words[word] if word in words and not nxt.isalnum() else word)
                i = end
                continue
        out_append(esc_ch(ch, ch) if html else ch)
        i += 1
    return "".join(out)


class _NotationClasses(dict):
    """For ``str.translate``: each character to one whose code says what the native renderer needs
    to know of it (bit 0: ``isalnum``; bit 2: ``isspace``), so that it need not know Unicode."""

    def __missing__(self, code: int) -> int:
        ch = chr(code)
        cls = self[code] = 64 + ch.isalnum() + 4 * ch.isspace()
        return cls


_NOTATION_CLASSES = _NotationClasses()
_NATIVE_NOTATION = _query.Notation(_NOTATION_WORDS) if hasattr(_query, "Notation") else None


def _notation_html(text: str) -> str:
    if _NATIVE_NOTATION is None:
        return _notation(text, html=True)
    return _NATIVE_NOTATION.html(text, text.translate(_NOTATION_CLASSES))


def notation_html(text: str, where: str = "text") -> Markup:
    """HTML for a catalogue string (see above); ``$...$`` spans are typeset by MathJax."""
    stripped, spans = extract_math(text, where) if "$" in text else (text, [])
    html = _notation_html(stripped)
    return Markup(restore_math(html, spans, where) if spans else html)


def notation_text(text: str, where: str = "text") -> str:
    """The same as plain text (Unicode sub/superscripts where they exist), for ``<title>``, the
    search index and other places that cannot hold markup."""
    hit = _NOTATION_TEXTS.get(text)
    if hit is not None:
        return hit
    if _NATIVE_NOTATION_TEXT is not None and "$" not in text:
        out = _NATIVE_NOTATION_TEXT.text(text)
        if out is not None:  # (None: one the reference raises for)
            _NOTATION_TEXTS[text] = out
            return out
    return _notation_text(text, where)


def _notation_text(text: str, where: str = "text") -> str:
    """:func:`notation_text` in Python (the reference for the native port, and what renders a
    text with mathematics)."""
    stripped, spans = extract_math(text, where) if "$" in text else (text, [])
    out = _notation(stripped, html=False)
    if spans:
        out = _TOKEN_RE.sub(lambda m: tex_to_text(spans[int(m.group(1))][0], where), out)
    out = _NOTATION_TEXTS[text] = re.sub(r"[ \t]+", " ", out).strip()
    return out


#: the native form of :func:`notation_text` (``tbe_site::notation::notation_text``), when the
#: extension has it; ``tests/test_native_site.py`` compares it with :func:`_notation_text`
_NATIVE_NOTATION_TEXT = (_query.NotationText(_NOTATION_WORDS, list(_NOTATION_OPS), "".join(sorted(_NOTATION_SINGLE)),
                                             _SUB, _SUP) if hasattr(_query, "NotationText") else None)

#: :func:`notation_text` of each string asked for (``where`` only names the string in an error,
#: which the first rendering raises): a problem's title is asked for on several pages
_NOTATION_TEXTS: dict[str, str] = {}
