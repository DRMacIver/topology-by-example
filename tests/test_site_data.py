"""Data test: the real site builds from content/, every internal link resolves, every content
record has a page, and the front page's row table agrees with the slice algorithm."""

import re

import pytest

from topology_by_example.content import CONTENT_DIR, load_content
from topology_by_example.site import build_site
from topology_by_example.site.check import check_site, external_resources
from topology_by_example.slices import Witness, check_slice, parse_row, pretty


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    return build_site(tmp_path_factory.mktemp("site") / "site")


def test_links_resolve(built):
    assert check_site(built.out) == []


def test_self_contained(built):
    """Viewing the real site loads nothing from another host (MathJax and its font are vendored)."""
    assert external_resources(built.out) == []


def test_every_record_has_a_page(built, content):
    for d, table in (("properties", content.properties), ("spaces", content.spaces),
                     ("theorems", content.theorems), ("operators", content.operators),
                     ("axioms", content.axioms), ("slices", content.slices)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)


def test_front_page_row_table(built, content):
    s = content.slices[built.site.featured]
    html = (built.out / "index.html").read_text(encoding="utf-8")
    rows = re.findall(r'<tr id="row-([01]+)" data-row="\1" data-kind="(\w+)"()', html)
    assert len(rows) == 2 ** len(s.properties)
    report = check_slice(content, s)
    witnesses = {code for code, kind, _ in rows if kind == "witness"}
    expected = {code for code in (r for r, _, _ in rows)
                if isinstance(report.results[parse_row(s, code)], Witness)}
    assert witnesses == expected
    if s.id == "s1":
        assert len(rows) == 64 and len(witnesses) == 20
        assert sum(1 for _, kind, _ in rows if kind == "refuted") == 44
    # every witness row links exactly the spaces of decide's expression
    for code in witnesses:
        row_html = re.search(rf'<tr id="row-{code}".*?</tr>', html, re.S).group(0)
        linked = re.findall(r'href="spaces/([a-z0-9-]+)\.html"', row_html)
        expr = report.results[parse_row(s, code)].expression
        assert " + ".join(linked) == pretty(expr), code


def test_every_cell_is_on_its_space_page(built, content):
    for sid in content.spaces:
        html = (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        for pid in content.properties:
            assert f'id="p-{pid}"' in html


def test_attribution_and_authorship(built):
    about = (built.out / "about.html").read_text(encoding="utf-8")
    assert "primarily AI-authored" in about
    assert "CC BY 4.0" in about and "π-Base" in about
    assert "does not endorse" in about


def test_errata_page(built):
    html = (built.out / "errata.html").read_text(encoding="utf-8")
    entries = set(re.findall(r'<section class="erratum" id="e-([a-z0-9-]+?)-(%s)"' % "|".join(
        map(re.escape, built.site.c.properties)), html))
    flagged = {(x.space, x.property) for x in built.site.cells if x.flags}
    assert entries == flagged
    assert flagged  # currently the 1970 edition's two K-topology cells
    assert 'href="errata.html"' in (built.out / "index.html").read_text(encoding="utf-8")


def test_no_source_comparison_outside_errata(built):
    pages = [built.out / "index.html", built.out / "grid.html"]
    pages += sorted((built.out / "spaces").glob("*.html")) + sorted((built.out / "properties").glob("*.html"))
    for p in pages:
        html = p.read_text(encoding="utf-8")
        for marker in ("What the sources say", "Chart", "disagree", "≠", "deduced", "π-Base:"):
            assert marker not in html, (p.name, marker)


def test_real_site_is_fully_verified(built):
    """S1 is fully formalised: no row or cell is expected or open, nothing is excluded."""
    ex = built.exclusions
    assert not ex.unverified, "\n".join(ex.lines())
