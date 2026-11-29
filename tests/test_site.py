"""Unit tests for the site generator, on the synthetic fixture tests/fixtures/content (no sources)."""

import base64
import hashlib
import json
import re
import shutil
from pathlib import Path
from urllib.parse import urlsplit

import pytest

from topology_by_example.content import load_content
from topology_by_example.site import SiteConfig, SiteError, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.build import MARKER, MATHJAX_CDN, MATHJAX_CDN_INTEGRITY
from topology_by_example.site.check import check_site, external_resources, internal_links, parse_page
from topology_by_example.site.lean_index import scan_lean
from topology_by_example.site.render import extract_math, lint_tex, math_html
from topology_by_example.slices import decide, parse_row, result_json, row_str

FIXTURE = Path(__file__).parent / "fixtures" / "content"
VENDOR = Path(site_build.__file__).parent / "static" / "vendor"


def leanify(root: Path, keep: tuple[str, ...] = ()) -> Path:
    """Mark every theorem and value of a fixture copy as Lean-verified (giving spaces a Lean type),
    except the files named in ``keep`` (paths relative to the content root)."""
    for f in sorted(root.rglob("*.md")):
        rel = f.relative_to(root).as_posix()
        text = f.read_text()
        if rel.startswith("spaces/") and rel.endswith("/index.md"):
            text = text.replace("lean: null", "lean: {type: Toy, module: Toy}")
        elif rel not in keep:
            text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
        f.write_text(text)
    return root


def _copy_fixture(tmp_path, name: str = "content") -> Path:
    dest = tmp_path / name
    shutil.copytree(FIXTURE, dest)
    return dest


@pytest.fixture(scope="module")
def lean_content(tmp_path_factory):
    return leanify(_copy_fixture(tmp_path_factory.mktemp("lean"), "content"))


@pytest.fixture(scope="module")
def built(tmp_path_factory, lean_content):
    """The fixture with everything Lean-verified: nothing is excluded."""
    return build_site(tmp_path_factory.mktemp("site") / "site", lean_content, with_sources=False)


@pytest.fixture(scope="module")
def built_raw(tmp_path_factory):
    """The fixture as it is: only alpha-implies-beta is Lean-verified."""
    return build_site(tmp_path_factory.mktemp("raw") / "site", FIXTURE, with_sources=False)


def test_every_record_has_a_page(built, lean_content):
    assert not built.exclusions.unverified
    c = load_content(lean_content)
    out = built.out
    for d, table in (("properties", c.properties), ("spaces", c.spaces), ("theorems", c.theorems),
                     ("operators", c.operators), ("axioms", c.axioms), ("slices", c.slices)):
        assert (out / d / "index.html").is_file()
        for rid in table:
            assert (out / d / f"{rid}.html").is_file(), (d, rid)
    for p in ("index.html", "about.html", "grid.html", "errata.html", "static/style.css", "static/site.js"):
        assert (out / p).is_file()


def test_links_resolve_and_html_is_well_formed(built, built_raw):
    assert check_site(built.out) == []
    assert check_site(built_raw.out) == []
    links = internal_links(built.out)
    assert sum(len(v) for v in links.values()) > 50


def _rows(html: str) -> dict[str, str]:
    return dict(re.findall(r'<tr id="row-([01]+)" data-row="\1" data-kind="(\w+)"', html))


def test_row_table_matches_decide(built, lean_content):
    c = load_content(lean_content)
    s = c.slices["toy"]
    html = (built.out / "index.html").read_text(encoding="utf-8")
    rows = _rows(html)
    assert len(rows) == 2 ** len(s.properties)
    for code, kind in rows.items():
        assert kind == decide(c, s, parse_row(s, code)).kind
    # the decide control's embedded data comes from decide(), row for row
    data = json.loads(re.search(r'<script type="application/json" class="decide-data">(.*?)</script>', html, re.S).group(1))
    assert set(data["rows"]) == {row_str(r, len(s.properties)) for r in range(2 ** len(s.properties))}
    for code, entry in data["rows"].items():
        assert entry["kind"] == result_json(decide(c, s, parse_row(s, code)))["kind"]
    assert "nv-legend" not in html  # no non-verified state, so no legend for one


def test_space_page_shows_derivations(built):
    html = (built.out / "spaces" / "pair.html").read_text(encoding="utf-8")
    # pair = s110 + s001 is a sum: every value is derived through the sum transfer theorems
    assert 'id="p-alpha"' in html and "Follows from the theorem" in html
    assert '<a href="#p-alpha">Follows from theorems</a>' in html
    assert "../theorems/sum-alpha.html" in html
    direct = (built.out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert '<a href="#p-beta">Proved directly</a>' in direct


def test_no_verification_status_apparatus(built):
    for p in built.out.rglob("*.html"):
        html = p.read_text(encoding="utf-8")
        for marker in ("○", "◐", "●", "st-label", "draft-label", "drafts-banner"):
            assert marker not in html, (p.name, marker)


# ----- publishing only Lean-verified results


def test_raw_fixture_excludes_unformalised(built_raw):
    ex = built_raw.exclusions
    out = built_raw.out
    # only alpha-implies-beta is Lean-verified: no space's row is, so no space is listed
    assert {t for t, _ in ex.theorems} == {"sum-alpha", "sum-beta", "sum-gamma"}
    assert {s for s, _ in ex.spaces} == {"top", "s011", "s110", "s001", "pair"}
    assert not list((out / "spaces").glob("[!i]*.html"))
    assert not (out / "theorems" / "sum-alpha.html").exists()
    rows = _rows((out / "index.html").read_text(encoding="utf-8"))
    # rows violating alpha => beta are refuted by a Lean theorem; the rest are expected realisable
    assert {r for r, k in rows.items() if k == "refuted"} == {"100", "101"}
    assert {r for r, k in rows.items() if k == "expected"} == set(rows) - {"100", "101"}
    assert {d for _, _, d, _ in ex.rows_expected} == {"witness"}
    html = (out / "index.html").read_text(encoding="utf-8")
    assert "Expected realisable, not yet formalised" in html and "nv-legend" in html
    assert "spaces/" not in re.search(r'<table class="rows">.*?</table>', html, re.S).group(0)
    assert any("NOT VERIFIED" in line for line in ex.lines())


def test_strict_fails_on_unverified(tmp_path, lean_content):
    with pytest.raises(SiteError, match="strict"):
        build_site(tmp_path / "a", FIXTURE, SiteConfig(strict=True), with_sources=False)
    build_site(tmp_path / "b", lean_content, SiteConfig(strict=True), with_sources=False)


def test_partly_formalised_space_is_left_out(tmp_path):
    content = leanify(_copy_fixture(tmp_path), keep=("spaces/s001/beta.md",))
    res = build_site(tmp_path / "site", content, with_sources=False)
    ex = res.exclusions
    assert dict(ex.spaces) == {"s001": "not Lean-verified on alpha, beta",
                               "pair": "built from unlisted space(s) s001"}
    assert ex.values == [("s001/beta", "status proved")]
    rows = _rows((res.out / "index.html").read_text(encoding="utf-8"))
    assert any(k == "expected" for k in rows.values())
    for s, r, d, awaiting in ex.rows_expected:
        assert "space s001" in awaiting
    assert not (res.out / "spaces" / "s001.html").exists()
    assert check_site(res.out) == []


def test_open_rows(tmp_path):
    content = leanify(_copy_fixture(tmp_path))
    toy = content / "slices" / "toy.md"
    toy.write_text(toy.read_text().replace("base_spaces: [top, s011, s110, s001]", "base_spaces: [top, s011, s110]"))
    res = build_site(tmp_path / "site", content, with_sources=False)
    assert res.exclusions.rows_open
    html = (res.out / "index.html").read_text(encoding="utf-8")
    assert "Open: no example or refutation yet" in html and "nv-legend" in html


def test_drafts_build(tmp_path):
    res = build_site(tmp_path / "site", FIXTURE, SiteConfig(drafts=True), with_sources=False)
    out = res.out
    for p in out.rglob("*.html"):
        assert "drafts-banner" in p.read_text(encoding="utf-8"), p
    assert (out / "spaces" / "s001.html").is_file()
    html = (out / "theorems" / "sum-alpha.html").read_text(encoding="utf-8")
    assert "not yet formalised" in html
    # expected rows still carry their mark, alongside the unformalised witness
    index = (out / "index.html").read_text(encoding="utf-8")
    assert "Expected realisable" in index and 'href="spaces/' in index
    assert check_site(out) == []


def test_body_link_to_excluded_item_is_plain_text(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nSee [the sum theorem](../theorems/sum-alpha.md).\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    assert '<span class="excluded-ref">the sum theorem</span>' in html
    assert res.exclusions.links == [("properties/alpha.md", "theorems/sum-alpha.md")]


def test_rebuild_clears_only_our_output(tmp_path):
    out = tmp_path / "site"
    build_site(out, FIXTURE, with_sources=False)
    assert (out / MARKER).is_file()
    build_site(out, FIXTURE, with_sources=False)  # a rebuild over our own output is fine
    foreign = tmp_path / "foreign"
    foreign.mkdir()
    (foreign / "keep.txt").write_text("x")
    with pytest.raises(SiteError, match="refusing"):
        build_site(foreign, FIXTURE, with_sources=False)
    assert (foreign / "keep.txt").is_file()


def test_broken_body_link_fails_the_build(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nSee [nowhere](nonexistent.md).\n")
    with pytest.raises(SiteError, match="nonexistent"):
        build_site(tmp_path / "site", content, with_sources=False)


def test_body_links_are_rewritten(tmp_path):
    content = leanify(_copy_fixture(tmp_path))
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nSee [beta](beta.md) and [pair](../spaces/pair/index.md).\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    assert 'href="../properties/beta.html"' in html
    assert 'href="../spaces/pair.html"' in html


def test_bad_math_fails_the_build(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nAn unterminated $x + y.\n\nNext paragraph.\n")
    with pytest.raises(SiteError, match="unterminated"):
        build_site(tmp_path / "site", content, with_sources=False)


def test_undefined_template_variable_fails(built):
    with pytest.raises(Exception):
        built.site.env.from_string("{{ no_such_variable }}").render()


def test_featured_slice_must_exist(tmp_path):
    with pytest.raises(SiteError, match="featured"):
        build_site(tmp_path / "site", FIXTURE, SiteConfig(featured_slice="nope"), with_sources=False)


def test_source_base_url(tmp_path):
    res = build_site(tmp_path / "site", FIXTURE, SiteConfig(source_base_url="https://example.org/repo/blob/main/"),
                     with_sources=False)
    assert res.site.source_url("lean/X.lean", "../", 7) == "https://example.org/repo/blob/main/lean/X.lean#L7"
    res2 = build_site(tmp_path / "site2", FIXTURE, with_sources=False)
    rel = res2.site.source_url("lean/X.lean", "../")
    assert rel.startswith("../") and rel.endswith("lean/X.lean") and not rel.startswith("/")


def test_extract_math_skips_code_and_escapes():
    text, spans = extract_math("a $x_1$ and `$not math$` and \\$5 and $$\\sum_i a_i$$", "t")
    assert spans == [("x_1", False), ("\\sum_i a_i", True)]
    assert "`$not math$`" in text and "$5" in text


def test_math_html_uses_mathjax_delimiters_escaped():
    assert math_html("a < b", False, "t") == '<span class="math">\\(a &lt; b\\)</span>'
    assert math_html("x_1", True, "t") == '<span class="math math-display">\\[x_1\\]</span>'


@pytest.mark.parametrize("bad", ["{x", "x}", "\\left( x", "\\begin{matrix} x \\end{array}"])
def test_lint_rejects_broken_math(bad):
    with pytest.raises(SiteError):
        lint_tex(bad, "t")


def test_lint_accepts_escaped_braces():
    lint_tex("\\{x : x \\le 1\\}", "t")


def test_markdown_does_not_mangle_tex(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nInline $a_1 * b_2 < c$ and `$code$` and\n\n$$\\sum_{i} x_i$$\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    assert '<span class="math">\\(a_1 * b_2 &lt; c\\)</span>' in html
    assert '<span class="math math-display">\\[\\sum_{i} x_i\\]</span>' in html
    assert "<code>$code$</code>" in html
    # MathJax is loaded, from the vendored copy relative to the page, only on pages with mathematics
    src, integrity = SiteConfig().mathjax
    assert integrity is None and not urlsplit(src).scheme
    assert f'<script defer src="../{src}"></script>' in html
    assert "fontPath: '[mathjax]/../mathjax-newcm-font'" in html
    assert "<noscript>" in html and 'class="tex-ignore"' in html
    about = (res.out / "about.html").read_text(encoding="utf-8")
    assert src not in about and "<noscript>" not in about and "MathJax" not in about


def test_mathjax_cdn_option(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nInline $a_1$.\n")
    src, integrity = MATHJAX_CDN
    assert re.search(r"mathjax@\d+\.\d+\.\d+/", src)
    assert integrity.startswith("sha256-") or integrity.startswith("sha384-")
    res = build_site(tmp_path / "site", content, SiteConfig(mathjax=MATHJAX_CDN), with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    assert f'<script defer src="{src}" integrity="{integrity}" crossorigin="anonymous"></script>' in html
    assert "fontPath" not in html
    assert any("cdn.jsdelivr.net" in x for x in external_resources(res.out))


def test_vendored_mathjax_is_the_pinned_release():
    """The vendored tex-chtml.js is byte-for-byte the release the CDN option pins (its SRI hash)."""
    data = (VENDOR / "mathjax" / "tex-chtml.js").read_bytes()
    assert "sha256-" + base64.b64encode(hashlib.sha256(data).digest()).decode() == MATHJAX_CDN_INTEGRITY
    for d in ("mathjax", "mathjax-newcm-font"):
        assert "Apache License" in (VENDOR / d / "LICENSE").read_text()
        assert json.loads((VENDOR / d / "package.json").read_text())["version"] == "4.1.3"


def test_site_is_self_contained(tmp_path):
    """No page or stylesheet loads anything from another host, every local resource a page names
    exists, and everything MathJax fetches at run time (resolved from the script's own location)
    is in the output."""
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nInline $\\mathbb{R}$ and\n\n$$\\mathcal{K}$$\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    assert external_resources(res.out) == []
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    script = re.search(r'<script defer src="([^"]+tex-chtml\.js)"></script>', html).group(1)
    mj = ((res.out / "properties" / script).resolve()).parent
    assert mj == (res.out / "static" / "vendor" / "mathjax").resolve()
    font = (mj / ".." / "mathjax-newcm-font").resolve()  # MATHJAX_VENDORED_FONT_PATH
    assert len(list((font / "chtml" / "woff2").glob("*.woff2"))) > 50
    assert (font / "chtml" / "dynamic" / "double-struck.js").is_file()
    for f in ("sre/speech-worker.js", "sre/mathmaps/base.json", "sre/mathmaps/en.json",
              "sre/mathmaps/nemeth.json", "a11y/assistive-mml.js", "input/tex/extensions/cancel.js"):
        assert (mj / f).is_file(), f
    for f in VENDOR.rglob("*"):
        if f.is_file():
            assert (res.out / "static" / "vendor" / f.relative_to(VENDOR)).is_file(), f


def test_external_resources_detects_loads(tmp_path):
    (tmp_path / "a.html").write_text(
        '<link rel="stylesheet" href="https://x.example/s.css"><script src="//x.example/a.js"></script>'
        '<img src="https://x.example/i.png"><img src="missing.png"><a href="https://ok.example/">fine</a>'
        '<link rel="canonical" href="https://ok.example/a.html"><div style="background: url(https://x.example/b.png)"></div>'
        '<script>fetch("https://x.example/data")</script><script type="application/json">{"u": "https://ok.example"}</script>')
    (tmp_path / "s.css").write_text('@font-face { src: url("https://x.example/f.woff2") }')
    found = external_resources(tmp_path)
    assert len(found) == 7 and not any("ok.example" in x for x in found), found


def test_no_source_comparison_on_object_pages(built):
    pages = [built.out / "index.html", built.out / "grid.html"]
    pages += sorted((built.out / "spaces").glob("*.html")) + sorted((built.out / "properties").glob("*.html"))
    for p in pages:
        html = p.read_text(encoding="utf-8")
        assert "≠" not in html and "disagree" not in html.lower(), p


def test_check_site_reports_problems(tmp_path):
    (tmp_path / "a.html").write_text('<html><body><div><a href="b.html#x">b</a></body></html>')
    (tmp_path / "b.html").write_text('<html><body><p id="y">b</p><a href="missing.html">m</a></body></html>')
    problems = check_site(tmp_path)
    assert any("never closed" in p or "closes" in p for p in problems)
    assert any("no id 'x'" in p for p in problems)
    assert any("missing.html" in p for p in problems)
    assert parse_page(tmp_path / "b.html").ids == {"y"}


def test_scan_lean(tmp_path):
    d = tmp_path / "lean" / "Pkg"
    d.mkdir(parents=True)
    (d / "A.lean").write_text(
        "namespace Foo.Bar\n\n@[simp] theorem baz : True := trivial\n\nsection\nlemma qux : True := trivial\nend\n"
        "end Foo.Bar\n\ntheorem top : True := trivial\n"
    )
    found = scan_lean(tmp_path)
    assert found["Foo.Bar.baz"].line == 3
    assert found["Foo.Bar.qux"].path == "lean/Pkg/A.lean"
    assert "top" in found
