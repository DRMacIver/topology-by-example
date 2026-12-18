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
           "%}", " r", "&amp;", "&lt;", "&#123;", "&notit;", "&", "<!--", "-->", "--!>", "<!DOCTYPE html>",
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
         "'", '"', ">", "=", "/"]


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
