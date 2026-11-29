"""Rendering of content bodies: Markdown with LaTeX mathematics and links between content files.

Mathematics (``$...$`` inline, ``$$...$$`` display) is converted at build time to MathML with
``latex2mathml``, so pages need no JavaScript, fonts or CDN to show it. Math spans are cut out
before Markdown runs (so ``_`` and ``*`` inside them are not read as emphasis) and put back
afterwards. Code spans and fenced code blocks are left alone.

Links in a body are written between content files (``../sorgenfrey-plane/index.md``); they are
resolved relative to the file they occur in and rewritten to the page that shows the target. A
link to a content file that has no page, or to a file that does not exist, is an error, as is an
unterminated math span or a formula ``latex2mathml`` cannot convert.
"""

from __future__ import annotations

import posixpath
import re
from pathlib import Path
from typing import Callable
from xml.etree import ElementTree as ET

import markdown
from latex2mathml.converter import convert as latex_to_mathml
from markupsafe import Markup


class SiteError(Exception):
    """A problem that makes the site build fail (broken reference, bad math, bad template)."""


_TOKEN = "@@TBXMATH{}@@"
_TOKEN_RE = re.compile(r"@@TBXMATH(\d+)@@")


def extract_math(text: str, where: str) -> tuple[str, list[tuple[str, bool]]]:
    """Replace math spans by placeholder tokens. Returns (text, [(latex, display), ...])."""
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


def math_html(latex: str, display: bool, where: str) -> str:
    try:
        ml = latex_to_mathml(latex, display="block" if display else "inline")
    except Exception as exc:  # latex2mathml raises a variety of exception types
        raise SiteError(f"{where}: cannot render math {latex!r}: {exc}") from None
    if "<merror" in ml:
        raise SiteError(f"{where}: math {latex!r} renders with an error")
    # latex2mathml reads ":" as an identifier; as a relation it gets the right spacing
    ml = ml.replace("<mi>:</mi>", '<mo>:</mo>')
    # the alttext gives screen readers and copy-paste the source
    alt = latex.replace("&", "&amp;").replace('"', "&quot;").replace("<", "&lt;")
    return ml.replace("<math ", f'<math alttext="{alt}" ', 1)


def restore_math(html: str, spans: list[tuple[str, bool]], where: str) -> str:
    def sub(m: re.Match) -> str:
        latex, display = spans[int(m.group(1))]
        return math_html(latex, display, where)

    out = _TOKEN_RE.sub(sub, html)
    # a display formula alone in a paragraph: drop the paragraph so the block is not inside <p>
    out = re.sub(r"<p>\s*(<math [^>]*display=\"block\".*?</math>)\s*</p>", r"\1", out, flags=re.S)
    return out


class _LinkAndHeading(markdown.treeprocessors.Treeprocessor):
    def __init__(self, md, resolve: Callable[[str], str], shift: int):
        super().__init__(md)
        self.resolve = resolve
        self.shift = shift

    def run(self, root: ET.Element) -> None:
        for el in root.iter():
            if el.tag == "a" and "href" in el.attrib:
                el.set("href", self.resolve(el.get("href")))
            if self.shift and re.fullmatch(r"h[1-6]", el.tag):
                el.tag = f"h{min(6, int(el.tag[1]) + self.shift)}"


class _Ext(markdown.Extension):
    def __init__(self, resolve, shift):
        super().__init__()
        self.resolve, self.shift = resolve, shift

    def extendMarkdown(self, md):  # noqa: N802 (Markdown's API)
        md.treeprocessors.register(_LinkAndHeading(md, self.resolve, self.shift), "tbx-links", 1)


class Renderer:
    """Renders content bodies for pages.

    ``content_url(content_relative_path, fragment)`` maps a content file to its page path
    (relative to the site root) or returns None if it has no page; ``source_url(repo_relative
    path)`` gives the link for a repository file that is not content.
    """

    def __init__(self, content_root: Path, repo_root: Path,
                 content_url: Callable[[str], str | None], source_url: Callable[[str, str], str]):
        self.content_root = content_root.resolve()
        self.repo_root = repo_root.resolve()
        self.content_url = content_url
        self.source_url = source_url

    def _resolver(self, source_file: Path, root: str, where: str) -> Callable[[str], str]:
        base = source_file.resolve().parent

        def resolve(href: str) -> str:
            if re.match(r"^[a-z][a-z0-9+.-]*:", href) or href.startswith("//"):
                return href  # absolute URL
            if href.startswith("#"):
                raise SiteError(f"{where}: in-page link {href!r} has no target in the generated page")
            path, _, frag = href.partition("#")
            target = Path(posixpath.normpath(str(base / path)))
            try:
                rel = target.relative_to(self.content_root).as_posix()
            except ValueError:
                rel = None
            if rel is not None:
                page = self.content_url(rel)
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
        stripped, spans = extract_math(text, where)
        md = markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists",
                                           _Ext(self._resolver(source_file, root, where), shift)])
        html = md.convert(stripped)
        return Markup(restore_math(html, spans, where))

    def inline(self, text: str, where: str) -> Markup:
        """Render a one-line string (a name) with math; no block elements, no links."""
        stripped, spans = extract_math(text, where)
        html = markdown.markdown(stripped)
        html = re.sub(r"^<p>(.*)</p>$", r"\1", html.strip(), flags=re.S)
        return Markup(restore_math(html, spans, where))
