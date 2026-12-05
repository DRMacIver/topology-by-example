"""Static checks of a built site: well-formed HTML, every page has the site's landmarks (a skip
link, the site menu and the main content), and every internal link and anchor resolves.

Used by the build (which fails on any problem) and by the tests. Links with a scheme
(``https:``, ``mailto:``) are not followed. A relative link must name an existing file; a link
to an ``.html`` file with a fragment must name an ``id`` in that file. Relative links may leave
the site directory (links to Lean sources in the checkout): those must name existing files.
"""

from __future__ import annotations

import os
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
        #: the landmarks every page has: (tag, id, aria-label, class) of each <nav>, <main> and <a>
        #: whose href is "#main"
        self.landmarks: list[tuple[str, str | None, str | None, str | None]] = []

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag in ("nav", "main") or (tag == "a" and a.get("href") == "#main"):
            self.landmarks.append((tag, a.get("id"), a.get("aria-label"), a.get("class")))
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


def parse_page(path: Path, parser: type[_Page] | None = None) -> _Page:
    p = (parser or _Page)()
    p.feed(path.read_text(encoding="utf-8"))
    p.close()
    for tag, line in p.stack:
        p.problems.append(f"line {line}: <{tag}> is never closed")
    return p


def landmark_problems(page: _Page) -> list[str]:
    """What a page lacks of the structure every page has: a skip link to ``#main`` before
    anything else that is landmarked, the site menu (``<nav id="site-nav" aria-label="Site">``) and
    exactly one ``<main id="main">``."""
    out = []
    lm = page.landmarks
    if not lm or lm[0][0] != "a":
        out.append('no skip link (<a href="#main">) at the start of the page')
    if not any(t == "nav" and i == "site-nav" and label == "Site" for t, i, label, _ in lm):
        out.append('no site menu (<nav id="site-nav" aria-label="Site">)')
    mains = [i for t, i, _, _ in lm if t == "main"]
    if mains != ["main"]:
        out.append(f'needs exactly one <main id="main">, has {len(mains)}')
    return out


def check_site(out: Path) -> list[str]:
    return _check_site(out.resolve(), {p.resolve(): parse_page(p) for p in sorted(out.resolve().rglob("*.html"))})


def check_site_and_resources(out: Path) -> tuple[list[str], list[str]]:
    """``(check_site(out), external_resources(out))``, parsing each page once for both."""
    out = out.resolve()
    parsed = [(p, parse_page(p, _PageAndResources)) for p in sorted(out.rglob("*.html"))]
    problems = _check_site(out, {p.resolve(): page for p, page in parsed})
    resources: list[str] = []
    for path, page in parsed:
        resources += _resource_problems(out, path, page)
    return problems, resources + _css_problems(out)


def _check_site(out: Path, pages: dict[Path, _Page]) -> list[str]:
    problems: list[str] = []
    # Each link target is normalised lexically (the output has no symbolic links of its own) and
    # looked up on disk once: a 230-space site has some 100,000 links to a few thousand files.
    kinds: dict[Path, str | None] = {}

    def kind(target: Path) -> str | None:
        if target not in kinds:
            kinds[target] = "dir" if target.is_dir() else ("file" if target.exists() else None)
        return kinds[target]

    for path, page in pages.items():
        rel = path.relative_to(out)
        problems += [f"{rel}: {x}" for x in page.problems]
        problems += [f"{rel}: {x}" for x in landmark_problems(page)]
        if _UNRENDERED.search("".join(page.text)):
            problems.append(f"{rel}: unrendered template syntax in the text")
        for href, line in page.links:
            parts = urlsplit(href)
            if parts.scheme or href.startswith("//"):
                continue
            if not parts.path:
                target = path
            else:
                target = Path(os.path.normpath(path.parent / unquote(parts.path)))
                if target not in pages and kind(target) == "file":
                    target = target.resolve()
            if kind(target) is None:
                problems.append(f"{rel}:{line}: broken link {href!r}")
                continue
            if kind(target) == "dir":
                problems.append(f"{rel}:{line}: link {href!r} names a directory (use index.html)")
                continue
            if parts.fragment and target.suffix == ".html":
                tpage = pages.get(target)
                if tpage is None:
                    tpage = parse_page(target)
                if unquote(parts.fragment) not in tpage.ids:
                    problems.append(f"{rel}:{line}: link {href!r}: no id {parts.fragment!r} in {target.name}")
    return problems


#: attributes through which an element makes the browser fetch something (hyperlinks excluded)
_RESOURCE_ATTRS = {"script": ("src",), "link": ("href",), "img": ("src", "srcset"), "source": ("src", "srcset"),
                   "iframe": ("src",), "embed": ("src",), "video": ("src", "poster"), "audio": ("src",),
                   "track": ("src",), "object": ("data",), "input": ("src",), "image": ("href", "xlink:href"),
                   "use": ("href", "xlink:href")}
_CSS_URL = re.compile(r"""url\(\s*['"]?([^'")\s]+)|@import\s+['"]([^'"]+)""")
_LINK_RELS_NOT_LOADED = {"canonical", "alternate", "author", "license", "help", "next", "prev", "search"}


def _is_external(url: str) -> bool:
    url = url.strip()
    return (bool(urlsplit(url).scheme) and not url.startswith("data:")) or url.startswith("//")


class _Resources(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._init_resources()

    def _init_resources(self) -> None:
        self.found: list[tuple[int, str]] = []  # (line, what) for every external load
        self.local: list[str] = []  # scheme-less resource URLs
        self._style = False
        self._script = False

    def _url(self, url: str, what: str) -> None:
        for u in ([p.strip().split()[0] for p in url.split(",") if p.strip()] if "srcset" in what else [url]):
            if _is_external(u):
                self.found.append((self.getpos()[0], f"{what} {u!r}"))
            elif not u.startswith(("data:", "#")):
                self.local.append(u)

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        rels = set((a.get("rel") or "").lower().split())
        for k in _RESOURCE_ATTRS.get(tag, ()):
            if a.get(k) and not (tag == "link" and rels and rels <= _LINK_RELS_NOT_LOADED):
                self._url(a[k], f"<{tag} {k}>")
        if a.get("style"):
            for m in _CSS_URL.finditer(a["style"]):
                self._url(m.group(1) or m.group(2), f"<{tag} style>")
        self._style = tag == "style"
        self._script = tag == "script" and not a.get("src") and a.get("type") in (None, "", "text/javascript", "module")

    handle_startendtag = handle_starttag

    def handle_endtag(self, tag):
        self._style = self._script = False

    def handle_data(self, data):
        if self._style:
            for m in _CSS_URL.finditer(data):
                self._url(m.group(1) or m.group(2), "<style>")
        if self._script:
            for m in re.finditer(r"""(?:https?:)?//[A-Za-z0-9.-]+\.[A-Za-z]{2,}[^\s'"]*""", data):
                self.found.append((self.getpos()[0], f"URL in an inline script {m.group(0)!r}"))


def external_resources(out: Path) -> list[str]:
    """Every resource a built page or stylesheet would load from another host (scripts,
    stylesheets, fonts, images, frames, ...; hyperlinks are not loads and are allowed), and every
    local resource a page names that is missing. Empty for a self-contained site."""
    out = out.resolve()
    problems: list[str] = []
    for path in sorted(out.rglob("*.html")):
        p = _Resources()
        p.feed(path.read_text(encoding="utf-8"))
        p.close()
        problems += _resource_problems(out, path, p)
    return problems + _css_problems(out)


def _resource_problems(out: Path, path: Path, p: _Resources | _PageAndResources) -> list[str]:
    rel = path.relative_to(out)
    problems = [f"{rel}:{line}: external {what}" for line, what in p.found]
    for u in p.local:
        target = (path.parent / unquote(urlsplit(u).path)).resolve()
        if not target.is_file():
            problems.append(f"{rel}: missing resource {u!r}")
    return problems


def _css_problems(out: Path) -> list[str]:
    problems = []
    for path in sorted(out.rglob("*.css")):
        for m in _CSS_URL.finditer(path.read_text(encoding="utf-8")):
            u = m.group(1) or m.group(2)
            if _is_external(u):
                problems.append(f"{path.relative_to(out)}: external url {u!r}")
    return problems


class _PageAndResources(_Page):
    """One parse of a page that collects what both :class:`_Page` and :class:`_Resources` do.
    Their handlers keep separate state, so each sees exactly the events it would see alone."""

    _url = _Resources._url

    def __init__(self) -> None:
        super().__init__()
        _Resources._init_resources(self)

    def handle_starttag(self, tag, attrs):
        _Page.handle_starttag(self, tag, attrs)
        _Resources.handle_starttag(self, tag, attrs)

    def handle_startendtag(self, tag, attrs):
        _Page.handle_startendtag(self, tag, attrs)
        _Resources.handle_startendtag(self, tag, attrs)

    def handle_endtag(self, tag):
        _Page.handle_endtag(self, tag)
        _Resources.handle_endtag(self, tag)

    def handle_data(self, data):
        _Page.handle_data(self, data)
        _Resources.handle_data(self, data)


def internal_links(out: Path) -> dict[Path, list[str]]:
    """Every page's internal (scheme-less) links, for tests."""
    out = out.resolve()
    return {p: [h for h, _ in parse_page(p).links if not urlsplit(h).scheme]
            for p in sorted(out.rglob("*.html"))}
