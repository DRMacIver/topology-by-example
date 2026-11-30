"""The synthetic large content tree (tests/big_fixture.py), at a small size: it is valid content,
its grid is complete, and its site builds; the listing pages fall into sections when long, and the
grid page stays compact (a guard on the bytes per cell, measured at full size in the generator's
docstring's run)."""

import re

import pytest
from big_fixture import make_big_content

from topology_by_example.content import grid, grid_problems, load_content, validate_content
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.slices import check_slice


@pytest.fixture(scope="module")
def big(tmp_path_factory):
    root = tmp_path_factory.mktemp("big") / "content"
    counts = make_big_content(root, spaces=56, properties=14, theorems=80)
    return root, counts


def test_big_fixture_is_valid_and_complete(big):
    root, counts = big
    c = load_content(root)
    assert not validate_content(c)
    assert len(c.spaces) == 56 and len(c.main_properties) == 14 and len(c.theorems) == counts["theorems"] == 80
    assert not grid_problems(grid(c))
    assert all(check_slice(c, s).ok for s in c.slices.values())
    assert [g.id for g in c.property_groups] == ["first-chain", "second-chain"]
    assert len(c.families) == counts["families"] == 3
    assert all(len(c.members(f)) == 2 for f in c.families)


def test_big_fixture_site(big, tmp_path):
    root, _ = big
    res = build_site(tmp_path / "site", root, SiteConfig(strict=True), with_sources=False)
    out = res.out
    grid_html = (out / "grid.html").read_text(encoding="utf-8")
    assert re.findall(r'<th scope="colgroup" colspan="(\d+)"', grid_html) == ["3", "5", "6"]
    cells = 56 * 14
    assert len(grid_html.encode()) / cells < 140  # compact cells (about 75 bytes each at 230 x 44)
    spaces = (out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert '<nav class="letters" aria-label="Defined directly, by first letter"><a href="#sl-direct-T">T</a></nav>' \
        in spaces
    assert '<h3 id="sl-direct-T" class="letter">T</h3>' in spaces
    # each family is listed once (with its members beneath), and has a heading row in the grid above them
    assert spaces.count('href="../families/toy-family-0.html"') == 1
    assert '<ul class="item-list family-members">' in spaces
    assert grid_html.count('<tr class="family-row">') == 3
    assert grid_html.count('<tr class="member-row') == 6
    assert grid_html.count('<tr class="member-row family-end"') == 3  # each family's block is closed
    assert re.search(r'<tr class="family-row">.*?toy-family-0\.html.*?</tr>\n<tr class="member-row', grid_html)
    assert 'href="families/toy-family-0.html#m-space-' in grid_html
    assert (out / "families" / "toy-family-0.html").is_file()
    theorems = (out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "here grouped by the property the conclusion is about" in theorems
    assert re.search(r'<h3 id="tg-imp-p03-2"><a href="\.\./properties/p03\.html">Property p03</a>', theorems)
