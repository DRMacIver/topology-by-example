"""Static checks of a built site: well-formed HTML, every page has the site's landmarks (a skip
link, the site menu and the main content), and every internal link and anchor resolves.

Used by the build (which fails on any problem) and by the tests. Links with a scheme
(``https:``, ``mailto:``) are not followed. A relative link must name an existing file; a link
to an ``.html`` file with a fragment must name an ``id`` in that file. Relative links may leave
the site directory (links to Lean sources in the checkout): those must name existing files.
"""

from __future__ import annotations

import html.parser
import os
import re
from collections.abc import Iterable, Iterator, Set
from dataclasses import dataclass, field
from html import unescape
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit

from .. import _query

VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr"}
#: elements whose end tag HTML lets you omit; we always close them, so treat them like the rest
_UNRENDERED = re.compile(r"\{\{\s*[A-Za-z_]|\{%|%\}")
# Balanced single-line inert elements (carrying no ids, links, landmarks, resources, styles,
# nested tags, or newlines); unwrapping them outside scripts/styles/comments preserves exact
# text, line numbers, tag-stack checks, and diagnostics while skipping the vast majority of
# trivial tags on Lean, space, property, family, monograph, and theorem pages.
_TRIVIAL_LEAN_SPAN = re.compile(r'<span class="l[cknos]">([^<>\r\n]*)</span>')
_TRIVIAL_SPAN_CLASS = re.compile(r'<span class="[^<>"\r\n]*">([^<>\r\n]*)</span>')
_TRIVIAL_TAG = re.compile(
    r'<(span|td|th|tr|div|p|li|em|strong|b|i|sub|sup|small|dt|dd|summary|h[2-6])'
    r'(?:\s+(?:class|aria-hidden|title|colspan|rowspan|scope|data-[a-z-]+)="[^<>"\r\n]*")*'
    r'>([^<>\r\n]*)</\1>'
)
# Balanced single-line <code>...</code> without attributes: pushes/pops in_code and discards data
# (no ids, links, landmarks, resources, or newlines), so removing it preserves every scan field.
_TRIVIAL_CODE = re.compile(r'<code>[^<>\r\n]*</code>')
# Inside <pre><code>...</code></pre>, Lean code blocks consist solely of plain text,
# `<span class="l[cknos]">...</span>` syntax tokens, and `<a [class="..."] href="...">...</a>` links.
# Possessive quantifiers (`*+`, `++`) keep validation strictly linear O(N) with zero backtracking.
_CODE_FULL_RE = re.compile(
    r'(?:[^<]++|<span class="l[cknos]">[^<>\r\n]*+</span>'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++">[^<\r\n]*+</a>)*+\Z'
)
_CODE_A_HREF = re.compile(r'<a (?:class="[^"<>&\'\r\n]*+" )?href="([^"<>&\'\r\n]++)">')
_SIMPLE_A_HREF = re.compile(r'<a href="([^"]++)"')
_FAST_A_HREF = re.compile(r'<a (?:class="[^"]*" )?href="([^"]++)"')
_BRACE_ENTITY_RE = re.compile(r"&(?:#(?:0*123|0*37|[xX]0*(?:7[bB]|25))|[lL](?:brace|cub)|[pP]ercnt)")
# Shared strictly-balanced possessive inline grammar (no `style=`, `src=`, `id=`, `<code>`,
# `<pre>`, `<script>`, `<nav>`, `<main>`, comments, or `&` in hrefs).
_SAFE_LEAF_SPAN = (
    r'<span (?:aria-hidden="true"|class="[^"<>&\'\r\n]*+"(?: aria-hidden="true")?)>[^<>\r\n]*+</span>'
)
_SAFE_SPAN = (
    r'<span (?:aria-hidden="true"|class="[^"<>&\'\r\n]*+"(?: aria-hidden="true")?)>'
    r'(?:[^<]++|' + _SAFE_LEAF_SPAN + r')*+</span>'
)
_SAFE_INLINE = (
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\1>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\2>)*+'
)
_SAFE_A_HREF = re.compile(r'<a (?:class="[^"<>&\'\r\n]*+" )?href="([^"<>&\'\r\n]++)"')
_SAFE_P_INLINE_RE = re.compile(
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\1>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\2>)*+\Z'
)
# Single-line `<p class="combo-values">...</p>` blocks on monograph pages (zero ids, zero links).
_COMBO_VALUES_RE = re.compile(
    r'(?:<span class="(?:has|lacks)"><span class="sign" aria-hidden="true">[^<>\r\n]*+</span>'
    r'<span class="sr-only">[^<>\r\n]*+</span>'
    r'(?:[^<\r\n]++|<span class="[^"<>&\'\r\n]*+">[^<\r\n]*+</span>|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\1>)*+'
    r'</span>\s*+)++\Z'
)
# Derived-cell `<details class="derivation">...</details>` blocks on family and space pages.
_DERIVATION_FULL_RE = re.compile(
    r'<summary>\s*<(h[34]) id="([^"<>&\'\r\n]++)">'
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\3>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\4>)*+'
    r'</\1>\s*</summary>'
    r'(?:\s*<p class="how">'
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\5>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\6>)*+'
    r'</p>)+'
    r'(?:\s*<ul class="(?:premises|cases)">(?:\s*<li>'
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\7>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\8>)*+'
    r'</li>)*+\s*</ul>)?\s*\Z'
)
# Table rows `<tr>...</tr>` / `<tr data-filter="...">...</tr>` on property, family, and domain pages.
_TR_CELLS_INNER = (
    r'\s*(?:<(th|td)(?: (?:class|scope)="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\2>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\3>)*+'
    r'</\1>\s*)++'
)
_TR_CELLS_RE = re.compile(_TR_CELLS_INNER + r'\Z')
_TBODY_ROWS_RE = re.compile(
    r'\s*(?:<tr(?: (?:data-filter|class)="[^"<>&\'\r\n]*+")?>'
    + _TR_CELLS_INNER
    + r'</tr>\s*)++\Z'
)
# Safe `<ul>...</ul>` / `<ul class="...">...</ul>` lists (theorems, derived uses, facts, examples).
# Fast-path common plain `<li><a href="...">text</a></li>` first before general inline list items.
_UL_SAFE_LIST_RE = re.compile(
    r'\s*(?:<li><a href="[^"<>&\'\r\n]++">[^<]*+</a></li>\s*'
    r'|<li(?: (?:data-filter|class)="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++'
    r'|<a (?:class="[^"<>&\'\r\n]*+" )?href="[^"<>&\'\r\n]++"(?: title="[^"<>&\'\r\n]*+")?>'
    r'(?:[^<]++|' + _SAFE_SPAN + r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\1>)*+</a>'
    r'|' + _SAFE_SPAN +
    r'|<(sub|sup|em|strong|i|b)>[^<\r\n]*+</\2>)*+'
    r'</li>\s*)++\Z'
)


# Exact parse cache for repeated site boilerplate (`<header class="site-header">...</header>`,
# `<nav id="site-nav" ...>...</nav>`, `<footer>...</footer>`), keyed by the exact HTML block.
# Each entry stores `(ids, rel_links, landmarks, text_chunks, n_lines)` produced by a real
# `_PageAndResources` parse (only cached when balanced, problem-free, and resource-free).
_BOILERPLATE_CACHE: dict[
    str,
    tuple[
        tuple[str, ...],
        tuple[tuple[str, int], ...],
        tuple[tuple[str, str | None, str | None, str | None], ...],
        tuple[str, ...],
        int,
    ]
    | None,
] = {}


def _scan_safe_block_links(
    rawdata: str,
    start: int,
    end: int,
    lineno: int,
    *,
    has_hash_main: bool = True,
    has_a_class: bool = True,
) -> tuple[list[tuple[str, int]] | None, int]:
    """Extract ``(href, lineno)`` pairs from ``rawdata[start:end]`` (a regex-validated safe block);
    returns ``(None, lineno)`` if ``#main`` appears so landmark handling stays on the main parser path."""
    if rawdata.find("<a ", start, end) < 0:
        nl = rawdata.count("\n", start, end) if rawdata.find("\n", start, end) >= 0 else 0
        return [], lineno + nl
    rx = _SIMPLE_A_HREF if (not has_a_class or rawdata.find('<a class="', start, end) < 0) else _FAST_A_HREF
    if rawdata.find("\n", start, end) < 0:
        hrefs = rx.findall(rawdata, start, end)
        if has_hash_main and "#main" in hrefs:
            return None, lineno
        return [(h, lineno) for h in hrefs], lineno
    out: list[tuple[str, int]] = []
    append = out.append
    cur = lineno
    prev = start
    count_nl = rawdata.count
    for m in rx.finditer(rawdata, start, end):
        href = m.group(1)
        if has_hash_main and href == "#main":
            return None, lineno
        pos = m.start()
        cur += count_nl("\n", prev, pos)
        prev = pos
        append((href, cur))
    return out, cur + count_nl("\n", prev, end)


def _no_unrendered_span(rawdata: str, start: int, end: int) -> bool:
    """True iff ``rawdata[start:end]`` contains no template-brace tokens or brace character refs."""
    if (
        rawdata.find("{{", start, end) >= 0
        or rawdata.find("{%", start, end) >= 0
        or rawdata.find("%}", start, end) >= 0
    ):
        return False
    return rawdata.find("&", start, end) < 0 or _BRACE_ENTITY_RE.search(rawdata, start, end) is None


def _scripts_free_of_lt(text: str) -> bool:
    """True iff every ``<script...>...</script>`` block is balanced and contains no ``<`` inside."""
    pos = 0
    while True:
        start = text.find("<script", pos)
        if start < 0:
            return text.find("</script>", pos) < 0
        end = text.find("</script>", start + 7)
        if end < 0:
            return False
        if "<" in text[start + 1 : end]:
            return False
        pos = end + 9


class _Page(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.ids: set[str] = set()
        self.links: list[tuple[str, int]] = []
        self.stack: list[tuple[str, int]] = []
        self.problems: list[str] = []
        self.in_script = False
        #: depth of open <pre>/<code>: literal code (Lean source such as ``{{r}}``) is not template text
        self.in_code = 0
        self.text: list[str] = []
        #: the landmarks every page has: (tag, id, aria-label, class) of each <nav>, <main> and <a>
        #: whose href is "#main"
        self.landmarks: list[tuple[str, str | None, str | None, str | None]] = []

    def handle_starttag(self, tag, attrs):
        lineno = self.lineno
        if attrs:
            id_val = href_val = src_val = aria_label = cls_val = None
            for k, v in attrs:
                if k == "id":
                    id_val = v
                elif k == "href":
                    href_val = v
                elif k == "src":
                    src_val = v
                elif k == "aria-label":
                    aria_label = v
                elif k == "class":
                    cls_val = v
            if tag in ("nav", "main") or (tag == "a" and href_val == "#main"):
                self.landmarks.append((tag, id_val, aria_label, cls_val))
            if id_val:
                if id_val in self.ids:
                    self.problems.append(f"line {lineno}: duplicate id {id_val!r}")
                self.ids.add(id_val)
            if href_val is not None:
                self.links.append((href_val, lineno))
            if src_val is not None:
                self.links.append((src_val, lineno))
        elif tag in ("nav", "main"):
            self.landmarks.append((tag, None, None, None))
        if tag not in VOID:
            self.stack.append((tag, lineno))
        if tag == "script":
            self.in_script = True
        elif tag in ("pre", "code"):
            self.in_code += 1

    def handle_startendtag(self, tag, attrs):
        # <x/>: self-closing (MathML may use it); record ids and links but push nothing
        if attrs:
            lineno = self.lineno
            id_val = href_val = src_val = None
            for k, v in attrs:
                if k == "id":
                    id_val = v
                elif k == "href":
                    href_val = v
                elif k == "src":
                    src_val = v
            if id_val:
                self.ids.add(id_val)
            if href_val is not None:
                self.links.append((href_val, lineno))
            if src_val is not None:
                self.links.append((src_val, lineno))

    def handle_endtag(self, tag):
        if tag in ("pre", "code") and self.in_code:
            self.in_code -= 1
        if tag == "script":
            self.in_script = False
        if tag in VOID:
            return
        if not self.stack:
            self.problems.append(f"line {self.lineno}: </{tag}> with nothing open")
            return
        top, line = self.stack[-1]
        if top != tag:
            self.problems.append(f"line {self.lineno}: </{tag}> closes <{top}> opened at line {line}")
            # recover: pop to the matching tag if there is one
            for i in range(len(self.stack) - 1, -1, -1):
                if self.stack[i][0] == tag:
                    del self.stack[i:]
                    break
            return
        self.stack.pop()

    def handle_data(self, data):
        if not self.in_script and not self.in_code:
            self.text.append(data)


def parse_page(path: Path, parser: type[_Page] | None = None) -> _Page:
    return _parse(path.read_text(encoding="utf-8"), parser)


def _parse(text: str, parser: type[_Page] | None = None) -> _Page:
    p = (parser or _Page)()
    if parser is not _PageAndResources:
        if "<!--" not in text and "<style" not in text and "<STYLE" not in text and "<SCRIPT" not in text:
            if "<script" not in text or _scripts_free_of_lt(text):
                if '<pre class="lean">' in text:
                    if '<span class="l' in text:
                        text = _TRIVIAL_LEAN_SPAN.sub(r"\1", text)
                    if "<code>" in text:
                        text = _TRIVIAL_CODE.sub("", text)
                    if '<span class="' in text:
                        text = _TRIVIAL_SPAN_CLASS.sub(r"\1", text)
                    text = _TRIVIAL_TAG.sub(r"\2", text)
                else:
                    if "<code>" in text:
                        text = _TRIVIAL_CODE.sub("", text)
                    if '<span class="' in text:
                        text = _TRIVIAL_SPAN_CLASS.sub(r"\1", text)
                    text = _TRIVIAL_TAG.sub(r"\2", text)
                    if '<span class="val ' in text or '<span class="has">' in text or '<span class="lacks">' in text or "<td>" in text or "<tr>" in text or "<div>" in text:
                        text = _TRIVIAL_SPAN_CLASS.sub(r"\1", text)
                        text = _TRIVIAL_TAG.sub(r"\2", text)
        elif '<span class="l' in text:
            text = _TRIVIAL_LEAN_SPAN.sub(r"\1", text)
    p.feed(text)
    p.close()
    for tag, line in p.stack:
        p.problems.append(f"line {line}: <{tag}> is never closed")
    return p


class Links:
    """The links of a page, ``(href, line)`` in order, packed in one string (line, href, line,
    href, ... separated by NULs): the real site has millions, and as tuples they cost seconds to
    make, to send from the process that rendered the page and to walk. It compares equal to the
    list of the same pairs."""

    __slots__ = ("packed",)

    def __init__(self, packed: str) -> None:
        self.packed = packed

    @classmethod
    def of(cls, pairs: Iterable[tuple[str, int]]) -> Links | list[tuple[str, int]]:
        """The pairs packed, or as a list if a URL has a NUL in it."""
        if not isinstance(pairs, list):
            pairs = list(pairs)
        n = len(pairs)
        if not n:
            return cls("")
        packed = "\0".join([f"{line}\0{href}" for href, line in pairs])
        if packed.count("\0") != n * 2 - 1:
            return pairs
        return cls(packed)

    def __iter__(self) -> Iterator[tuple[str, int]]:
        if not self.packed:
            return iter(())
        parts = self.packed.split("\0")
        return zip(parts[1::2], map(int, parts[::2]))

    def __len__(self) -> int:
        return (self.packed.count("\0") + 1) // 2 if self.packed else 0

    def __eq__(self, other: object) -> bool:
        if isinstance(other, Links):
            return self.packed == other.packed
        return list(self) == other if isinstance(other, list) else NotImplemented

    __hash__ = None  # type: ignore[assignment]

    def __repr__(self) -> str:
        return f"Links({list(self)!r})"

    def __getstate__(self) -> str:
        return self.packed

    def __setstate__(self, packed: str) -> None:
        self.packed = packed


class Ids(Set):
    """The ids of a page, packed in one string (separated by NULs) as the native renderer hands
    them over: the real site has millions, which the link check reads where they are
    (``_query.check_links_threads``). A set of strings to whatever asks: it is unpacked then."""

    __slots__ = ("packed", "_set")

    def __init__(self, packed: str) -> None:
        self.packed = packed
        self._set: frozenset[str] | None = None

    @classmethod
    def of(cls, ids: Iterable[str]) -> Ids | set[str]:
        """The ids packed, or as a set if one is empty or has a NUL in it."""
        ids = set(ids)
        if any(not i or "\0" in i for i in ids):
            return ids
        return cls("\0".join(ids))

    @property
    def unpacked(self) -> frozenset[str]:
        s = self._set
        if s is None:
            s = self._set = frozenset(self.packed.split("\0")) if self.packed else frozenset()
        return s

    def __contains__(self, x: object) -> bool:
        return x in self.unpacked

    def __iter__(self) -> Iterator[str]:
        return iter(self.unpacked)

    def __len__(self) -> int:
        return len(self.unpacked)

    __hash__ = None  # type: ignore[assignment]

    def __repr__(self) -> str:
        return f"Ids({sorted(self.unpacked)!r})"

    def __getstate__(self) -> str:
        return self.packed

    def __setstate__(self, packed: str) -> None:
        self.packed = packed
        self._set = None


@dataclass(slots=True)
class PageScan:
    """What the site check needs of one page: its ids and links (with lines), its own problems
    (malformed HTML, missing landmarks, unrendered template syntax), and, for the external-resource
    scan, what it loads (``found``: from another host; ``local``: scheme-less)."""

    ids: set[str] | Ids
    links: Links | list[tuple[str, int]]
    problems: list[str]
    found: list[tuple[int, str]] = field(default_factory=list)
    local: list[str] = field(default_factory=list)

    @classmethod
    def of(cls, page: _Page) -> PageScan:
        problems = page.problems + landmark_problems(page)
        unrendered = getattr(page, "unrendered", None)  # (the Rust scanner looks for it itself)
        if unrendered is None:
            joined = "".join(page.text)
            unrendered = (
                ("{{" in joined or "{%" in joined or "%}" in joined)
                and _UNRENDERED.search(joined) is not None
            )
        if unrendered:
            problems.append("unrendered template syntax in the text")
        links = page.links if isinstance(page.links, Links) else Links.of(page.links)
        return cls(page.ids, links, problems, getattr(page, "found", []), getattr(page, "local", []))


def scan_page(path: Path, resources: bool = False) -> PageScan:
    """The :class:`PageScan` of a page file (with what it loads if ``resources``)."""
    return scan_text(path.read_text(encoding="utf-8"), resources)


def scan_text(html: str, resources: bool = False) -> PageScan:
    """:func:`scan_page` of a page that would be written with this HTML (read back as text, its
    carriage returns become line feeds)."""
    if "\r" in html:
        html = html.replace("\r\n", "\n").replace("\r", "\n")
    page = _native_parse(html, resources) if NATIVE_SCAN else None
    if page is None:
        page = _parse(html, _PageAndResources if resources else None)
    return PageScan.of(page)


#: Whether :func:`scan_text` scans with the Rust scanner (``_query.scan_html``), which gives the
#: same scan as :class:`_PageAndResources` (with ``html.parser``, its reference implementation)
#: and hands any page it does not model exactly back to it. ``tests/test_site_scan.py`` and
#: ``tests/test_site_data.py`` compare the two.
NATIVE_SCAN = True

#: Whether the links are resolved by the Rust loop (``_query.check_links``), which finds the same
#: wrong links as the loop of :func:`_check_site` (``tests/test_site_scan.py`` compares the two).
NATIVE_CHECK = hasattr(_query, "check_links")
#: ... in threads, reading the ids where they are packed (``_query.check_links_threads``), if
#: the extension has it; ``check_links`` is the same loop in one thread
_CHECK_LINKS = getattr(_query, "check_links_threads", None) or getattr(_query, "check_links", None)
#: whether that loop takes packed ids
_PACKED_IDS = hasattr(_query, "check_links_threads")

#: how ``html.parser`` decodes the character references of attribute values (3.14 does not decode
#: what looks like a named reference without a semicolon followed by ``=`` or a letter)
_UNESCAPE_ATTR = getattr(html.parser, "_unescape_attrvalue", unescape)
_SCRIPT_URL = re.compile(r"""(?:https?:)?//[A-Za-z0-9.-]+\.[A-Za-z]{2,}[^\s'"]*""")


class _NativePage:
    """A page as :func:`_native_parse` scanned it: what :class:`PageScan` reads of a
    :class:`_PageAndResources`."""

    __slots__ = ("ids", "links", "problems", "landmarks", "unrendered", "found", "local", "_line")

    def getpos(self) -> tuple[int, int]:
        return self._line, 0


def _native_parse(text: str, resources: bool) -> _NativePage | None:
    """The scan of the Rust scanner, or None if it leaves the page to ``html.parser``."""
    r = _query.scan_html(text, resources, unescape, _UNESCAPE_ATTR)
    return None if r is None else native_page(r)


def native_page(r: tuple) -> _NativePage:
    """A page from the tuple of the Rust scanner (``_query.scan_html``, or the native renderer)."""
    ids, links, problems, landmarks, unrendered, res = r
    p = _NativePage()
    p.ids = Ids(ids) if isinstance(ids, str) else set(ids)
    p.links = Links(links) if isinstance(links, str) else links
    p.landmarks = landmarks
    p.unrendered = unrendered
    p.found = []
    p.local = []
    out = []
    for kind, line, *rest in problems:
        if kind == "duplicate":
            out.append(f"line {line}: duplicate id {rest[0]!r}")
        elif kind == "nothing-open":
            out.append(f"line {line}: </{rest[0]}> with nothing open")
        elif kind == "mismatch":
            out.append(f"line {line}: </{rest[0]}> closes <{rest[1]}> opened at line {rest[2]}")
        else:
            out.append(f"line {line}: <{rest[0]}> is never closed")
    p.problems = out
    for kind, line, *rest in res:
        p._line = line
        if kind == "url":
            _Resources._url(p, rest[0], rest[1])
        elif kind == "css":
            for m in _CSS_URL.finditer(rest[0]):
                _Resources._url(p, m.group(1) or m.group(2), rest[1])
        else:
            for m in _SCRIPT_URL.finditer(rest[0]):
                p.found.append((line, f"URL in an inline script {m.group(0)!r}"))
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
    return _check_site(out.resolve(), {p.resolve(): scan_page(p) for p in sorted(out.resolve().rglob("*.html"))})


def check_site_and_resources(out: Path) -> tuple[list[str], list[str]]:
    """``(check_site(out), external_resources(out))``, parsing each page once for both."""
    return check_pages(out, {}, resources=True)


def check_pages(out: Path, scans: dict[str, PageScan], resources: bool = False) -> tuple[list[str], list[str] | None]:
    """``check_site(out)`` and, if ``resources``, ``external_resources(out)``, taking each page's
    scan from ``scans`` (by its path relative to ``out``, as :func:`scan_text` of the HTML written
    there) where it has one and parsing the others."""
    result = check_output(out, scans, resources)
    return result.problems, result.resources


@dataclass
class CheckResult:
    """What :func:`check_output` found, and how many pages it checked (scanned, and every link
    of each resolved)."""

    problems: list[str]
    resources: list[str] | None
    pages: int


def check_output(out: Path, scans: dict[str, PageScan], resources: bool = False) -> CheckResult:
    """:func:`check_pages`, with the number of pages checked."""
    out = out.resolve()
    # by strings: ``pathlib`` takes seconds over the pages of the real site
    root = str(out)
    html_entries: list[tuple[str, bool]] = []
    css_names: list[str] = []

    def _walk_out(dirpath: str) -> None:
        with os.scandir(dirpath) as it:
            entries = sorted(it, key=lambda e: e.name)
        subdirs: list[str] = []
        for entry in entries:
            ename = entry.name
            if entry.is_dir(follow_symlinks=False):
                subdirs.append(entry.path)
            elif ename.endswith(".html"):
                html_entries.append((entry.path, entry.is_symlink()))
            elif resources and ename.endswith(".css"):
                css_names.append(entry.path)
        for sub in subdirs:
            _walk_out(sub)

    _walk_out(root)
    prefix_len = len(root) + 1
    parsed: list[tuple[str, PageScan]] = []
    pages_by_str: dict[str, PageScan] = {}
    sep_is_slash = os.sep == "/"
    for name, is_link in html_entries:
        rel_key = name[prefix_len:] if sep_is_slash else name[prefix_len:].replace(os.sep, "/")
        scan = scans.get(rel_key)
        page = scan if scan is not None else scan_page(Path(name), resources)
        parsed.append((name, page))
        key_str = os.path.realpath(name) if is_link else name
        pages_by_str[key_str] = page
    problems = _check_site_str(out, pages_by_str)
    if not resources:
        return CheckResult(problems, None, len(pages_by_str))
    found: list[str] = []
    res_cache: dict[tuple[str, str], bool] = {}
    for name, page in parsed:
        if page.found or page.local:
            slash = name.rfind(os.sep)
            here = name[:slash] if slash > 0 else os.sep
            found += _resource_problems(out, None, page, _cache=res_cache, _dir=here, _rel=name[prefix_len:])
    return CheckResult(problems, found + _css_problems_paths(out, css_names), len(pages_by_str))


def _check_site(out: Path, pages: dict[Path, PageScan]) -> list[str]:
    return _check_site_str(out, {str(p): page for p, page in pages.items()})


def _check_site_str(out: Path, by_str: dict[str, PageScan]) -> list[str]:
    problems: list[str] = []
    # Paths are handled as strings (normalised lexically: the output has no symbolic links of its
    # own) and each link target is looked up on disk once: a 230-space site has some 700,000
    # links to a few thousand files.
    kinds: dict[str, str | None] = {}

    def kind(target: str) -> str | None:
        k = kinds.get(target, "")
        if k == "":
            k = kinds[target] = "dir" if os.path.isdir(target) else ("file" if os.path.exists(target) else None)
        return k

    other_ids: dict[str, set[str]] = {}  # the ids of linked HTML files that are not among the pages

    def ids_of(target: str) -> set[str]:
        tpage = by_str.get(target)
        if tpage is not None:
            return tpage.ids
        if target not in other_ids:
            other_ids[target] = parse_page(Path(target)).ids
        return other_ids[target]

    def html(target: str) -> bool:  # Path(target).suffix == ".html"
        name = os.path.basename(target)
        return name.endswith(".html") and name != ".html"

    # What is wrong with a link (None: nothing) depends only on the link and, for a link with a
    # path, the directory of the page; for a link within the page, the page.
    targets: dict[tuple[str, str], tuple[str, str | None, bool]] = {}

    def verdict(spath: str, here: str, href: str) -> str | None:
        if ":" in href or "?" in href or href.startswith("//"):
            parts = urlsplit(href)
            if parts.scheme or href.startswith("//"):
                return None
            upath, fragment = parts.path, parts.fragment
        else:
            upath, _, fragment = href.partition("#")
        if not upath:  # a link within the page
            k = kind(spath)
            target, checked = spath, k == "file" and html(spath)
        else:
            tkey = (here, upath)
            r = targets.get(tkey)
            if r is None:
                target = os.path.normpath(os.path.join(here, unquote(upath)))
                if target not in by_str and kind(target) == "file":
                    target = str(Path(target).resolve())
                k = kind(target)
                r = targets[tkey] = (target, k, k == "file" and html(target))
            target, k, checked = r
        if k is None:
            return f"broken link {href!r}"
        if k == "dir":
            return f"link {href!r} names a directory (use index.html)"
        if fragment and checked and unquote(fragment) not in ids_of(target):
            return f"link {href!r}: no id {fragment!r} in {os.path.basename(target)}"
        return None

    if NATIVE_CHECK:
        # the Rust loop finds the links that are wrong (asking this ``verdict`` about the few
        # kinds it does not judge itself); ``verdict`` then says what is wrong with each
        order = list(by_str.items())
        wrong: dict[int, list[tuple[int, str]]] = {}
        for at, line, href in _CHECK_LINKS(
                [(spath, page.ids.packed if _PACKED_IDS and isinstance(page.ids, Ids) else page.ids,
                  page.links.packed if isinstance(page.links, Links) else page.links)
                 for spath, page in order],
                lambda spath, here, href: verdict(spath, here, href) is not None):
            wrong.setdefault(at, []).append((line, href))
        prefix = str(out) + os.sep
        for at, (spath, page) in enumerate(order):
            if not page.problems and at not in wrong:
                continue
            rel = spath[len(prefix):] if spath.startswith(prefix) else Path(spath).relative_to(out)
            problems += [f"{rel}: {x}" for x in page.problems]
            for line, href in wrong.get(at, ()):
                problems.append(f"{rel}:{line}: {verdict(spath, os.path.dirname(spath), href)}")
        return problems
    by_dir: dict[str, dict[str, str | None]] = {}
    missing = ""  # no verdict is the empty string
    prefix = str(out) + os.sep
    for spath, page in by_str.items():
        rel = spath[len(prefix):] if spath.startswith(prefix) else Path(spath).relative_to(out)
        problems += [f"{rel}: {x}" for x in page.problems]
        here = os.path.dirname(spath)
        with_path = by_dir.get(here)
        if with_path is None:
            with_path = by_dir[here] = {}
        within: dict[str, str | None] = {}
        for href, line in page.links:
            first = href[:1]
            verdicts = within if first == "#" or first == "?" or not first else with_path
            v = verdicts.get(href, missing)
            if v is missing:
                v = verdicts[href] = verdict(spath, here, href)
            if v is not None:
                problems.append(f"{rel}:{line}: {v}")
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
        if attrs:
            res_keys = _RESOURCE_ATTRS.get(tag)
            if res_keys is not None or tag == "script":
                a = dict(attrs)
                if res_keys is not None:
                    rels = set((a.get("rel") or "").lower().split()) if tag == "link" else None
                    for k in res_keys:
                        if a.get(k) and not (rels and rels <= _LINK_RELS_NOT_LOADED):
                            self._url(a[k], f"<{tag} {k}>")
                if a.get("style"):
                    for m in _CSS_URL.finditer(a["style"]):
                        self._url(m.group(1) or m.group(2), f"<{tag} style>")
                self._style = tag == "style"
                self._script = tag == "script" and not a.get("src") and a.get("type") in (None, "", "text/javascript", "module")
                return
            style_val = None
            for k, v in attrs:
                if k == "style":
                    style_val = v
            if style_val:
                for m in _CSS_URL.finditer(style_val):
                    self._url(m.group(1) or m.group(2), f"<{tag} style>")
        self._style = tag == "style"
        self._script = tag == "script"

    handle_startendtag = handle_starttag

    def handle_endtag(self, tag):
        self._style = self._script = False

    def handle_data(self, data):
        if self._style:
            for m in _CSS_URL.finditer(data):
                self._url(m.group(1) or m.group(2), "<style>")
        if self._script:
            for m in _SCRIPT_URL.finditer(data):
                self.found.append((self.getpos()[0], f"URL in an inline script {m.group(0)!r}"))


def external_resources(out: Path) -> list[str]:
    """Every resource a built page or stylesheet would load from another host (scripts,
    stylesheets, fonts, images, frames, ...; hyperlinks are not loads and are allowed), and every
    local resource a page names that is missing. Empty for a self-contained site."""
    out = out.resolve()
    problems: list[str] = []
    cache: dict[tuple[str, str], bool] = {}
    for path in sorted(out.rglob("*.html")):
        text = path.read_text(encoding="utf-8")
        scan = scan_text(text, resources=True)
        problems += _resource_problems(out, path, scan, _cache=cache)
    return problems + _css_problems(out)


def _resource_problems(out: Path, path: Path | None, p: _Resources | PageScan, *,
                       _cache: dict[tuple[str, str], bool] | None = None,
                       _dir: str | None = None, _rel: str | None = None) -> list[str]:
    rel = _rel if _rel is not None else path.relative_to(out)  # type: ignore[union-attr]
    problems = [f"{rel}:{line}: external {what}" for line, what in p.found]
    if not p.local:
        return problems
    here = _dir if _dir is not None else str(path.parent)
    for u in p.local:
        if _cache is not None:
            key = (here, u)
            ok = _cache.get(key)
            if ok is None:
                target = os.path.realpath(os.path.join(here, unquote(urlsplit(u).path)))
                ok = _cache[key] = os.path.isfile(target)
        else:
            target = (path.parent / unquote(urlsplit(u).path)).resolve()
            ok = target.is_file()
        if not ok:
            problems.append(f"{rel}: missing resource {u!r}")
    return problems


def _css_problems_paths(out: Path, css_names: list[str]) -> list[str]:
    problems = []
    prefix_len = len(str(out)) + 1
    for name in css_names:
        with open(name, encoding="utf-8") as f:
            text = f.read()
        for m in _CSS_URL.finditer(text):
            u = m.group(1) or m.group(2)
            if _is_external(u):
                problems.append(f"{name[prefix_len:]}: external url {u!r}")
    return problems


def _css_problems(out: Path) -> list[str]:
    problems = []
    for path in sorted(out.rglob("*.css")):
        for m in _CSS_URL.finditer(path.read_text(encoding="utf-8")):
            u = m.group(1) or m.group(2)
            if _is_external(u):
                problems.append(f"{path.relative_to(out)}: external url {u!r}")
    return problems


_PLAIN_START_TAGS = frozenset({
    "td", "li", "tr", "th", "p", "ul", "dt", "dd", "div", "span",
    "summary", "details", "h2", "h3", "h4", "h5", "h6", "section", "strong", "em",
    "b", "i", "sub", "sup", "small", "header", "footer", "aside",
    "tbody", "thead", "table", "dl", "ol", "h1", "caption", "article",
})
_PLAIN_END_TAGS = _PLAIN_START_TAGS | frozenset({"a"})
_STARTTAGOPEN = html.parser.starttagopen


class _PageAndResources(_Page):
    """One parse of a page that collects what both :class:`_Page` and :class:`_Resources` do.
    Their handlers keep separate state, so each sees exactly the events it would see alone."""

    _url = _Resources._url

    def __init__(self) -> None:
        super().__init__()
        _Resources._init_resources(self)
        self._stack_append = self.stack.append
        self._stack_pop = self.stack.pop
        self._links_append = self.links.append
        self._text_append = self.text.append
        self._use_boilerplate_cache = True

    def _try_boilerplate(self, rawdata: str, start: int, end_full: int, lineno: int) -> int | None:
        """Apply exact cached `_PageAndResources` parse for a repeated `<header>`, `<nav>`, or
        `<footer>` block; returns new `lineno` if applied, or `None` to parse normally."""
        block = rawdata[start:end_full]
        entry = _BOILERPLATE_CACHE.get(block, False)
        if entry is False:
            sub = _PageAndResources()
            sub._use_boilerplate_cache = False
            sub.feed(block)
            sub.close()
            if (
                not sub.problems
                and not sub.stack
                and not sub.found
                and not sub.local
                and not sub.in_script
                and not sub.in_code
                and not sub._style
                and not sub._script
            ):
                entry = (
                    tuple(sub.ids),
                    tuple((h, l - 1) for h, l in sub.links),
                    tuple(sub.landmarks),
                    tuple(sub.text),
                    block.count("\n"),
                )
            else:
                entry = None
            if len(_BOILERPLATE_CACHE) >= 64:
                _BOILERPLATE_CACHE.clear()
            _BOILERPLATE_CACHE[block] = entry
        if entry is None:
            return None
        b_ids, b_links, b_landmarks, b_text, n_lines = entry
        if b_ids and not self.ids.isdisjoint(b_ids):
            return None
        if b_ids:
            self.ids.update(b_ids)
        if b_links:
            self.links.extend((h, lineno + dl) for h, dl in b_links)
        if b_landmarks:
            self.landmarks.extend(b_landmarks)
        if b_text:
            self.text.extend(b_text)
        return lineno + n_lines

    def goahead(self, end):
        if not self.convert_charrefs:
            return super().goahead(end)
        rawdata = self.rawdata
        n = len(rawdata)
        i = 0
        find = rawdata.find
        lineno = self.lineno
        stack = self.stack
        stack_append = self._stack_append
        stack_pop = self._stack_pop
        links_append = self._links_append
        text_append = self._text_append
        ids = self.ids
        ids_add = ids.add
        problems_append = self.problems.append
        plain_start = _PLAIN_START_TAGS
        plain_end = _PLAIN_END_TAGS
        starttagopen = _STARTTAGOPEN
        in_code = self.in_code
        in_script = self.in_script
        # Whole-buffer invariants computed once per `goahead`: if none of `{{`, `{%`, `%}` or a
        # brace entity occurs anywhere in `rawdata`, then `_no_unrendered_span(rawdata, a, b)` is
        # identically True for every slice `[a:b]` without rescanning each block 4-5 times.
        page_safe_unrendered = (
            "{{" not in rawdata
            and "{%" not in rawdata
            and "%}" not in rawdata
            and ("&" not in rawdata or _BRACE_ENTITY_RE.search(rawdata) is None)
        )
        page_has_hash_main = 'href="#main"' in rawdata
        page_has_a_class = '<a class="' in rawdata

        while i < n:
            if self.cdata_elem:
                m = self.interesting.search(rawdata, i)
                if not m:
                    break
                j = m.start()
                if i < j:
                    chunk = rawdata[i:j]
                    self.lineno = lineno
                    self.handle_data(unescape(chunk) if (self._escapable and "&" in chunk) else chunk)
                    if "\n" in chunk:
                        lineno += chunk.count("\n")
                    i = j
                self.lineno = lineno
                k = self.parse_endtag(i)
                if k < 0:
                    self.rawdata = rawdata[i:]
                    return super().goahead(end)
                if "\n" in rawdata[i:k]:
                    lineno += rawdata.count("\n", i, k)
                in_code = self.in_code
                in_script = self.in_script
                i = k
                continue
            j = find("<", i)
            if j < 0:
                if not end:
                    self.lineno = lineno
                    self.rawdata = rawdata[i:]
                    return super().goahead(end)
                j = n
            if i < j:
                if self._style or self._script:
                    chunk = rawdata[i:j]
                    self.lineno = lineno
                    self.handle_data(unescape(chunk) if "&" in chunk else chunk)
                    if "\n" in chunk:
                        lineno += chunk.count("\n")
                elif not in_script and not in_code:
                    chunk = rawdata[i:j]
                    text_append(unescape(chunk) if "&" in chunk else chunk)
                    if "\n" in chunk:
                        lineno += chunk.count("\n")
                else:
                    if find("\n", i, j) >= 0:
                        lineno += rawdata.count("\n", i, j)
                i = j
                if i == n:
                    break
            nxt = rawdata[i + 1 : i + 2]
            if nxt == "/":
                gt = find(">", i + 2)
                if gt > i + 2:
                    tag = rawdata[i + 2 : gt]
                    if tag in plain_end and stack and stack[-1][0] == tag:
                        self._style = False
                        self._script = False
                        stack_pop()
                        i = gt + 1
                        continue
                    if (tag == "code" or tag == "pre") and stack and stack[-1][0] == tag:
                        self._style = False
                        self._script = False
                        if in_code:
                            in_code -= 1
                            self.in_code = in_code
                        stack_pop()
                        i = gt + 1
                        continue
                self.lineno = lineno
                k = self.parse_endtag(i)
                if k < 0:
                    self.rawdata = rawdata[i:]
                    return super().goahead(end)
                if "\n" in rawdata[i:k]:
                    lineno += rawdata.count("\n", i, k)
                in_code = self.in_code
                in_script = self.in_script
                i = k
                continue
            if "a" <= nxt <= "z":
                gt = find(">", i + 1)
                if gt > i + 1:
                    inner = rawdata[i + 1 : gt]
                    if inner in plain_start:
                        self._style = False
                        self._script = False
                        if inner == "footer" and not in_script and not in_code and self._use_boilerplate_cache:
                            end_ft = find("</footer>", gt + 1)
                            if end_ft > gt + 1 and find("<footer", gt + 1, end_ft) < 0:
                                new_ln = self._try_boilerplate(rawdata, i, end_ft + 9, lineno)
                                if new_ln is not None:
                                    lineno = new_ln
                                    i = end_ft + 9
                                    continue
                        if inner == "tbody" and not in_script and not in_code:
                            end_tb = find("</tbody>", gt + 1)
                            if end_tb > gt + 1:
                                bstart = gt + 1
                                if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_tb)) and _TBODY_ROWS_RE.match(rawdata, bstart, end_tb) is not None:
                                    blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_tb, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                    if blk_links is not None:
                                        if blk_links:
                                            self.links.extend(blk_links)
                                        lineno = new_lineno
                                        text_append(" ")
                                        i = end_tb + 8
                                        continue
                        if inner == "p" and not in_script and not in_code:
                            if rawdata.startswith("</p>", gt + 1):
                                i = gt + 5
                                continue
                            end_p = find("</p>", gt + 1)
                            if end_p > gt + 1:
                                bstart = gt + 1
                                if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_p)) and _SAFE_P_INLINE_RE.match(rawdata, bstart, end_p) is not None:
                                    blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_p, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                    if blk_links is not None:
                                        if blk_links:
                                            self.links.extend(blk_links)
                                        lineno = new_lineno
                                        text_append(" ")
                                        i = end_p + 4
                                        continue
                        if inner == "tr" and not in_script and not in_code:
                            end_tr = find("</tr>", gt + 1)
                            if end_tr > gt + 1:
                                bstart = gt + 1
                                if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_tr)) and _TR_CELLS_RE.match(rawdata, bstart, end_tr) is not None:
                                    blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_tr, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                    if blk_links is not None:
                                        if blk_links:
                                            self.links.extend(blk_links)
                                        lineno = new_lineno
                                        text_append(" ")
                                        i = end_tr + 5
                                        continue
                        if inner == "ul" and not in_script and not in_code:
                            end_ul = find("</ul>", gt + 1)
                            if end_ul > gt + 1:
                                bstart = gt + 1
                                if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_ul)) and _UL_SAFE_LIST_RE.match(rawdata, bstart, end_ul) is not None:
                                    blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_ul, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                    if blk_links is not None:
                                        if blk_links:
                                            self.links.extend(blk_links)
                                        lineno = new_lineno
                                        text_append(" ")
                                        i = end_ul + 5
                                        continue
                        if (inner == "li" or inner == "td") and not in_script and not in_code and rawdata.startswith('<a href="', gt + 1):
                            a_gt = find(">", gt + 10)
                            if a_gt > gt + 10:
                                inner_a = rawdata[gt + 2 : a_gt]
                                if "<" not in inner_a and "'" not in inner_a and "\n" not in inner_a:
                                    q2 = inner_a.find('"', 8)
                                    ok_a = q2 == len(inner_a) - 1 or (
                                        q2 > 8
                                        and inner_a.startswith(' title="', q2 + 1)
                                        and inner_a.endswith('"')
                                        and inner_a.find('"', q2 + 9) == len(inner_a) - 1
                                    )
                                    if ok_a:
                                        href = inner_a[8:q2]
                                        if "&" not in href:
                                            lt2 = find("<", a_gt + 1)
                                            if lt2 >= a_gt + 1 and rawdata.startswith("</a>", lt2):
                                                after_a = lt2 + 4
                                                lt3 = find("<", after_a)
                                                close_tag = "</li>" if inner == "li" else "</td>"
                                                if lt3 >= after_a and rawdata.startswith(close_tag, lt3):
                                                    if href == "#main":
                                                        self.landmarks.append(("a", None, None, None))
                                                    links_append((href, lineno))
                                                    if lt2 > a_gt + 1:
                                                        chunk = rawdata[a_gt + 1 : lt2]
                                                        text_append(unescape(chunk) if "&" in chunk else chunk)
                                                        if "\n" in chunk:
                                                            lineno += chunk.count("\n")
                                                    if lt3 > after_a:
                                                        chunk2 = rawdata[after_a:lt3]
                                                        text_append(unescape(chunk2) if "&" in chunk2 else chunk2)
                                                        if "\n" in chunk2:
                                                            lineno += chunk2.count("\n")
                                                    i = lt3 + 5
                                                    continue
                                                # Common 2-link derived-cell list item:
                                                # `<li><a href="...">X</a>: <a href="...">prop</a> </li>`
                                                if inner == "li" and lt3 >= after_a and rawdata.startswith('<a href="', lt3):
                                                    a2_gt = find(">", lt3 + 9)
                                                    if a2_gt > lt3 + 9:
                                                        inner_a2 = rawdata[lt3 + 1 : a2_gt]
                                                        if (
                                                            inner_a2.endswith('"')
                                                            and inner_a2.find('"', 8) == len(inner_a2) - 1
                                                            and "<" not in inner_a2
                                                            and "'" not in inner_a2
                                                            and "\n" not in inner_a2
                                                            and "&" not in inner_a2
                                                        ):
                                                            lt4 = find("<", a2_gt + 1)
                                                            if lt4 >= a2_gt + 1 and rawdata.startswith("</a>", lt4):
                                                                after_a2 = lt4 + 4
                                                                lt5 = find("<", after_a2)
                                                                if lt5 >= after_a2 and rawdata.startswith("</li>", lt5):
                                                                    href2 = inner_a2[8:-1]
                                                                    if href == "#main":
                                                                        self.landmarks.append(("a", None, None, None))
                                                                    links_append((href, lineno))
                                                                    if lt2 > a_gt + 1:
                                                                        chunk = rawdata[a_gt + 1 : lt2]
                                                                        text_append(unescape(chunk) if "&" in chunk else chunk)
                                                                        if "\n" in chunk:
                                                                            lineno += chunk.count("\n")
                                                                    if lt3 > after_a:
                                                                        chunk2 = rawdata[after_a:lt3]
                                                                        text_append(unescape(chunk2) if "&" in chunk2 else chunk2)
                                                                        if "\n" in chunk2:
                                                                            lineno += chunk2.count("\n")
                                                                    if href2 == "#main":
                                                                        self.landmarks.append(("a", None, None, None))
                                                                    links_append((href2, lineno))
                                                                    if lt4 > a2_gt + 1:
                                                                        chunk3 = rawdata[a2_gt + 1 : lt4]
                                                                        text_append(unescape(chunk3) if "&" in chunk3 else chunk3)
                                                                        if "\n" in chunk3:
                                                                            lineno += chunk3.count("\n")
                                                                    if lt5 > after_a2:
                                                                        chunk4 = rawdata[after_a2:lt5]
                                                                        text_append(unescape(chunk4) if "&" in chunk4 else chunk4)
                                                                        if "\n" in chunk4:
                                                                            lineno += chunk4.count("\n")
                                                                    i = lt5 + 5
                                                                    continue
                        stack_append((inner, lineno))
                        i = gt + 1
                        continue
                    if inner == "code" or inner == "pre":
                        self._style = False
                        self._script = False
                        if inner == "code":
                            end_code = find("</code>", gt + 1)
                            if end_code >= gt + 1:
                                bstart = gt + 1
                                if find("<", bstart, end_code) < 0:
                                    if find("\n", bstart, end_code) >= 0:
                                        lineno += rawdata.count("\n", bstart, end_code)
                                    i = end_code + 7
                                    continue
                                if in_code >= 1 and _CODE_FULL_RE.match(rawdata, bstart, end_code) is not None:
                                    if find("<a ", bstart, end_code) < 0:
                                        if find("\n", bstart, end_code) >= 0:
                                            lineno += rawdata.count("\n", bstart, end_code)
                                        i = end_code + 7
                                        continue
                                    cur_line = lineno
                                    found_links: list[tuple[str, int]] = []
                                    ok_block = True
                                    prev = bstart
                                    count_nl = rawdata.count
                                    code_rx = _SIMPLE_A_HREF if (not page_has_a_class or find('<a class="', bstart, end_code) < 0) else _FAST_A_HREF
                                    for m in code_rx.finditer(rawdata, bstart, end_code):
                                        href = m.group(1)
                                        if page_has_hash_main and href == "#main":
                                            ok_block = False
                                            break
                                        pos = m.start()
                                        cur_line += count_nl("\n", prev, pos)
                                        prev = pos
                                        found_links.append((href, cur_line))
                                    if ok_block:
                                        self.links.extend(found_links)
                                        lineno = cur_line + count_nl("\n", prev, end_code)
                                        i = end_code + 7
                                        continue
                        stack_append((inner, lineno))
                        in_code += 1
                        self.in_code = in_code
                        i = gt + 1
                        continue
                    if inner == "br":
                        self._style = False
                        self._script = False
                        i = gt + 1
                        continue
                    if inner.startswith("a ") and "<" not in inner and "'" not in inner and "\n" not in inner:
                        if inner.startswith('a href="'):
                            q2 = inner.find('"', 8)
                            ok_a = (
                                q2 == len(inner) - 1
                                or (
                                    q2 > 8
                                    and inner.startswith(' title="', q2 + 1)
                                    and inner.endswith('"')
                                    and inner.find('"', q2 + 9) == len(inner) - 1
                                )
                            )
                            if ok_a:
                                href = inner[8:q2]
                                if "&" not in href:
                                    if href == "#main":
                                        self.landmarks.append(("a", None, None, None))
                                    links_append((href, lineno))
                                    self._style = False
                                    self._script = False
                                    body_start = gt + 1
                                    lt2 = find("<", body_start)
                                    if lt2 >= body_start and rawdata.startswith("</a>", lt2):
                                        if not in_script and not in_code:
                                            if lt2 > body_start:
                                                chunk = rawdata[body_start:lt2]
                                                text_append(unescape(chunk) if "&" in chunk else chunk)
                                                if "\n" in chunk:
                                                    lineno += chunk.count("\n")
                                        elif find("\n", body_start, lt2) >= 0:
                                            lineno += rawdata.count("\n", body_start, lt2)
                                        i = lt2 + 4
                                        continue
                                    stack_append(("a", lineno))
                                    i = body_start
                                    continue
                        elif inner.startswith('a class="'):
                            q2 = inner.find('"', 9)
                            if q2 > 9 and inner.startswith(' href="', q2 + 1) and inner.endswith('"') and inner.find('"', q2 + 8) == len(inner) - 1:
                                href = inner[q2 + 8 : -1]
                                if "&" not in href:
                                    if href == "#main":
                                        cls_s = inner[9:q2]
                                        self.landmarks.append(("a", None, None, cls_s if "&" not in cls_s else unescape(cls_s)))
                                    links_append((href, lineno))
                                    self._style = False
                                    self._script = False
                                    body_start = gt + 1
                                    lt2 = find("<", body_start)
                                    if lt2 >= body_start and rawdata.startswith("</a>", lt2):
                                        if not in_script and not in_code:
                                            if lt2 > body_start:
                                                chunk = rawdata[body_start:lt2]
                                                text_append(unescape(chunk) if "&" in chunk else chunk)
                                                if "\n" in chunk:
                                                    lineno += chunk.count("\n")
                                        elif find("\n", body_start, lt2) >= 0:
                                            lineno += rawdata.count("\n", body_start, lt2)
                                        i = lt2 + 4
                                        continue
                                    stack_append(("a", lineno))
                                    i = body_start
                                    continue
                    sp = inner.find(" ")
                    if sp > 0:
                        tag = inner[:sp]
                        rest = inner[sp + 1 :]
                        if tag == "nav" and not in_script and not in_code and self._use_boilerplate_cache and rest.startswith('id="site-nav"'):
                            end_nav = find("</nav>", gt + 1)
                            if end_nav > gt + 1 and find("<nav", gt + 1, end_nav) < 0:
                                new_ln = self._try_boilerplate(rawdata, i, end_nav + 6, lineno)
                                if new_ln is not None:
                                    lineno = new_ln
                                    i = end_nav + 6
                                    continue
                        if tag == "header" and not in_script and not in_code and self._use_boilerplate_cache and rest == 'class="site-header"':
                            end_hdr = find("</header>", gt + 1)
                            if end_hdr > gt + 1 and find("<header", gt + 1, end_hdr) < 0:
                                new_ln = self._try_boilerplate(rawdata, i, end_hdr + 9, lineno)
                                if new_ln is not None:
                                    lineno = new_ln
                                    i = end_hdr + 9
                                    continue
                        if tag == "pre":
                            if (
                                rest.startswith('class="')
                                and rest.endswith('"')
                                and rest.find('"', 7) == len(rest) - 1
                                and "<" not in rest
                                and "'" not in rest
                                and "\n" not in rest
                            ):
                                self._style = False
                                self._script = False
                                stack_append(("pre", lineno))
                                in_code += 1
                                self.in_code = in_code
                                i = gt + 1
                                continue
                        elif tag in plain_start and "<" not in rest and "'" not in rest and "\n" not in rest:
                            if rest.startswith('data-filter-group aria-labelledby="') and rest.endswith('"') and rest.find('"', 35) == len(rest) - 1:
                                self._style = False
                                self._script = False
                                stack_append((tag, lineno))
                                i = gt + 1
                                continue
                            q1 = rest.find('"')
                            if q1 > 0 and rest.endswith('"'):
                                q2 = rest.find('"', q1 + 1)
                                if q2 == len(rest) - 1:
                                    attr = rest[:q1]
                                    if attr in ("class=", "scope=", "data-filter=", "aria-labelledby=", "aria-hidden="):
                                        self._style = False
                                        self._script = False
                                        if not in_script and not in_code:
                                            if tag == "span":
                                                lt2 = find("<", gt + 1)
                                                if lt2 >= gt + 1 and rawdata.startswith("</span>", lt2):
                                                    if lt2 > gt + 1:
                                                        chunk = rawdata[gt + 1 : lt2]
                                                        text_append(unescape(chunk) if "&" in chunk else chunk)
                                                        if "\n" in chunk:
                                                            lineno += chunk.count("\n")
                                                    i = lt2 + 7
                                                    continue
                                            elif tag == "ul" and attr == "class=":
                                                end_ul = find("</ul>", gt + 1)
                                                if end_ul > gt + 1:
                                                    bstart = gt + 1
                                                    if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_ul)) and _UL_SAFE_LIST_RE.match(rawdata, bstart, end_ul) is not None:
                                                        blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_ul, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                                        if blk_links is not None:
                                                            if blk_links:
                                                                self.links.extend(blk_links)
                                                            lineno = new_lineno
                                                            text_append(" ")
                                                            i = end_ul + 5
                                                            continue
                                            elif tag == "p" and rest == 'class="combo-values"':
                                                end_p = find("</p>", gt + 1)
                                                if end_p > gt + 1:
                                                    bstart = gt + 1
                                                    if (
                                                        find("\n", bstart, end_p) < 0
                                                        and (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_p))
                                                        and _COMBO_VALUES_RE.match(rawdata, bstart, end_p) is not None
                                                    ):
                                                        text_append(" ")
                                                        i = end_p + 4
                                                        continue
                                            elif tag == "p" and attr == "class=":
                                                end_p = find("</p>", gt + 1)
                                                if end_p > gt + 1:
                                                    bstart = gt + 1
                                                    if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_p)) and _SAFE_P_INLINE_RE.match(rawdata, bstart, end_p) is not None:
                                                        blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_p, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                                        if blk_links is not None:
                                                            if blk_links:
                                                                self.links.extend(blk_links)
                                                            lineno = new_lineno
                                                            text_append(" ")
                                                            i = end_p + 4
                                                            continue
                                            elif tag == "details" and rest == 'class="derivation"':
                                                end_det = find("</details>", gt + 1)
                                                if end_det > gt + 1:
                                                    bstart = gt + 1
                                                    if page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_det):
                                                        dm = _DERIVATION_FULL_RE.match(rawdata, bstart, end_det)
                                                        if dm is not None:
                                                            blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_det, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                                            if blk_links is not None:
                                                                hid = dm.group(2)
                                                                if hid in ids:
                                                                    h_line = lineno + rawdata.count("\n", bstart, dm.start(2))
                                                                    problems_append(f"line {h_line}: duplicate id {hid!r}")
                                                                ids_add(hid)
                                                                if blk_links:
                                                                    self.links.extend(blk_links)
                                                                lineno = new_lineno
                                                                text_append(" ")
                                                                i = end_det + 10
                                                                continue
                                            elif tag == "tr" and (attr == "data-filter=" or attr == "class="):
                                                end_tr = find("</tr>", gt + 1)
                                                if end_tr > gt + 1:
                                                    bstart = gt + 1
                                                    if (page_safe_unrendered or _no_unrendered_span(rawdata, bstart, end_tr)) and _TR_CELLS_RE.match(rawdata, bstart, end_tr) is not None:
                                                        blk_links, new_lineno = _scan_safe_block_links(rawdata, bstart, end_tr, lineno, has_hash_main=page_has_hash_main, has_a_class=page_has_a_class)
                                                        if blk_links is not None:
                                                            if blk_links:
                                                                self.links.extend(blk_links)
                                                            lineno = new_lineno
                                                            text_append(" ")
                                                            i = end_tr + 5
                                                            continue
                                        if (tag == "td" or tag == "th" or tag == "li") and not in_script and not in_code and rawdata.startswith('<a href="', gt + 1):
                                            a_gt = find(">", gt + 10)
                                            if a_gt > gt + 10:
                                                inner_a = rawdata[gt + 2 : a_gt]
                                                if "<" not in inner_a and "'" not in inner_a and "\n" not in inner_a:
                                                    q2 = inner_a.find('"', 8)
                                                    ok_a = q2 == len(inner_a) - 1 or (
                                                        q2 > 8
                                                        and inner_a.startswith(' title="', q2 + 1)
                                                        and inner_a.endswith('"')
                                                        and inner_a.find('"', q2 + 9) == len(inner_a) - 1
                                                    )
                                                    if ok_a:
                                                        href = inner_a[8:q2]
                                                        if "&" not in href:
                                                            lt2 = find("<", a_gt + 1)
                                                            if lt2 >= a_gt + 1 and rawdata.startswith("</a>", lt2):
                                                                after_a = lt2 + 4
                                                                lt3 = find("<", after_a)
                                                                close_tag = "</td>" if tag == "td" else ("</th>" if tag == "th" else "</li>")
                                                                if lt3 >= after_a and rawdata.startswith(close_tag, lt3):
                                                                    if href == "#main":
                                                                        self.landmarks.append(("a", None, None, None))
                                                                    links_append((href, lineno))
                                                                    if lt2 > a_gt + 1:
                                                                        chunk = rawdata[a_gt + 1 : lt2]
                                                                        text_append(unescape(chunk) if "&" in chunk else chunk)
                                                                        if "\n" in chunk:
                                                                            lineno += chunk.count("\n")
                                                                    if lt3 > after_a:
                                                                        chunk2 = rawdata[after_a:lt3]
                                                                        text_append(unescape(chunk2) if "&" in chunk2 else chunk2)
                                                                        if "\n" in chunk2:
                                                                            lineno += chunk2.count("\n")
                                                                    i = lt3 + 5
                                                                    continue
                                        stack_append((tag, lineno))
                                        i = gt + 1
                                        continue
                                    if attr == "id=" and "&" not in rest:
                                        id_val = rest[4:-1]
                                        if id_val:
                                            if id_val in ids:
                                                problems_append(f"line {lineno}: duplicate id {id_val!r}")
                                            ids_add(id_val)
                                        self._style = False
                                        self._script = False
                                        stack_append((tag, lineno))
                                        i = gt + 1
                                        continue
                                elif q2 > q1 and rest[q2 + 1 : q2 + 2] == " ":
                                    a1 = rest[:q1]
                                    part2 = rest[q2 + 2 :]
                                    if a1 == "class=" and part2 == 'aria-hidden="true"':
                                        self._style = False
                                        self._script = False
                                        if tag == "span" and not in_script and not in_code:
                                            lt2 = find("<", gt + 1)
                                            if lt2 >= gt + 1 and rawdata.startswith("</span>", lt2):
                                                if lt2 > gt + 1:
                                                    chunk = rawdata[gt + 1 : lt2]
                                                    text_append(unescape(chunk) if "&" in chunk else chunk)
                                                    if "\n" in chunk:
                                                        lineno += chunk.count("\n")
                                                i = lt2 + 7
                                                continue
                                        stack_append((tag, lineno))
                                        i = gt + 1
                                        continue
                                    if a1 == "class=" and part2.startswith('id="'):
                                        q4 = part2.find('"', 4)
                                        ok_id = (
                                            q4 == len(part2) - 1
                                            or (
                                                q4 > 4
                                                and part2.startswith(' aria-labelledby="', q4 + 1)
                                                and part2.find('"', q4 + 19) == len(part2) - 1
                                            )
                                        )
                                        if ok_id and "&" not in part2[:q4]:
                                            id_val = part2[4:q4]
                                            if id_val:
                                                if id_val in ids:
                                                    problems_append(f"line {lineno}: duplicate id {id_val!r}")
                                                ids_add(id_val)
                                            self._style = False
                                            self._script = False
                                            stack_append((tag, lineno))
                                            i = gt + 1
                                            continue
                                    elif a1 == "id=" and "&" not in rest[3:q2]:
                                        q3 = part2.find('"')
                                        if (
                                            q3 > 0
                                            and part2.find('"', q3 + 1) == len(part2) - 1
                                            and part2[:q3] in ("class=", "data-combo=", "aria-labelledby=")
                                        ):
                                            id_val = rest[4:q2]
                                            if id_val:
                                                if id_val in ids:
                                                    problems_append(f"line {lineno}: duplicate id {id_val!r}")
                                                ids_add(id_val)
                                            self._style = False
                                            self._script = False
                                            stack_append((tag, lineno))
                                            i = gt + 1
                                            continue
                self.lineno = lineno
                k = self.parse_starttag(i)
                if k < 0:
                    self.rawdata = rawdata[i:]
                    return super().goahead(end)
                if "\n" in rawdata[i:k]:
                    lineno += rawdata.count("\n", i, k)
                in_code = self.in_code
                in_script = self.in_script
                i = k
                continue
            self.lineno = lineno
            if starttagopen.match(rawdata, i):
                k = self.parse_starttag(i)
            elif rawdata.startswith("<!--", i):
                k = self.parse_comment(i)
            elif rawdata.startswith("<?", i):
                k = self.parse_pi(i)
            elif rawdata.startswith("<!", i):
                k = self.parse_html_declaration(i)
            else:
                if not in_script and not in_code:
                    text_append("<")
                k = i + 1
            if k < 0:
                self.rawdata = rawdata[i:]
                return super().goahead(end)
            if "\n" in rawdata[i:k]:
                lineno += rawdata.count("\n", i, k)
            in_code = self.in_code
            in_script = self.in_script
            i = k
        self.lineno = lineno
        self.rawdata = rawdata[i:]

    def handle_starttag(self, tag, attrs):
        lineno = self.lineno
        if not attrs:
            self._style = False
            self._script = False
            if tag in _PLAIN_START_TAGS:
                self._stack_append((tag, lineno))
                return
            if tag == "nav" or tag == "main":
                self.landmarks.append((tag, None, None, None))
            elif tag == "style":
                self._style = True
            elif tag == "script":
                self._script = True
                self.in_script = True
            elif tag == "pre" or tag == "code":
                self.in_code += 1
            if tag not in VOID:
                self._stack_append((tag, lineno))
            return
        if len(attrs) == 1:
            k0, v0 = attrs[0]
            if tag == "a" and k0 == "href":
                if v0 == "#main":
                    self.landmarks.append(("a", None, None, None))
                if v0 is not None:
                    self._links_append((v0, lineno))
                self._style = False
                self._script = False
                self._stack_append(("a", lineno))
                return
            if tag in _PLAIN_START_TAGS and (k0 == "class" or k0 == "scope" or k0 == "data-filter"):
                self._style = False
                self._script = False
                self._stack_append((tag, lineno))
                return
        id_val = href_val = src_val = aria_label = cls_val = style_val = None
        for k, v in attrs:
            if k == "id":
                id_val = v
            elif k == "href":
                href_val = v
            elif k == "src":
                src_val = v
            elif k == "aria-label":
                aria_label = v
            elif k == "class":
                cls_val = v
            elif k == "style":
                style_val = v
        if tag in ("nav", "main") or (tag == "a" and href_val == "#main"):
            self.landmarks.append((tag, id_val, aria_label, cls_val))
        if id_val:
            if id_val in self.ids:
                self.problems.append(f"line {lineno}: duplicate id {id_val!r}")
            self.ids.add(id_val)
        if href_val is not None:
            self._links_append((href_val, lineno))
        if src_val is not None:
            self._links_append((src_val, lineno))
        res_keys = _RESOURCE_ATTRS.get(tag)
        if res_keys is not None:
            a = dict(attrs)
            rels = set((a.get("rel") or "").lower().split()) if tag == "link" else None
            for k in res_keys:
                if a.get(k) and not (rels and rels <= _LINK_RELS_NOT_LOADED):
                    self._url(a[k], f"<{tag} {k}>")
            if style_val:
                for m in _CSS_URL.finditer(style_val):
                    self._url(m.group(1) or m.group(2), f"<{tag} style>")
            self._style = False
            self._script = tag == "script" and not a.get("src") and a.get("type") in (None, "", "text/javascript", "module")
        else:
            if style_val:
                for m in _CSS_URL.finditer(style_val):
                    self._url(m.group(1) or m.group(2), f"<{tag} style>")
            self._style = tag == "style"
            self._script = False
        if tag not in VOID:
            self._stack_append((tag, lineno))
        if tag == "script":
            self.in_script = True
        elif tag in ("pre", "code"):
            self.in_code += 1

    def handle_startendtag(self, tag, attrs):
        if attrs:
            lineno = self.lineno
            id_val = href_val = src_val = style_val = None
            for k, v in attrs:
                if k == "id":
                    id_val = v
                elif k == "href":
                    href_val = v
                elif k == "src":
                    src_val = v
                elif k == "style":
                    style_val = v
            if id_val:
                self.ids.add(id_val)
            if href_val is not None:
                self.links.append((href_val, lineno))
            if src_val is not None:
                self.links.append((src_val, lineno))
            res_keys = _RESOURCE_ATTRS.get(tag)
            if res_keys is not None:
                a = dict(attrs)
                rels = set((a.get("rel") or "").lower().split()) if tag == "link" else None
                for k in res_keys:
                    if a.get(k) and not (rels and rels <= _LINK_RELS_NOT_LOADED):
                        self._url(a[k], f"<{tag} {k}>")
                if style_val:
                    for m in _CSS_URL.finditer(style_val):
                        self._url(m.group(1) or m.group(2), f"<{tag} style>")
                self._style = False
                self._script = tag == "script" and not a.get("src") and a.get("type") in (None, "", "text/javascript", "module")
                return
            if style_val:
                for m in _CSS_URL.finditer(style_val):
                    self._url(m.group(1) or m.group(2), f"<{tag} style>")
        self._style = tag == "style"
        self._script = tag == "script"

    def handle_endtag(self, tag):
        self._style = False
        self._script = False
        stack = self.stack
        if tag in _PLAIN_END_TAGS and stack and stack[-1][0] == tag:
            self._stack_pop()
            return
        if (tag == "pre" or tag == "code") and self.in_code:
            self.in_code -= 1
        elif tag == "script":
            self.in_script = False
        elif tag in VOID:
            return
        if not stack:
            self.problems.append(f"line {self.lineno}: </{tag}> with nothing open")
            return
        top, line = stack[-1]
        if top != tag:
            self.problems.append(f"line {self.lineno}: </{tag}> closes <{top}> opened at line {line}")
            for i in range(len(stack) - 1, -1, -1):
                if stack[i][0] == tag:
                    del stack[i:]
                    break
            return
        self._stack_pop()

    def handle_data(self, data):
        if not self.in_script and not self.in_code:
            self._text_append(data)
        if self._style or self._script:
            if self._style:
                for m in _CSS_URL.finditer(data):
                    self._url(m.group(1) or m.group(2), "<style>")
            else:
                for m in _SCRIPT_URL.finditer(data):
                    self.found.append((self.lineno, f"URL in an inline script {m.group(0)!r}"))


def internal_links(out: Path) -> dict[Path, list[str]]:
    """Every page's internal (scheme-less) links, for tests."""
    out = out.resolve()
    return {p: [h for h, _ in parse_page(p).links if not urlsplit(h).scheme]
            for p in sorted(out.rglob("*.html"))}
