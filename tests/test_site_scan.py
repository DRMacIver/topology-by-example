"""The Rust page scanner (``_query.scan_html``) against its reference, ``html.parser`` driving the
site check's handlers (``check._PageAndResources``): on any page it either gives exactly the same
scan or hands the page back (returns None)."""

from __future__ import annotations

import random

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


def reference(text: str, resources: bool) -> check.PageScan:
    return check.PageScan.of(check._parse(text, check._PageAndResources if resources else None))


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
    "<input disabled value=\"\">", "<p>a < b</p>", "<p>{{ x }}</p>", "<p>{&#123; x</p>", "<code>{%</code>",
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


@pytest.mark.parametrize("seed", range(10))
def test_random_pages(seed):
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


def test_leftover_template_syntax_random():
    """The Rust scanner looks for template syntax left in a page's text as it reads the text,
    piece by piece; ``html.parser``'s scan searches the joined text with a regular expression.
    They agree where the syntax is split between elements, entities and white space."""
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
