"""The Rust page scanner (``_query.scan_html``) against its reference, ``html.parser`` driving the
site check's handlers (``check._PageAndResources``): on any page it either gives exactly the same
scan or hands the page back (returns None)."""

from __future__ import annotations

import random
from html.parser import HTMLParser

import pytest

from topology_by_example.site import check

PAGE = ('<!DOCTYPE html>\n<html lang="en"><head><meta charset="utf-8"><title>A &amp; B</title>\n'
        '<script>document.documentElement.classList.add("js")</script>\n'
        '<link rel="stylesheet" href="static/site.css"></head>\n<body><a class="skip" href="#main">Skip</a>\n'
        '<nav id="site-nav" aria-label="Site"><a href="index.html">Home</a></nav>\n'
        '<main id="main"><h1 id="t">T</h1><p>See <a href="x.html#y&amp;z">x</a>.</p>\n'
        '<pre><code><span class="lk">theorem</span> {{r}}</code></pre>\n'
        '<math><mi>x</mi><mspace width="1em"/></math><img src="a.png" alt="">\n'
        '</main></body></html>\n')


class _Plain(check._PageAndResources):
    """The handlers driven by ``html.parser`` itself, tag by tag, with none of the short cuts by
    which ``_PageAndResources`` reads whole blocks at once."""

    goahead = HTMLParser.goahead


def reference(text: str, resources: bool) -> check.PageScan:
    """The scan with ``html.parser``; the site check's own Python scan must be the same."""
    page = _Plain() if resources else check._Page()
    page.feed(text)
    page.close()
    page.problems += [f"line {line}: <{tag}> is never closed" for tag, line in page.stack]
    want = check.PageScan.of(page)
    assert check.PageScan.of(check._parse(text, check._PageAndResources if resources else None)) == want, text
    return want


def native(text: str, resources: bool) -> check.PageScan | None:
    page = check._native_parse(text, resources)
    return None if page is None else check.PageScan.of(page)


@pytest.mark.parametrize("resources", [False, True])
def test_a_typical_page_is_scanned_natively_and_alike(resources):
    got = native(PAGE, resources)
    assert got is not None
    assert got == reference(PAGE, resources)


@pytest.mark.parametrize("snippet", [
    "<p id=a><p id=a></p></p>", "</p>", "<div><span></div>", "<b>", "<br/><br><hr/>",
    "<a href=x/>t</a>", "<a href='x'id=\"y\">t</a>", "<a href = \"x\" >t</a>", "<A HREF=X>t</A>",
    "<input disabled value=\"\">", "<p>a < b</p>", "<p>{{ x }}</p>",
    '<p>%</p><ul><li><a href="x">}a</a></li></ul>', '<p>%</p><ul><li><a href="x">&rbrace;a</a></li></ul>',
    "<p>{&#123; x</p>", "<code>{%</code>",
    "<script src=\"https://e.com/a.js\"></script>", "<script>var u = 'https://e.com/x';</script>",
    "<script type=\"text/plain\">https://e.com/x</script>", "<style>p { background: url(https://e.com/i.png) }</style>",
    "<p style=\"background:url('x.png')\">t</p>", "<img srcset=\"a.png 1x, https://e.com/b.png 2x\">",
    "<link rel=\"canonical\" href=\"https://e.com/\">", "<link rel=\"Stylesheet\" href=\"https://e.com/s.css\">",
    "<title>a <b> c</title>", "<textarea>&lt;x&gt;</textarea>", "<!-- c --><p>t</p><!---->",
    "<!-- a --!> b -->", "<!--> x -->", "<?xml version='1.0'?>", "<![CDATA[x]]>", "<!bogus>", "</ p>",
    "<p>x</p >", "<a href=\"x\" / >t</a>", "<a b=c=d>", "<a b==c>", "<a\x0bb=c>", "<a b=c\x1f>",
    "<a href=\"&notit;&amp;&#x41;&lt\">t</a>", "<p>&notit; &amp &#65</p>", "<script/>https://e.com/x <b>",
    "<plaintext><p>", "<p", "</", "<", "x &", "<a href=\"x", "<svg><use xlink:href=\"#i\"/></svg>",
])
@pytest.mark.parametrize("resources", [False, True])
def test_snippets(snippet, resources):
    got = native(snippet, resources)
    if got is not None:
        assert got == reference(snippet, resources)


_TOKENS = ["<a", "<p", "<div", "<span", "<script", "<style", "<title", "<pre", "<code", "<nav", "<main", "<img",
           "<br", "<link", "</a>", "</p>", "</div>", "</span>", "</script>", "</style>", "</title>", "</pre>",
           "</code>", "</nav>", "</main>", "</A>", ">", "/>", " ", "\n", "\t", " id=", " href=", " src=",
           " class=", " aria-label=", " rel=", " style=", " type=", " srcset=", "=", '"', "'", "x", "#main",
           "Site", "site-nav", "main", "https://e.com/a", "url(x.png)", "stylesheet", "canonical", "{{", "{%",
           "%}", " r", "{", "%", "}", "&amp;", "&lt;", "&#123;", "&notit;", "&", "<!--", "-->", "--!>", "<!DOCTYPE html>",
           "<!", "<?", "<", "/", "\x0b", "\xa0", "é", "</ p>"]


@pytest.mark.parametrize("seed", range(10))
def test_random_markup(seed):
    rng = random.Random(seed)
    handled = 0
    for _ in range(2000):
        text = "".join(rng.choice(_TOKENS) for _ in range(rng.randint(1, 40)))
        for resources in (False, True):
            got = native(text, resources)
            if got is not None:
                handled += 1
                assert got == reference(text, resources), text
    # most of this soup is malformed, but the scanner must not give up on all of it
    assert handled > 200


_TAGS = ["a", "p", "div", "span", "nav", "main", "pre", "code", "script", "style", "title", "img", "br",
         "link", "math", "mi", "use", "Section", "details", "summary"]
_ATTRS = ["id", "href", "src", "class", "aria-label", "rel", "style", "type", "srcset", "xlink:href", "data-x",
          "disabled", "ID", "Href"]
_TEXT = ["x", " ", "\n", "&amp;", "&lt;b&gt;", "&#123;", "&#x7b;", "&notit;", "&amp", "{{ y }}", "{%", "%}", "é",
         "https://e.com/p", "url(https://e.com/i.png)", "@import 'https://e.com/c.css'", "#main", "main",
         "site-nav", "Site", "stylesheet", "canonical next", "module", "text/javascript", "a.png 1x, b.png 2x",
         "'", '"', ">", "=", "/",
         # (template syntax left in the text may be split between pieces of text)
         "{", "{{", "%", "}", "_", "1"]


def _value(rng: random.Random) -> str:
    v = "".join(rng.choice(_TEXT) for _ in range(rng.randint(0, 3)))
    q = rng.choice(['"', "'", ""])
    if q:
        return q + v.replace(q, "") + q
    bare = "".join(c for c in v if c not in " \n\t\r\f>'\"=") or "v"
    return bare


def _element(rng: random.Random, depth: int) -> str:
    tag = rng.choice(_TAGS)
    attrs = "".join(f" {rng.choice(_ATTRS)}" + (f"={_value(rng)}" if rng.random() < 0.8 else "")
                    for _ in range(rng.randint(0, 3)))
    if rng.random() < 0.15:
        return f"<{tag}{attrs}/>"
    if tag.lower() in ("script", "style", "title"):
        inner = "".join(rng.choice(_TEXT) for _ in range(rng.randint(0, 4))).replace("<", "")
    else:
        inner = "".join(_element(rng, depth + 1) if depth < 4 and rng.random() < 0.4 else rng.choice(_TEXT)
                        for _ in range(rng.randint(0, 4)))
    close = "" if rng.random() < 0.05 else f"</{rng.choice([tag, tag.upper(), 'span'] if rng.random() < 0.1 else [tag])}>"
    return f"<{tag}{attrs}>{inner}{close}"


def _scan_read_exact(fd: int, n: int) -> bytes:
    import os

    buf = bytearray()
    while len(buf) < n:
        chunk = os.read(fd, n - len(buf))
        if not chunk:
            return bytes(buf)
        buf.extend(chunk)
    return bytes(buf)


def _scan_write_all(fd: int, data: bytes) -> None:
    import os

    view = memoryview(data)
    while view:
        written = os.write(fd, view)
        view = view[written:]


class _ScanPool:
    """Module-scoped persistent forked workers for random HTML scanner fuzz checks."""

    def __init__(self, n_workers: int) -> None:
        import os
        import struct

        self.workers: list[tuple[int, int, int]] = []
        for idx in range(n_workers):
            in_r, in_w = os.pipe()
            out_r, out_w = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(in_w)
                os.close(out_r)
                for _, p_in_w, p_out_r in self.workers:
                    os.close(p_in_w)
                    os.close(p_out_r)
                try:
                    while True:
                        hdr = _scan_read_exact(in_r, 5)
                        if len(hdr) < 5:
                            break
                        tag, seed = struct.unpack("!BI", hdr)
                        try:
                            if tag == 0:
                                rng = random.Random(seed)
                                handled = total = 0
                                for _ in range(500):
                                    text = "<!DOCTYPE html>\n" + "".join(_element(rng, 0) for _ in range(rng.randint(1, 6)))
                                    for resources in (False, True):
                                        total += 1
                                        got = native(text, resources)
                                        if got is not None:
                                            handled += 1
                                            assert got == reference(text, resources), text
                                resp = f"OK:{handled}:{total}".encode("ascii")
                            else:
                                rng = random.Random(seed)
                                pieces = ["{", "{{", "%", "}", "_", " ", "\n", "\x1c", "\u2003", "a", "1", "<b>", "</b>",
                                          "<code>", "</code>", "&#123;", "&amp;", "<i>x</i>"]
                                compared = left = 0
                                for k in range(8000):
                                    text = "".join(rng.choice(pieces) for _ in range(rng.randint(1, 9)))
                                    if k % n_workers != idx:
                                        continue
                                    got = native(text, False)
                                    if got is not None:
                                        want = reference(text, False)
                                        assert got == want, repr(text)
                                        compared += 1
                                        left += "unrendered template syntax in the text" in want.problems
                                resp = f"OK:{compared}:{left}".encode("ascii")
                        except BaseException as exc:
                            resp = f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                        _scan_write_all(out_w, struct.pack("!I", len(resp)) + resp)
                finally:
                    os.close(in_r)
                    os.close(out_w)
                    os._exit(0)
            os.close(in_r)
            os.close(out_w)
            self.workers.append((pid, in_w, out_r))
        self._page_results: dict[int, tuple[int, int, str]] = {}

    def run_page_seeds(self, seeds: list[int]) -> None:
        import select
        import struct

        todo = [s for s in seeds if s not in self._page_results]
        if not todo:
            return
        in_flight: dict[int, tuple[int, int]] = {}
        next_idx = 0

        def dispatch(w_idx: int) -> None:
            nonlocal next_idx
            if next_idx >= len(todo):
                return
            seed = todo[next_idx]
            next_idx += 1
            _, in_w, out_r = self.workers[w_idx]
            _scan_write_all(in_w, struct.pack("!BI", 0, seed))
            in_flight[out_r] = (w_idx, seed)

        for w_idx in range(min(len(self.workers), len(todo))):
            dispatch(w_idx)

        while in_flight:
            ready, _, _ = select.select(list(in_flight), [], [])
            for out_r in ready:
                w_idx, seed = in_flight.pop(out_r)
                hdr = _scan_read_exact(out_r, 4)
                if len(hdr) < 4:
                    self._page_results[seed] = (0, 0, "worker exited unexpectedly")
                else:
                    (size,) = struct.unpack("!I", hdr)
                    msg_str = _scan_read_exact(out_r, size).decode("utf-8", errors="replace")
                    if msg_str.startswith("OK:"):
                        _, x, y = msg_str.split(":")
                        self._page_results[seed] = (int(x), int(y), "")
                    else:
                        self._page_results[seed] = (0, 0, msg_str)
                dispatch(w_idx)

    def run_page_seed(self, seed: int) -> tuple[int, int]:
        if seed not in self._page_results:
            self.run_page_seeds([seed])
        a, b, err = self._page_results[seed]
        if err:
            raise AssertionError(err)
        return a, b

    def run(self, tag: int, seed: int) -> tuple[int, int]:
        import struct

        msg = struct.pack("!BI", tag, seed)
        for _, in_w, _ in self.workers:
            _scan_write_all(in_w, msg)
        a_sum = b_sum = 0
        errors: list[str] = []
        for _, _, out_r in self.workers:
            hdr = _scan_read_exact(out_r, 4)
            if len(hdr) < 4:
                errors.append("worker exited unexpectedly")
                continue
            (size,) = struct.unpack("!I", hdr)
            msg_str = _scan_read_exact(out_r, size).decode("utf-8", errors="replace")
            if msg_str.startswith("OK:"):
                _, x, y = msg_str.split(":")
                a_sum += int(x)
                b_sum += int(y)
            else:
                errors.append(msg_str)
        if errors:
            raise AssertionError("; ".join(errors))
        return a_sum, b_sum

    def close(self) -> None:
        import os

        for _, in_w, _ in self.workers:
            os.close(in_w)
        for pid, _, out_r in self.workers:
            os.close(out_r)
            os.waitpid(pid, 0)
        self.workers.clear()


@pytest.fixture(scope="module")
def _scan_pool(request):
    import os

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers <= 1 or not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        yield None
        return
    pool = _ScanPool(n_workers)
    selected_seeds = [
        item.callspec.params["seed"]
        for item in request.session.items
        if item.originalname == "test_random_pages"
        and hasattr(item, "callspec")
        and "seed" in item.callspec.params
    ]
    if len(selected_seeds) > 1:
        pool.run_page_seeds(selected_seeds)
    try:
        yield pool
    finally:
        pool.close()


@pytest.mark.parametrize("seed", range(10))
def test_random_pages(seed, _scan_pool):
    if _scan_pool is not None:
        handled, total = _scan_pool.run_page_seed(seed)
    else:
        rng = random.Random(seed)
        handled = total = 0
        for _ in range(500):
            text = "<!DOCTYPE html>\n" + "".join(_element(rng, 0) for _ in range(rng.randint(1, 6)))
            for resources in (False, True):
                total += 1
                got = native(text, resources)
                if got is not None:
                    handled += 1
                    assert got == reference(text, resources), text
    # (an unclosed title, style or script swallows the rest of the page: those go to html.parser)
    assert handled > 0.8 * total


def _inline(rng: random.Random) -> str:
    text = lambda: "".join(rng.choice(["x", " ", "\n", "1", "a > b", "&amp;", "&", "brace;", "&rbrace;", "&#123;",
                                       "{", "{{", "}", "%", "{%", "%}"]) for _ in range(rng.randint(0, 2)))
    hidden = ' aria-hidden="true"'
    out = text()
    for _ in range(rng.randint(0, 2)):
        out += rng.choice([
            f'<span class="k">{text()}<span aria-hidden="true">{{</span></span>', f"<sub>{text()}</sub>",
            f'<span class="k"{rng.choice(["", hidden])}>{text()}<span{rng.choice([hidden, " class=k", """ class="k" """])}>'
            f'{text()}</span>{text()}</span>', f"<span{hidden}>{text()}<span{hidden}>{text()}</span></span>",
            f'<a class="c" href="p.html" title="t">{text()}<b>x</b></a>', f'<a href="a.html">{text()}</a>',
            # (and what the short cuts must leave alone)
            rng.choice(['<a href="#main">m</a>', '<a href="x?a&amp;b">x</a>', "<code>{{x</code>", "<br>", "</b>",
                        '<b id="a">x</b>', "<b><i>x</i></b>", "<!-- c -->", '<img src="https://e.com/i.png">']),
        ]) + text()
    return out


def _block(rng: random.Random) -> str:
    """A block of a kind that ``_PageAndResources`` reads at once, or some text."""
    gap = lambda: rng.choice(["", " ", "\n"])
    kind = rng.randrange(11)
    if kind == 6:  # (a page's header, navigation and footer: each is taken apart once and kept)
        tag, start = rng.choice([("header", '<header class="site-header">'), ("nav", '<nav id="site-nav" aria-label="s">'),
                                 ("nav", '<nav id="site-nav">'), ("footer", "<footer>")])
        inside = rng.choice(["x", "{", '\n<a href="a.html">x</a>\n', '<a href="#main">m</a>', '<p id="a">{%</p>', "</b>",
                             '<b style="background:url(https://e.com/i.png)">x</b>', "<code>{{</code>", "<b>",
                             '<img src="b.png">', '<b id="a">x</b><b id="a">y</b>', "<nav>x</nav>", "<footer>x</footer>", ""])
        return f"{start}{inside}</{tag}>"
    if kind == 7:
        return f"""<p{rng.choice(['', ' class="q"', ' class="note"', ' id="p"'])}>{_inline(rng)}</p>"""
    if kind == 8:
        text = rng.choice(["", "{", "%}", "&#123;", "&amp;", "a\nb", "x<b>{</b>"])
        return rng.choice([f"<code>{text}</code>", f'<span class="q">{text}</span>', f'<span aria-hidden="true">{text}</span>',
                           f'<span class="q" aria-hidden="true">{text}</span>', f"<pre>{text}<code>{text}</code></pre>"])
    if kind == 5:
        items = "".join(f"""<li{rng.choice(['', ' class="q"', ' data-filter="a b"', ' id="i"'])}>{_inline(rng)}</li>{gap()}"""
                        for _ in range(rng.randint(0, 3)))
        return (f"""<ul{rng.choice(['', ' class="uses"', ' id="u"'])}>{gap()}{items}"""
                f"""{rng.choice(['', '', '', 'x', '<ul><li>x</li></ul>'])}</ul>""")
    def row() -> str:
        cells = "".join(f"<{t}>{_inline(rng)}</{t}>{gap()}" for t in rng.choices(["td", "th"], k=rng.randint(0, 3)))
        return f"""<tr{rng.choice(['', ' class="q"', ' data-filter="a b"'])}>{gap()}{cells}</tr>"""

    if kind == 0:
        return row()
    if kind == 10:
        rows = "".join(row() + gap() for _ in range(rng.randint(0, 3)))
        return f"""<tbody>{gap()}{rows}{rng.choice(['', '', '', 'x', '<tbody></tbody>'])}</tbody>"""
    if kind == 1:
        return '<p class="combo-values">' + "".join(
            f'<span class="has"><span class="sign" aria-hidden="true">+</span><span class="sr-only">{rng.choice("x{%")}'
            f"</span>{_inline(rng)}</span>{gap()}" for _ in range(rng.randint(1, 3))) + "</p>"
    if kind == 2:
        premises = "".join(f"<li>{_inline(rng)}</li>{gap()}" for _ in range(rng.randint(0, 2)))
        return (f'<details class="derivation">{gap()}<summary><h3 id="{rng.choice("abcd")}">{_inline(rng)}</h3></summary>'
                f'{gap()}<p class="how">{_inline(rng)}</p>{gap()}<ul class="{rng.choice(["premises", "cases"])}">{premises}</ul></details>')
    if kind == 3:
        return "<ul>" + "".join(f'<li><a href="{rng.choice(["a.html", "#main"])}">{_inline(rng)}</a></li>'
                                for _ in range(rng.randint(1, 3))) + "</ul>"
    if kind == 4:
        return f'<p class="{rng.choice(["how", "example"])}">{_inline(rng)}</p>'
    return rng.choice(["{", "{{", "}", "%", "x", "\n"])


def test_blocks_read_at_once():
    """Table rows and bodies, derivations and lists of every kind, which the Python scan reads by one expression each."""
    rng = random.Random(3)
    handled = left = 0
    for _ in range(6000):
        text = "<div>" + "".join(_block(rng) for _ in range(rng.randint(1, 5))) + "</div>"
        want = reference(text, True)
        got = native(text, True)
        if got is not None:
            handled += 1
            assert got == want, text
        left += "unrendered template syntax in the text" in want.problems
    assert handled > 5800 and 600 < left < 5400, (handled, left)


def test_leftover_template_syntax_random(_scan_pool):
    """The Rust scanner looks for template syntax left in a page's text as it reads the text,
    piece by piece; ``html.parser``'s scan searches the joined text with a regular expression.
    They agree where the syntax is split between elements, entities and white space."""
    if _scan_pool is not None:
        compared, left = _scan_pool.run(1, 7)
    else:
        rng = random.Random(7)
        pieces = ["{", "{{", "%", "}", "_", " ", "\n", "\x1c", "\u2003", "a", "1", "<b>", "</b>", "<code>", "</code>",
                  "&#123;", "&amp;", "<i>x</i>"]
        compared = left = 0
        for _ in range(8000):
            text = "".join(rng.choice(pieces) for _ in range(rng.randint(1, 9)))
            got = native(text, False)
            if got is not None:
                want = reference(text, False)
                assert got == want, repr(text)
                compared += 1
                left += "unrendered template syntax in the text" in want.problems
    assert compared > 6000 and 200 < left < compared - 200


_HREFS = ["a.html", "a.html#x", "a.html#nope", "sub/b.html", "sub/b.html#y", "../a.html", "../a.html#x",
          "./a.html", "sub/../a.html#x", "sub", "sub/", "missing.html", "missing.html#x", "#x", "#nope", "",
          "?q=1", "?q=1#x", "a.html?q=1#x", "https://example.org/a", "//example.org/a", "mailto:x@example.org",
          "a%2Ehtml", "a.html#%78", "/a.html", "other.html#o", "other.html#nope", "data.json#x", "link.html#x",
          "link.html#nope", "sub/deep/c.html#z", "deep/c.html", "../sub/b.html#y", "../../a.html", "sub/.html#x",
          "a.html#é", "é.html", ".", "..", "sub/b.html#"]


def test_fast_unescape_random():
    import html
    import html.parser
    rng = random.Random(0)
    atoms = ["&", "amp", "lt", "gt", "quot", "apos", "nbsp", ";", "#", "x", "X", "39", "27", "1F600", "0", "9",
             "128", "d800", "fffe", "a0", "7f", " ", "a", "=", "<", "&amp;", "&#x27;", "&lt;", "notin;", "copy",
             "é", "\n", "&#65;", "&#x41;", "00041", "&#0000065;"]
    handled = 0
    for _ in range(20000):
        s = "".join(rng.choice(atoms) for _ in range(rng.randint(1, 7)))
        got = check._query.fast_unescape(s)
        if got is not None:
            handled += 1
            assert got == html.unescape(s) == check._UNESCAPE_ATTR(s), s
    assert handled > 10000


@pytest.mark.parametrize("seed", range(20))
def test_native_link_check_random(seed, tmp_path, monkeypatch):
    """The Rust loop of the link check reports exactly what the Python loop does."""
    rng = random.Random(seed)
    out = tmp_path.resolve()
    (out / "sub" / "deep").mkdir(parents=True)
    (out / "data.json").write_text("{}")
    # HTML files that are not among the pages, one through a symbolic link
    (out / "other.html").write_text('<p id="o">o</p>')
    (out / "sub" / "real.html").write_text('<p id="x">o</p>')
    (out / "link.html").symlink_to(out / "sub" / "real.html")
    ids = {"a.html": {"x", "é"}, "sub/b.html": {"y"}, "sub/deep/c.html": {"z"}, "sub/.html": {"x"}, "é.html": set()}
    pages = {}
    for rel, own in ids.items():
        (out / rel).write_text("")
        links = [(rng.choice(_HREFS), rng.randint(1, 50)) for _ in range(rng.randint(0, 60))]
        packed = check.Links.of(links)
        assert packed == links and list(packed) == links and len(packed) == len(links)
        pages[out / rel] = check.PageScan(set(own), packed if rng.random() < 0.7 else links,
                                          ["a problem"] if rng.random() < 0.3 else [])
    monkeypatch.setattr(check, "NATIVE_CHECK", False)
    expected = check._check_site(out, pages)
    monkeypatch.setattr(check, "NATIVE_CHECK", True)
    assert check._check_site(out, pages) == expected
    assert expected


@pytest.mark.skipif(not hasattr(check._query, "PageSink"), reason="no native page sink")
@pytest.mark.parametrize("resources", [False, True])
def test_page_sink_writes_and_scans_as_the_build_does(resources, tmp_path):
    """The sink writes each page as given and returns the scan ``scan_text`` makes of it, or
    leaves the scan to Python (a carriage return, a reference it does not decode)."""
    import pickle

    pages = ['<!doctype html><html><body><main id="main"><a href="x.html#a">x &amp; y</a></main></body></html>',
             '<p id="a">é <a href="b.html?q=1&amp;r=2">b</a> <img src="i.png" alt=""></p>',
             "<p>line\r\nend</p>", "<p>&notit; &ampx</p>", "<p>{{ left }}</p>", ""]
    sink = check._query.PageSink(resources)
    for i, html in enumerate(pages):
        sink.submit(str(tmp_path / f"{i}.html"), html)
    scans = sink.finish()
    assert len(scans) == len(pages) and scans[0] is not None and scans[2] is None
    for i, (html, scan) in enumerate(zip(pages, scans)):
        assert (tmp_path / f"{i}.html").read_bytes() == html.encode("utf-8")
        if scan is not None:
            ours = check.PageScan.of(check.native_page(scan))
            assert pickle.dumps(ours) == pickle.dumps(check.scan_text(html, resources))
    with pytest.raises(OSError):
        bad = check._query.PageSink(False)
        bad.submit(str(tmp_path / "no-such-directory" / "p.html"), "<p></p>")
        bad.finish()
