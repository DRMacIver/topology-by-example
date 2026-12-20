"""The site build's Rust kernels against their Python references: the Lean highlighter's fast
path (``_query.LeanHighlighter`` against ``lean_pages.highlight``), the Markdown subset
(``_query.markdown`` against Python-Markdown) and the near-rows search behind
``Site.similar_spaces`` (``_query.near_rows``). The real pages are compared in
``tests/test_site_data.py`` (``test_native_pages_match_python``)."""

from __future__ import annotations

import random
import re

import markdown
import pytest

from topology_by_example import _query
from topology_by_example.site import lean_pages
from topology_by_example.site.lean_pages import FAST_OPS, _FAST_ERR_KWS, _FAST_WORD_KWS, fragment, highlight

DECLS = {
    "Foo.bar": "lean/Foo.html#Foo.bar", "Foo": "lean/Foo.html#Foo", "baz'": "lean/B.html#baz'",
    "Top.X.y": "lean/T.html#Top.X.y", "Top.z": "lean/T.html#Top.z", "α₁": "lean/G.html#%CE%B1%E2%82%81",
    "a&b": 'lean/odd.html#"q"', "?x:": "lean/Q.html#x",
}
MATHLIB = {"IsOpen": "https://example.org/Mathlib/Topology/Basic.lean", "Top.Mathlib": "https://example.org/M&N.lean"}


def resolver(root: str):
    def resolve(ident: str, namespace: str, opens: tuple[str, ...]) -> str | None:
        if ident.startswith("_root_."):
            cands = [ident[len("_root_."):]]
        else:
            ns = namespace.split(".") if namespace else []
            cands = [".".join(ns[:k] + [ident]) for k in range(len(ns), 0, -1)]
            cands += [f"{o}.{ident}" for o in reversed(opens)] + [ident]
        for x in cands:
            if x in DECLS:
                return root + DECLS[x]
        for x in cands:
            if x in MATHLIB:
                return MATHLIB[x]
        return None

    return resolve


@pytest.fixture(scope="module")
def native():
    return _query.LeanHighlighter(sorted(_FAST_WORD_KWS), sorted(_FAST_ERR_KWS), list(FAST_OPS), DECLS, MATHLIB)


def check(native, code: str, root: str = "../", namespace: str = "", opens: tuple[str, ...] = (),
          self_href: str | None = None) -> bool:
    """The native fast path agrees with Python's (or hands the code back where Python's falls back
    to Pygments); returns whether it handled the code."""
    got = native.highlight(code, root, namespace, list(opens), self_href)
    if got is None:
        return False
    assert got == str(highlight(code, resolver(root), namespace, opens, self_href)), code
    return True


@pytest.mark.parametrize("code", [
    "theorem foo (x : Foo) : Foo.bar x = baz' := by\n  simp [Foo.bar]\n  exact rfl",
    "def f := fun x ↦ x.1 + 2.5e-3 * 0.5 + 3. + 17 -- a comment & <tag>\n",
    "example : ∀ ε > 0, ∃ δ, |x| < δ → x ≠ 0 ∧ ¬ True ∨ a ⁻¹ ≤ b ⦃y⦄ ⟨a, b⟩ ⌞c⌟ x ▸ h",
    "open Top in\nlemma z' : Top.z = X.y := sorry", "``Foo.bar `baz' `_x ``` `` ` `1",
    "(?x: Foo) ?a.b:c ?y' ?z:", "Foo.bar.baz.qux Foo.Mathlib IsOpen.inter _root_.Foo.bar",
    "a&&b || c->d <- e => f :: g ... h .. i ]' ]? ]! /\\ \\/ := == != <= >= ;; -. :> $ \\ ^ % !",
    "α₁ β' Γ ϊ ἀ ℝ 𝒜 x₀ xᵢ x' x! x? 𝖟", "fun' by' sorry' bya ifx Type* Sort u", "x.sorry y.fun",
    "t\r\nu\rv", "\n\n  x\n\n", "", "a\x1cb\x85c\u00a0d\u2003e", "x.0 x.12 a.1.2", "٣ x٣ ३.५",
    "a#b", "@[simp] theorem t := rfl", "/- block -/ x", "\"str\"", "?x:.y", "a.?x:", "#check x",
])
@pytest.mark.parametrize("opens", [(), ("Top", "Foo")])
def test_snippets(native, code, opens):
    check(native, code, namespace="Top.X", opens=opens)
    check(native, code, root="", self_href="lean/Foo.html#Foo.bar")


def test_fallback_is_where_python_falls_back(native):
    for code in ["a#b", "?x:.y", "a.?x:", "fun' x", "/- never closed", '"never closed', '"a \\q b"',
                 "@[local instance] x", "@[a @[b]]", '\n"s"']:
        assert native.highlight(code, "", "", [], None) is None


@pytest.mark.parametrize("code", [
    "@[simp] theorem t := rfl", "/- block -/ x", '"s"', "/-- A doc /- not nested -/ theorem x := 1",
    "/- a /- nested -/ still - / -/ def y := 2\n", '"a \\"q\\" \\\\ \\n <b> & c" ++ "" x',
    "@[simp, to_additive (attr := simp) \"doc\"] lemma Foo.bar : x = y := by\n  simp -- c\n",
    "@[x] ]! @ [y] @[z]' -/ /--/ /---/", "/-\n-/\n\n", "a /- b -/\n",
])
def test_comments_strings_and_attributes_are_native(native, code):
    assert check(native, code, namespace="Top.X", opens=("Foo",))
    assert check(native, code, root="", self_href="lean/Foo.html#Foo.bar")


_PIECES = ["Foo", "Foo.bar", "bar", "baz'", "Top", "X", "y", "z", "α₁", "x₀", "_x", "theorem", "fun", "by",
           "sorry", "admit", "Type", "if", ".", "..", "...", ":", ":=", "->", "→", "-", "--", "/", "\\", "<",
           ">", "&", "'", "]", "[", "]'", "(", ")", "⁻", "⁻¹", "1", "2.", "3.5", "4e5", "1.5e+3", "e", "`", "``",
           "?", "?x", ":", "!", "#", "@", "\"", "/-", "-/", "/--", "@[", "\\\"", "\\n", "\\\\", "simp", "$", "%", "^", " ", " ", "  ", "\n", "\t", "\r",
           "\x0b", "\u00a0", "\u3000", "٣", "²", "Ⅻ", "é", "ﬁ", "𝔽", "λ", "Π", "Σ", "ω", "ℕ"]


@pytest.mark.parametrize("seed", range(10))
def test_random_token_soup(native, seed):
    rnd = random.Random(seed)
    handled = 0
    for _ in range(400):
        code = "".join(rnd.choice(_PIECES) for _ in range(rnd.randint(0, 40)))
        ns = rnd.choice(["", "Top", "Top.X"])
        opens = tuple(rnd.sample(["Top", "Foo", "Top.X"], rnd.randint(0, 2)))
        handled += check(native, code, rnd.choice(["", "../", "../../"]), ns, opens,
                         rnd.choice([None, "../lean/Foo.html#Foo.bar"]))
    assert handled > 100


def test_fragment_matches_python():
    from topology_by_example.site.lean_pages import fragment as py_fragment
    assert fragment is py_fragment
    for a in ["Foo.bar", "x'", "α₁", "a b/c?d#e", "~_-."]:
        assert lean_pages.fragment(a) == py_fragment(a)


@pytest.mark.parametrize("seed", range(5))
def test_near_rows_matches_brute_force(seed):
    rnd = random.Random(seed)
    width = rnd.randint(0, 12)
    rows = [None if rnd.random() < 0.1 else bytes(rnd.randint(0, 2) for _ in range(width))
            for _ in range(rnd.randint(0, 60))]
    for max_diff in range(0, 4):
        expected = [[(j, sum(x != y for x, y in zip(a, b))) for j, b in enumerate(rows)
                     if a is not None and b is not None and i != j and sum(x != y for x, y in zip(a, b)) <= max_diff]
                    for i, a in enumerate(rows)]
        assert _query.near_rows(rows, max_diff) == expected


_MD = {
    "plain": markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists"]),
    "core": markdown.Markdown(),
}


def check_markdown(text: str, shift: int = 0) -> bool:
    """The native Markdown agrees with Python-Markdown (with headings moved down ``shift``
    levels, as the body renderer moves them) or hands the text back; returns whether it handled
    it."""
    got = _query.markdown(text, shift)
    if got is None:
        return False
    for md in _MD.values():
        md.reset()
        want = md.convert(text)
        if shift:
            want = re.sub(r"<(/?)h([1-6])>", lambda m: f"<{m.group(1)}h{min(6, int(m.group(2)) + shift)}>", want)
        assert got == want, (text, shift)
    return True


@pytest.mark.parametrize("text", [
    "", "  \n ", "Hello `a < b` world.\n\n# Title #\nmore", "x\n#check y", "``a ` b`` `c", "a\n\n\n\nb",
    "#", "####### seven", "# a # b ##", "\n\n  lead\n   lines  \n\n", "`code\nover lines`", "`` ` ``",
    "a < b > c", "a <= b", "a <\nb", "x  y", "trailing  ", "@@TBXMATH0@@ and @@TBXMATH1@@",
    "*a*", "_a_", "a_b", "[x](y)", "a & b", "&amp;", "a\\b", "<b>x</b>", "`<div>`", "- a\n- b", "1. a",
    "a, b``é`<`````a b`\n\n\n`  \n", "`*a*`\n< `&`\n\n\n# \r\n``é```a b`##", "x <`<`@@TBXMATH0@@ y@z>",
    "<=` x `@@TBXMATH0@@\nℝ>", "> q", "---", "a\n===", "a | b", "```\ncode\n```", "    indented", "a  \nb", "tab\there", "nbsp\u00a0x",
])
@pytest.mark.parametrize("shift", [0, 1, 3])
def test_markdown_snippets(text, shift):
    check_markdown(text, shift)


_MD_SAFE = ["word", "Word.", "a, b", " ", " ", "  ", "\n", "\n", "\n\n", "\n\n\n", "#", "##", "# ", "\n# ", "`",
            "``", "`x`", "`a b`", "` x `", "`<`", "`&`", "`*a*`", "<", ">", "<=", "< ", "(", ")", "!", "@@TBXMATH0@@",
            "é", "ℝ", "\r\n", "\r"]
_MD_RISKY = ["<a", "&", "*", "_", "-", "- ", "1. ", "=", "|", ">", "\\", "[", "]", "\t", "    ", "~~~", "  \n"]


@pytest.mark.parametrize("seed", range(10))
def test_markdown_random(seed):
    rnd = random.Random(seed)
    handled = 0
    for _ in range(300):
        text = "".join(rnd.choice(_MD_SAFE if rnd.random() < 0.95 else _MD_RISKY) for _ in range(rnd.randint(0, 30)))
        handled += check_markdown(text, rnd.choice([0, 0, 1, 2]))
    assert handled > 60


_MD_EMPHASIS = ["a", "b c", " ", " ", "*", "*", "**", "***", "_", "__", "a_b", "[", "]", "[x]", "`x`", "\n", "\n\n",
                ".", ",", "(", ")", ":", "!", "é", "@@TBXMATH0@@", "# "]


@pytest.mark.parametrize("seed", range(20))
def test_markdown_random_emphasis(seed):
    """Emphasis and brackets, densely: the native port's delimiter classification."""
    rnd = random.Random(seed)
    handled = 0
    for _ in range(500):
        text = "".join(rnd.choice(_MD_EMPHASIS) for _ in range(rnd.randint(0, 16)))
        handled += check_markdown(text, 0)
    assert handled > 100


_MD_LISTS = ["- ", "- ", "* ", "+ ", "-", "a", "b c", "`x`", "*e*", "\n", "\n", "\n\n", "  ", "    ", " ", "1. ", "# ", "> ",
             "@@TBXMATH0@@", "é", "- - ", "---", "[x]", ".", ":"]


@pytest.mark.parametrize("seed", range(20))
def test_markdown_random_lists(seed):
    """Bulleted lists, densely: tight lists are in the native subset, the rest must be refused."""
    rnd = random.Random(seed)
    handled = 0
    for _ in range(500):
        text = "".join(rnd.choice(_MD_LISTS) for _ in range(rnd.randint(0, 14)))
        handled += check_markdown(text, rnd.choice([0, 1]))
    assert handled > 100


_MD_LINKS = ["a", "b c", " ", "[", "]", "(", ")", "[x](y.md)", "[x](y.md#f)", "[`c`](https://e.org/a_b)",
             "[a *b*](../z.md)", "[x](<y z>)", '[x](y "t")', "[x][y]", "![i](p.png)", "[x]( y.md )", "[a](b(c)d)",
             "*", "_", "`", "\n", "\n\n", "$x_1$", "<", "&", "é", "[x](#frag)", "[x]()", "[[x](y)](z)"]


#: the links the renderer of :func:`_linked` resolved for the body being rendered
_SEEN: list[str] = []
_LINK_RENDERER = None


def _link_renderer():
    """One renderer for every body, as a build has (making one sets up three Python-Markdown
    converters, which took most of the time of the six thousand bodies below)."""
    global _LINK_RENDERER
    if _LINK_RENDERER is None:
        from pathlib import Path
        from topology_by_example.site import render

        def content_url(rel: str):
            _SEEN.append(rel)
            return render.EXCLUDED if "z" in rel else "p/" + rel

        _LINK_RENDERER = render.Renderer(Path("/c"), Path("/"), content_url, lambda rel, root: root + "src/" + rel)
    return _LINK_RENDERER


def _linked(text: str, native: bool, shift: int):
    """The body renderer's HTML for ``text`` and the links it resolved, in order."""
    from pathlib import Path
    from topology_by_example.site import render

    renderer = _link_renderer()
    _SEEN.clear()
    old = render.NATIVE_MARKDOWN
    render.NATIVE_MARKDOWN = native
    try:
        return str(renderer.body(text, Path("/c/spaces/s.md"), "../", shift)), list(_SEEN)
    except render.SiteError as e:
        return f"error: {e}", list(_SEEN)
    finally:
        render.NATIVE_MARKDOWN = old


@pytest.mark.parametrize("seed", range(10))
def test_markdown_links_random(seed):
    """Bodies with links: the native conversion with the Python resolver gives Python-Markdown's
    page, resolving the same links in the same order."""
    rnd = random.Random(seed)
    for _ in range(300):
        text = "".join(rnd.choice(_MD_LINKS) for _ in range(rnd.randint(0, 12)))
        shift = rnd.choice([0, 1])
        assert _linked(text, True, shift) == _linked(text, False, shift), text


_MATH = ["a", " ", "$", "$", "$$", "\\$", "\\(", "\\)", "\\[", "\\]", "x^2", "`", "``", "```", "\n", "\n\n",
         "\\", "é", "{", "}", "<", "$ ", " $", "1"]


@pytest.mark.parametrize("seed", range(10))
def test_extract_math_random(seed):
    from topology_by_example.site import render

    def run(f, text):
        try:
            return f(text)
        except render.SiteError as e:
            return str(e)

    rnd = random.Random(seed)
    for _ in range(500):
        text = "".join(rnd.choice(_MATH) for _ in range(rnd.randint(0, 14)))
        want = run(lambda t: render._extract_math(t, "here"), text)
        got = run(lambda t: render._NATIVE_EXTRACT(t, "here", render.SiteError), text)
        assert got == want, text


# ----- pages rendered from views

def test_pieces_join_numbered_and_own_strings():
    from topology_by_example.site.views import Pieces, StringTable

    table = StringTable()
    a = table.number("a", lambda: "<li>one</li>")
    assert table.number("a", lambda: "never made") == a
    b = table.add("b", "<li>two</li>")
    pieces = Pieces(table, [a, "<li>its own</li>", b, a])
    assert pieces.__html__() == "<li>one</li><li>its own</li><li>two</li><li>one</li>"
    assert pieces and not Pieces(table, [])


@pytest.mark.parametrize("drafts", [False, True])
def test_view_pages_match_jinja(tmp_path, drafts, monkeypatch):
    """Every page the Rust renderer renders, from a view (the pages of the spaces, families,
    properties, constructions and axioms among them, and the bibliography) or reading the builder
    itself (the monographs, the lists, the journal: every other page but a Lean module's), is,
    byte for byte, the page Jinja renders; and so is the whole site built without the native
    renderer of either (where the fragments of the views that macros make are Jinja's too)."""
    from pathlib import Path

    from big_fixture import make_big_content

    from topology_by_example.site import SiteConfig, build_site, native
    from topology_by_example.site import build as site_build

    if not hasattr(_query, "PageRenderer") or not site_build.NATIVE_LIVE_PAGES:
        pytest.skip("the extension has no view renderer")
    big = tmp_path / "content"
    make_big_content(big, spaces=24, properties=10, theorems=40)
    import shutil

    import study_fixtures

    fixture = Path(__file__).parent / "fixtures" / "content"
    conditional = tmp_path / "conditional-content"  # (with an axiom, a secondary property and an open problem)
    shutil.copytree(fixture, conditional)
    study_fixtures.conditional_study(conditional)
    contents = (("fixture", fixture), ("big", big), ("conditional", conditional))
    live = set()
    for name, content in contents:
        res = build_site(tmp_path / name, content, SiteConfig(drafts=drafts), with_sources=False, jobs=1)
        site = res.site
        kinds = set()
        for path, template, args in site.page_specs():
            if template in native.JINJA_TEMPLATES:
                continue
            (kinds if site.is_view_page(template) else live).add(template)
            assert (res.out / path).read_text(encoding="utf-8") == site.render_html_jinja(path, template, **args()), path
        assert kinds and kinds <= native.VIEW_TEMPLATES
        assert {"property.html", "operator.html", "bibliography.html"} <= kinds
        assert "family.html" in kinds or name != "big"
        assert "axiom.html" in kinds or name != "conditional" or not drafts
        assert "space.html" in kinds or not drafts  # (the fixtures' spaces are not formalised)
    assert {"index.html", "about.html", "grid.html", "implications.html", "slice.html", "problem.html",
            "list_spaces.html", "list_theorems.html", "list_slices.html", "find.html", "errata.html"} <= live
    # the same sites, every page Jinja's
    monkeypatch.setattr(site_build, "NATIVE_VIEW_PAGES", False)
    monkeypatch.setattr(site_build, "NATIVE_LIVE_PAGES", False)
    for name, content in contents:
        out = tmp_path / name
        res = build_site(tmp_path / f"{name}-jinja", content, SiteConfig(drafts=drafts), with_sources=False, jobs=1)
        pages = sorted(p.relative_to(res.out) for p in res.out.rglob("*.html"))
        assert pages == sorted(p.relative_to(out) for p in out.rglob("*.html"))
        for page in pages:
            assert (out / page).read_bytes() == (res.out / page).read_bytes(), page


def _assert_cell_markup_matches(site, spaces, properties, theorems):
    """The native cell table's markup of the given records' pages is what the builders of
    ``views.py`` (its reference) join; returns how many parts were compared."""
    from topology_by_example.site import views

    table = views.cell_table(site)
    assert table is not None
    root = "../"
    compared = 0
    for sid in spaces:
        cells = views._SpaceCells(site, sid, root)
        assert table.rows(sid, root).__html__() == cells.rows().__html__(), sid
        facts = site.listed_facts[sid]
        assert table.facts(sid, root).__html__() == (cells.facts(facts).__html__() if facts else ""), sid
        assert table.proofs(sid, root, cells.own(table)).__html__() == cells.proofs().__html__(), sid
        compared += 3
    for pid in properties:
        if site.c.properties[pid].main:
            assert table.column(pid, root).__html__() == views._column_rows(site, pid, root).__html__(), pid
            compared += 1
        else:
            for value in (True, False):
                got, want = table.fact_spaces(pid, value, root), views._fact_spaces(site, pid, root, value)
                assert (got is None) == (want is None), (pid, value)
                assert got is None or got.__html__() == want.__html__(), (pid, value)
                compared += got is not None
    reference = site.derived_uses_html  # (the list as the template made it before the views)
    for tid in theorems:
        got, cells = table.derived(tid, root), site.theorem_uses(tid)["derived"]
        assert (got is None) == (not cells), tid
        assert got is None or got.__html__() == str(reference(cells, root)), tid
        compared += got is not None
    return compared


@pytest.mark.parametrize("drafts", [False, True])
def test_cell_markup_matches_python_builders(tmp_path, drafts):
    """The parts of the pages that have an item for every cell (a space's rows, facts and proof
    sections; a property's value on every space; the values a theorem gives), as the native cell
    table makes them, are what the Python builders make: on the fixtures, for every record."""
    import shutil
    from pathlib import Path

    import study_fixtures
    from big_fixture import make_big_content

    from topology_by_example.content import load_content
    from topology_by_example.site import SiteConfig, views
    from topology_by_example.site.build import Site, Sources

    if not views.NATIVE_CELLS:
        pytest.skip("the extension has no cell table")
    big = tmp_path / "content"
    make_big_content(big, spaces=24, properties=10, theorems=40)
    fixture = Path(__file__).parent / "fixtures" / "content"
    conditional = tmp_path / "conditional-content"
    shutil.copytree(fixture, conditional)
    study_fixtures.conditional_study(conditional)
    compared = 0
    for name, content in (("fixture", fixture), ("big", big), ("conditional", conditional)):
        site = Site(load_content(content), tmp_path / name, SiteConfig(drafts=drafts), Sources())
        compared += _assert_cell_markup_matches(site, site.c.spaces, site.c.properties, site.c.theorems)
    assert compared > (60 if drafts else 20)


@pytest.mark.integration
def test_cell_markup_matches_python_builders_on_real_spaces(tmp_path, real_content):
    """The same on the real content: a sample of its spaces (members of families among them), of
    its properties and of its theorems."""
    from topology_by_example.site import SiteConfig, views
    from topology_by_example.site.build import Site, load_sources

    if not views.NATIVE_CELLS:
        pytest.skip("the extension has no cell table")
    site = Site(real_content, tmp_path / "site", SiteConfig(strict=True), load_sources())
    c = site.c
    spaces = list(c.spaces)[::40] + [s for s, sp in c.spaces.items() if sp.family is not None][::12]
    spaces += [s for s, sp in c.spaces.items() if sp.operator is not None][::30]
    properties = list(c.properties)[::9]
    theorems = list(c.theorems)[::25]
    assert _assert_cell_markup_matches(site, list(dict.fromkeys(spaces)), properties, theorems) > 300


def test_live_values_are_pythons():
    """A template that reads the builder itself reads Python's objects as Jinja does: attributes
    before items (items first for a dictionary), methods and keyword arguments, markup kept,
    numbers printed as Python prints them, Jinja's own filters."""
    import dataclasses

    from markupsafe import Markup

    from topology_by_example.site import SiteConfig, build_site, native
    from topology_by_example.site import build as site_build

    if not site_build.NATIVE_LIVE_PAGES:
        pytest.skip("the extension has no renderer of the pages that read the builder")

    @dataclasses.dataclass
    class Thing:
        name: str
        items: list
        ratio: float = 98.0

        def shout(self, x, *, mark="!"):
            return Markup(f"<b>{x}{mark}</b>")

        def fails(self):
            raise ZeroDivisionError("no")

    source = (
        "{{ t.name }}|{{ t.shout('a<b', mark='?') }}|{{ t.ratio }}|{{ t['items']|length }}|"
        "{% for x in t.items %}{{ loop.index }}{{ x }}{% if not loop.last %},{% endif %}{% endfor %}|"
        "{{ d.items()|list|length }}|{{ d['items'] }}|{{ d.k }}|{{ 'k' in d }}|{{ 'x' in s }}|{{ 'q' in s }}|"
        "{{ t.items|join('&') }}|{{ (t.shout('x') ~ '<') }}|{{ '{:,}'.format(n) }}|{{ '%.2f'|format(t.ratio) }}|"
        "{{ 'y' if n > 5 }}{{ 'n' if n < 5 }}|{{ t.items|sort|first }}|{{ none_value is none }}|{{ pieces }}"
    )

    class Pieces:
        def __html__(self):
            return "<i>p</i>"

    context = {"t": Thing("A & B", ["<z>", Markup("<y>")]), "d": {"items": 3, "k": "v"}, "s": frozenset({"x"}),
               "n": 1234567, "none_value": None, "pieces": Pieces()}
    import tempfile
    from pathlib import Path

    with tempfile.TemporaryDirectory() as tmp:
        res = build_site(Path(tmp) / "site", Path(__file__).parent / "fixtures" / "content", SiteConfig(),
                         with_sources=False, jobs=1)
        site = res.site
        want = site.env.from_string(source).render(**context)
        templates = Path(tmp) / "templates"
        templates.mkdir()
        (templates / "t.html").write_text(source, encoding="utf-8")
        renderer = _query.PageRenderer('{"site": {}, "mathjax": {"config_script": "", "src": "", "vendored": true, '
                                       '"sri": ""}, "notation": {"words": {}, "ops": [], "single": ""}}',
                                       templates, native._Host(site), Markup, type("P", (), {}))
        filters = site.env.call_filter
        renderer.start_live(lambda name, value, args, kwargs: filters(name, value, args, kwargs), sorted(site.env.filters), {})
        assert renderer.render_live("t.html", "t.html", context, RuntimeError) == want
        assert "A &amp; B|<b>a<b?</b>|98.0|2|1&lt;z&gt;,2<y>|" in want
        (templates / "f.html").write_text("{{ t.fails() }}", encoding="utf-8")
        with pytest.raises(ZeroDivisionError):  # the model's own error, not the template engine's
            renderer.render_live("f.html", "f.html", context, RuntimeError)
        (templates / "u.html").write_text("{{ t.nothing }}", encoding="utf-8")
        with pytest.raises(RuntimeError, match="u.html"):
            renderer.render_live("u.html", "u.html", context, RuntimeError)
