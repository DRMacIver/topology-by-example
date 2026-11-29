"""Unit tests for the site generator, on the synthetic fixture tests/fixtures/content (no sources)."""

import json
import re
import shutil
from pathlib import Path

import pytest

from topology_by_example.content import load_content
from topology_by_example.site import SiteConfig, SiteError, build_site
from topology_by_example.site.build import MARKER
from topology_by_example.site.check import check_site, internal_links, parse_page
from topology_by_example.site.lean_index import scan_lean
from topology_by_example.site.render import extract_math, math_html
from topology_by_example.slices import decide, parse_row, result_json, row_str

FIXTURE = Path(__file__).parent / "fixtures" / "content"


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    out = tmp_path_factory.mktemp("site")
    return build_site(out / "site", FIXTURE, with_sources=False)


def test_every_record_has_a_page(built):
    c = load_content(FIXTURE)
    out = built.out
    for d, table in (("properties", c.properties), ("spaces", c.spaces), ("theorems", c.theorems),
                     ("operators", c.operators), ("axioms", c.axioms), ("slices", c.slices)):
        assert (out / d / "index.html").is_file()
        for rid in table:
            assert (out / d / f"{rid}.html").is_file(), (d, rid)
    for p in ("index.html", "about.html", "grid.html", "static/style.css", "static/site.js"):
        assert (out / p).is_file()


def test_links_resolve_and_html_is_well_formed(built):
    assert check_site(built.out) == []
    links = internal_links(built.out)
    assert sum(len(v) for v in links.values()) > 50


def test_row_table_matches_decide(built):
    c = load_content(FIXTURE)
    s = c.slices["toy"]
    html = (built.out / "index.html").read_text(encoding="utf-8")
    rows = re.findall(r'<tr id="row-([01]+)" data-row="\1" data-kind="(\w+)"', html)
    assert len(rows) == 2 ** len(s.properties)
    for code, kind in rows:
        assert kind == decide(c, s, parse_row(s, code)).kind
    # the decide control's embedded data comes from decide(), row for row
    data = json.loads(re.search(r'<script type="application/json" class="decide-data">(.*?)</script>', html, re.S).group(1))
    assert set(data["rows"]) == {row_str(r, len(s.properties)) for r in range(2 ** len(s.properties))}
    for code, entry in data["rows"].items():
        assert entry["kind"] == result_json(decide(c, s, parse_row(s, code)))["kind"]


def test_space_page_shows_derivations(built):
    html = (built.out / "spaces" / "pair.html").read_text(encoding="utf-8")
    # pair = s110 + s001 is a sum: every value is derived through the sum transfer theorems
    assert 'id="p-alpha"' in html and "Derived by the theorem" in html
    assert "../theorems/sum-alpha.html" in html


def test_status_is_labelled_not_only_coloured(built):
    html = (built.out / "grid.html").read_text(encoding="utf-8")
    for cell in re.findall(r'<td class="cell[^"]*">(.*?)</td>', html, re.S):
        # a status mark always carries a (possibly visually hidden) text label
        assert re.search(r'class="st-label[^"]*">(proved|Lean|claimed|no status)<', cell)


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


def _copy_fixture(tmp_path) -> Path:
    dest = tmp_path / "content"
    shutil.copytree(FIXTURE, dest)
    return dest


def test_broken_body_link_fails_the_build(tmp_path):
    content = _copy_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nSee [nowhere](nonexistent.md).\n")
    with pytest.raises(SiteError, match="nonexistent"):
        build_site(tmp_path / "site", content, with_sources=False)


def test_body_links_are_rewritten(tmp_path):
    content = _copy_fixture(tmp_path)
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


def test_math_html_is_mathml_with_alttext():
    out = math_html("a < b", False, "t")
    assert out.startswith("<math alttext=\"a &lt; b\"") and "</math>" in out
    assert 'display="block"' in math_html("x", True, "t")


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
