"""Static checks of a built site: well-formed HTML, and every internal link and anchor resolves.

Used by the build (which fails on any problem) and by the tests. Links with a scheme
(``https:``, ``mailto:``) are not followed. A relative link must name an existing file; a link
to an ``.html`` file with a fragment must name an ``id`` in that file. Relative links may leave
the site directory (links to Lean sources in the checkout): those must name existing files.
"""

from __future__ import annotations

import re
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit

VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr"}
#: elements whose end tag HTML lets you omit; we always close them, so treat them like the rest
_UNRENDERED = re.compile(r"\{\{\s*[A-Za-z_]|\{%|%\}")


class _Page(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.ids: set[str] = set()
        self.links: list[tuple[str, int]] = []
        self.stack: list[tuple[str, int]] = []
        self.problems: list[str] = []
        self.in_script = False
        self.text: list[str] = []

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if a.get("id"):
            if a["id"] in self.ids:
                self.problems.append(f"line {self.getpos()[0]}: duplicate id {a['id']!r}")
            self.ids.add(a["id"])
        for k in ("href", "src"):
            if a.get(k) is not None:
                self.links.append((a[k], self.getpos()[0]))
        if tag not in VOID:
            self.stack.append((tag, self.getpos()[0]))
        if tag == "script":
            self.in_script = True

    def handle_startendtag(self, tag, attrs):
        # <x/>: self-closing (MathML may use it); record ids and links but push nothing
        a = dict(attrs)
        if a.get("id"):
            self.ids.add(a["id"])
        for k in ("href", "src"):
            if a.get(k) is not None:
                self.links.append((a[k], self.getpos()[0]))

    def handle_endtag(self, tag):
        if tag == "script":
            self.in_script = False
        if tag in VOID:
            return
        if not self.stack:
            self.problems.append(f"line {self.getpos()[0]}: </{tag}> with nothing open")
            return
        top, line = self.stack[-1]
        if top != tag:
            self.problems.append(f"line {self.getpos()[0]}: </{tag}> closes <{top}> opened at line {line}")
            # recover: pop to the matching tag if there is one
            for i in range(len(self.stack) - 1, -1, -1):
                if self.stack[i][0] == tag:
                    del self.stack[i:]
                    break
            return
        self.stack.pop()

    def handle_data(self, data):
        if not self.in_script:
            self.text.append(data)


def parse_page(path: Path) -> _Page:
    p = _Page()
    p.feed(path.read_text(encoding="utf-8"))
    p.close()
    for tag, line in p.stack:
        p.problems.append(f"line {line}: <{tag}> is never closed")
    return p


def check_site(out: Path) -> list[str]:
    out = out.resolve()
    pages = {p.resolve(): parse_page(p) for p in sorted(out.rglob("*.html"))}
    problems: list[str] = []
    for path, page in pages.items():
        rel = path.relative_to(out)
        problems += [f"{rel}: {x}" for x in page.problems]
        if _UNRENDERED.search("".join(page.text)):
            problems.append(f"{rel}: unrendered template syntax in the text")
        for href, line in page.links:
            parts = urlsplit(href)
            if parts.scheme or href.startswith("//"):
                continue
            if not parts.path:
                target = path
            else:
                target = (path.parent / unquote(parts.path)).resolve()
            if not target.exists():
                problems.append(f"{rel}:{line}: broken link {href!r}")
                continue
            if target.is_dir():
                problems.append(f"{rel}:{line}: link {href!r} names a directory (use index.html)")
                continue
            if parts.fragment and target.suffix == ".html":
                tpage = pages.get(target)
                if tpage is None:
                    tpage = parse_page(target)
                if unquote(parts.fragment) not in tpage.ids:
                    problems.append(f"{rel}:{line}: link {href!r}: no id {parts.fragment!r} in {target.name}")
    return problems


def internal_links(out: Path) -> dict[Path, list[str]]:
    """Every page's internal (scheme-less) links, for tests."""
    out = out.resolve()
    return {p: [h for h, _ in parse_page(p).links if not urlsplit(h).scheme]
            for p in sorted(out.rglob("*.html"))}
