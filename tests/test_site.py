"""Unit tests for the site generator, on the synthetic fixture tests/fixtures/content (no sources)."""

import base64
import dataclasses
import hashlib
import json
import os
import re
import shutil
import time
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit

import pytest
from study_fixtures import forms

from forked import run_pool
from topology_by_example.content import load_content
from topology_by_example.site import SiteConfig, SiteError, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.build import MARKER, MATHJAX_CDN, MATHJAX_CDN_INTEGRITY
from topology_by_example.site.check import (check_site, check_site_and_resources, external_resources, parse_page)
from topology_by_example.site.lean_pages import highlight, parse_module
from topology_by_example.site.render import extract_math, lint_tex, math_html
from topology_by_example.site.jscheck import decide_in_node, node
from topology_by_example.slices import ImpossibleCombination, base_rows, decide, impossible_combinations, pretty, row_str

FIXTURE = Path(__file__).parent / "fixtures" / "content"
VENDOR = Path(site_build.__file__).parent / "static" / "vendor"


_LEANIFY_TEMPLATE_DIR = None
_LEANIFY_BASE: Path | None = None


def _leanified_fixture_dir() -> Path:
    import os

    global _LEANIFY_TEMPLATE_DIR, _LEANIFY_BASE
    if _LEANIFY_BASE is not None and _LEANIFY_BASE.is_dir():
        return _LEANIFY_BASE
    import atexit
    import tempfile

    pid = os.getpid()
    _LEANIFY_TEMPLATE_DIR = tempfile.TemporaryDirectory(prefix=f"tbx-site-leanify-{pid}-")
    atexit.register(_LEANIFY_TEMPLATE_DIR.cleanup)
    dest = Path(_LEANIFY_TEMPLATE_DIR.name) / "content"
    from topology_by_example import _query

    copy_tree = getattr(_query, "copy_tree", None)
    if copy_tree is not None:
        copy_tree(str(FIXTURE), str(dest))
    else:
        shutil.copytree(FIXTURE, dest)
    for f in sorted(dest.rglob("*.md")):
        rel = f.relative_to(dest).as_posix()
        text = f.read_text()
        if rel.startswith("spaces/") and rel.endswith("/index.md"):
            text = text.replace("lean: null", "lean: {type: Toy, module: Toy}")
            text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        else:
            text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
            text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        f.write_text(text)
    _LEANIFY_BASE = dest
    return dest


def _copy_lean_fixture(tmp_path, name: str = "content", keep: tuple[str, ...] = ()) -> Path:
    from topology_by_example import _query

    dest = tmp_path / name
    copy_tree = getattr(_query, "copy_tree", None)
    src = _leanified_fixture_dir()
    if copy_tree is not None:
        copy_tree(str(src), str(dest))
    else:
        shutil.copytree(src, dest)
    for rel in keep:
        shutil.copy2(FIXTURE / rel, dest / rel)
    return dest


def leanify(root: Path, keep: tuple[str, ...] = ()) -> Path:
    """Mark every theorem and value of a fixture copy as Lean-verified (giving spaces a Lean type),
    except the files named in ``keep`` (paths relative to the content root)."""
    for f in sorted(root.rglob("*.md")):
        rel = f.relative_to(root).as_posix()
        text = f.read_text()
        if rel.startswith("spaces/") and rel.endswith("/index.md"):
            text = text.replace("lean: null", "lean: {type: Toy, module: Toy}")
            text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        elif rel not in keep:
            text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
            # the cases of an independent value
            text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        f.write_text(text)
    return root


def _copy_fixture(tmp_path, name: str = "content") -> Path:
    from topology_by_example import _query

    dest = tmp_path / name
    copy_tree = getattr(_query, "copy_tree", None)
    if copy_tree is not None:
        copy_tree(str(FIXTURE), str(dest))
    else:
        shutil.copytree(FIXTURE, dest)
    return dest


@pytest.fixture(scope="module")
def lean_content(tmp_path_factory):
    return _copy_lean_fixture(tmp_path_factory.mktemp("lean"), "content")


@pytest.fixture(scope="module")
def built(tmp_path_factory, lean_content):
    """The fixture with everything Lean-verified: nothing is excluded."""
    return build_site(tmp_path_factory.mktemp("site") / "site", lean_content, with_sources=False)


@pytest.fixture(scope="module")
def built_raw(tmp_path_factory):
    """The fixture as it is: only alpha-implies-beta is Lean-verified."""
    return build_site(tmp_path_factory.mktemp("raw") / "site", FIXTURE, with_sources=False)


@pytest.mark.parametrize("scope", ["all", "study"])
def test_bounds_chart_preserves_integration_order(scope):
    from topology_by_example.scoring import BoundsSnapshot, ScopeBounds

    site = object.__new__(site_build.Site)
    site.bounds_history = []
    times = ["18:59", "19:29", "16:41", "17:16", "21:13"]
    captures = [f"2026-12-18T{time}:00Z" for time in times]
    for i, ts in enumerate(captures):
        # Include a real increase at the end. Only the time axis should change.
        bound = ScopeBounds(10, [512, 256, 128, 64, 128][i], 32, 2 ** i)
        site.bounds_history.append(BoundsSnapshot(
            id=str(i), date=ts[:10], timestamp=ts, commit="", label=times[i],
            main=bound, all_props=bound, studies={"study": bound},
        ))

    html = str(site.bounds_svg(scope, title="Bounds"))
    payload = html.split('class="bounds-chart-data">')[1].split("</script>")[0]
    points = json.loads(payload)["points"]
    assert [p["ts"] for p in points] == [captures[i] for i in (0, 1, 1, 1, 4)]
    assert [p["captured"] for p in points] == captures
    assert [p["uEff"] for p in points] == [9, 8, 7, 6, 7]
    assert [p["lZfc"] for p in points] == [0, 1, 2, 3, 4]


def test_every_record_has_a_page(built, lean_content):
    assert not built.exclusions.unverified
    c = load_content(lean_content)
    out = built.out
    for d, table in (("properties", c.properties), ("spaces", c.spaces), ("theorems", c.theorems),
                     ("constructions", c.operators), ("axioms", c.axioms), ("monographs", c.slices)):
        assert (out / d / "index.html").is_file()
        for rid in table:
            assert (out / d / f"{rid}.html").is_file(), (d, rid)
    for p in ("index.html", "about.html", "grid.html", "errata.html", "static/style.css", "static/site.js"):
        assert (out / p).is_file()


def _occurring(html: str) -> list[str]:
    """The combinations a page lists as occurring, in order."""
    return re.findall(r'<li id="c-[a-z0-9-]+?-([01]+)" data-combo="\1"', html)


def _impossible(html: str) -> list[str]:
    return [k.removeprefix("toy-") for k in re.findall(r'<li id="x-([a-z0-9-]+)"', html)]


def _section(html: str, cls: str) -> str:
    return re.search(rf'<section class="{cls}".*?</section>', html, re.S).group(0)


def _model(html: str) -> dict:
    return json.loads(re.search(r'<script type="application/json" class="decide-data">(.*?)</script>', html, re.S).group(1))


def test_study_lists_match_decide(built, lean_content):
    c = load_content(lean_content)
    s = c.slices["toy"]
    n = len(s.properties)
    front = (built.out / "index.html").read_text(encoding="utf-8")
    html = page = (built.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    results = {row_str(r, n): decide(c, s, r) for r in range(2 ** n)}
    # the front page lists the study and links its page, where every combination that occurs is
    # listed once; the basic examples first, each with its own combination
    assert not _occurring(front) and "decide-data" not in front and 'href="monographs/toy.html"' in front
    occ = _occurring(page)
    assert sorted(occ) == sorted(code for code, res in results.items() if res.kind == "witness")
    basic = [row_str(base_rows(c, s)[b], n) for b in s.base_spaces]
    assert occ[:len(basic)] == basic
    occ_html = _section(page, "occurring")
    for code in occ:
        item = re.search(rf'<li id="c-toy-{code}".*?</li>', occ_html, re.S).group(0)
        linked = re.findall(r'href="\.\./spaces/([a-z0-9-]+)\.html"', item)
        expected = [s.base_spaces[basic.index(code)]] if code in basic else pretty(results[code].expression).split(" + ")
        assert linked == expected, code
    # one minimal impossible combination per implication, in the decision procedure's order
    assert _impossible(html) == [e.key for e in impossible_combinations(c, s)] == ["alpha-implies-beta"]
    # alpha => beta is an implication between single properties: an arrow of the diagram (linking
    # its theorem), listed beneath it; the impossible section says so and lists no result
    hier = _section(html, "hierarchy")
    svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
    assert 'href="../theorems/alpha-implies-beta.html"' in svg and 'aria-label="Alpha implies beta"' in svg
    assert re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z-]+)\.html"', svg) == ["alpha", "beta", "gamma"]
    details = re.search(r'<details class="dag-list".*?</details>', hier, re.S).group(0)
    assert "Show these implications as a list" in details and 'href="../theorems/alpha-implies-beta.html"' in details
    imp_html = _section(html, "impossible")
    assert "the diagram above" in imp_html and "<li" not in imp_html
    # the decide control: every answer embedded (a small study), and the package's answer
    m = _model(html)
    assert m["mode"] == "lookup" and set(m["answers"]) == set(results)
    for code, d in m["answers"].items():
        res = results[code]
        assert d["kind"] == res.kind, code
        if res.kind == "witness":
            assert [m["bases"][i]["id"] for i in d["bases"]] == pretty(res.expression).split(" + ")
        else:
            assert m["impossible"][d["imp"]]["key"] == res.theorem
    # the summary counts what matters
    summary = re.search(r'<dl class="summary">.*?</dl>', html, re.S).group(0)
    assert "<strong>6</strong> <span class=\"of\">of 8</span>" in summary
    assert "<strong>1</strong> impossible combination" in summary and "<strong>4</strong>; disjoint sums" in summary
    assert "nv-legend" not in html  # no non-verified state, so no legend for one
    assert "open-combos" not in html  # nothing open


def _assert_decide_parity(site) -> None:
    """The browser's decision procedure, run with Node, gives the package's answer on every
    combination of every study (open and expected states included)."""
    for sid in site.studies:
        lookup = site.decide_model(sid, "", "lookup")["answers"]
        computed = site.decide_model(sid, "", "computed")
        assert "answers" not in computed
        got = decide_in_node({sid: computed})[sid]
        assert got == lookup, [(code, lookup[code], got[code]) for code in lookup if got[code] != lookup[code]][:3]


needs_node = pytest.mark.skipif(node() is None, reason="node is not installed")


@needs_node
def test_browser_decision_procedure_matches_the_package(built, built_raw, tmp_path):
    _assert_decide_parity(built.site)
    _assert_decide_parity(built_raw.site)  # expected states
    res = build_site(tmp_path / "site", _with_open_problem(tmp_path), with_sources=False)
    _assert_decide_parity(res.site)  # open states, a problem and a result under an extra axiom


def test_computed_mode(tmp_path, lean_content):
    """Beyond the threshold the control embeds no answers; it is forced here on the small fixture."""
    res = build_site(tmp_path / "site", lean_content, SiteConfig(decide_lookup_max=-1), with_sources=False)
    m = _model((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"))
    assert m["mode"] == "computed" and "answers" not in m
    assert [b["id"] for b in m["bases"]] == ["top", "s011", "s110", "s001"]
    assert m["impossible"][0]["lits"] == [[0, 1], [1, 0]]
    assert "worked out in your browser" in (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")


def test_chains_of_theorems(tmp_path, monkeypatch):
    """An impossible combination may be justified by a chain of theorems through properties outside
    the study; it is "expected" until every theorem of the chain is Lean-verified."""
    content = _copy_lean_fixture(tmp_path, keep=("theorems/sum-gamma.md",))
    chain = ImpossibleCombination((("alpha", True), ("beta", False)), ("alpha-implies-beta", "sum-alpha"))
    monkeypatch.setattr(site_build.Site, "impossible_entries", staticmethod(lambda c, s: [chain]))
    res = build_site(tmp_path / "site", content, with_sources=False)
    imp = _section((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"), "hierarchy")
    item = re.search(r'<li id="x-toy-alpha-implies-beta--sum-alpha">.*?</li>\s*</ul>', imp, re.S).group(0)
    assert '<ol class="chain">' in item and "two theorems" in item
    assert item.index("theorems/alpha-implies-beta.html") < item.index("theorems/sum-alpha.html")
    assert "expected, not yet formalised" not in item
    # the chain is a dashed arrow of the diagram, linking to its entry in the list beneath
    edge = re.search(r'<a class="dag-edge dag-chain" href="([^"]*)" aria-label="([^"]*)">', imp)
    assert edge.groups() == ("#x-toy-alpha-implies-beta--sum-alpha", "Alpha implies Beta (by two theorems together)")
    assert "a dashed arrow" in imp
    page = (res.out / "theorems" / "sum-alpha.html").read_text(encoding="utf-8")
    assert "Combinations it rules out" in page and "monographs/toy.html#x-toy-alpha-implies-beta--sum-alpha" in page
    # with a theorem of the chain unformalised, the entry (and what it rules out) is expected
    chain2 = ImpossibleCombination(chain.literals, ("alpha-implies-beta", "sum-gamma"))
    monkeypatch.setattr(site_build.Site, "impossible_entries", staticmethod(lambda c, s: [chain2]))
    res = build_site(tmp_path / "site2", content, with_sources=False)
    imp = _section((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"), "hierarchy")
    assert "expected, not yet formalised" in imp and "(awaiting theorem “Sum gamma”)" in imp
    assert '<a class="dag-edge dag-chain dag-pending" href="#x-toy-alpha-implies-beta--sum-gamma"' in imp
    assert {r for _, r, d, _ in res.exclusions.rows_expected if d == "refuted"} == {"100", "101"}
    # entries that do not rule out exactly the impossible combinations fail the build
    monkeypatch.setattr(site_build.Site, "impossible_entries", staticmethod(lambda c, s: []))
    with pytest.raises(SiteError, match="contains none of the listed minimal impossible combinations"):
        build_site(tmp_path / "site3", content, with_sources=False)


def test_implication_diagram(built):
    """A study's implications between single properties are drawn as a diagram: one box per
    property (linking its page), one arrow per implication (linking its theorem), a property in no
    implication in a row of its own; the text alternative, always in the page, lists every
    implication under its anchor."""
    html = (built.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    hier = _section(html, "hierarchy")
    svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
    assert '<title id="dag-toy-t">' in svg and '<desc id="dag-toy-d">' in svg
    nodes = re.findall(r'<a class="(dag-node[^"]*)" href="([^"]*)" aria-label="([^"]*)">', svg)
    assert nodes == [("dag-node", "../properties/alpha.html", "Alpha"), ("dag-node", "../properties/beta.html", "Beta"),
                     ("dag-node dag-isolated", "../properties/gamma.html", "Gamma")]
    edges = re.findall(r'<a class="dag-edge" href="([^"]*)"', svg)
    assert edges == ["../theorems/alpha-implies-beta.html"]
    # every link of the diagram resolves (the build's link check), and gamma is named beneath it
    assert re.search(r'Gamma</a> neither implies nor follows from any single one of the others', hier)
    # the text alternative: a collapsed list with every implication and its "See it in Lean" link
    details = re.search(r'<details class="dag-list" id="implications-toy">(.*?)</details>', hier, re.S).group(1)
    assert re.findall(r'<li id="x-toy-([a-z0-9-]+)"', details) == ["alpha-implies-beta"]
    assert "See it in Lean" not in svg  # the Lean links are in the list (when the build has them)


def test_study_diagram_contracts_equivalent_properties(built, monkeypatch):
    """Every property keeps a link, and all proofs remain in the list, even inside one box."""
    site = built.site

    def arrow(a, b):
        entry = ImpossibleCombination(((a, True), (b, False)), (f"{a}-implies-{b}",))
        return site_build.ImpossibleView(entry, True, [])

    ab, ba, bc = arrow("alpha", "beta"), arrow("beta", "alpha"), arrow("beta", "gamma")
    ac = arrow("alpha", "gamma")
    monkeypatch.setattr(site.studies["toy"], "impossible", [ab, ba, bc, ac])
    h = site_build.study_hierarchy(site, "toy", "../")
    assert [x.view for x in h.equivalences] == [ab, ba]
    assert [x.view for x in h.drawn] == [bc]
    assert [x.view for x in h.redundant] == [ac]
    assert not h.isolated
    assert h.layout.boxes["alpha"].lines == ["Alpha", "⇔ Beta"]
    assert h.svg.count('class="dag-line"') == 1
    for p in ("alpha", "beta", "gamma"):
        assert h.svg.count(f'href="../properties/{p}.html"') == 1

    # No single pair is mutually present. The cycle gives one class anyway.
    ca = arrow("gamma", "alpha")
    monkeypatch.setattr(site.studies["toy"], "impossible", [ab, bc, ca])
    h = site_build.study_hierarchy(site, "toy", "../")
    assert not h.drawn and not h.redundant and not h.isolated
    assert [x.view for x in h.equivalences] == [ab, bc, ca]
    assert h.layout.boxes["alpha"].lines == ["Alpha", "⇔ Beta", "⇔ Gamma"]
    assert h.svg.count('class="dag-node" href=') == 3


def test_redundant_implication_listed_beneath(tmp_path, monkeypatch):
    """An implication that follows from those drawn (here: a second proof of the same one) is not
    drawn again: it is named beneath the diagram as also proved directly, and keeps its anchor."""
    content = _copy_lean_fixture(tmp_path)
    single = ImpossibleCombination((("alpha", True), ("beta", False)), ("alpha-implies-beta",))
    chain = ImpossibleCombination(single.literals, ("alpha-implies-beta", "sum-alpha"))
    monkeypatch.setattr(site_build.Site, "impossible_entries", staticmethod(lambda c, s: [single, chain]))
    res = build_site(tmp_path / "site", content, with_sources=False)
    hier = _section((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"), "hierarchy")
    svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
    assert svg.count('class="dag-line"') == 1 and "dag-chain" not in svg
    also = re.search(r'<p class="dag-note">Also proved directly.*?</p>', hier, re.S).group(0)
    assert 'href="#x-toy-alpha-implies-beta--sum-alpha"' in also and "Every space that is alpha is beta" in also
    assert re.findall(r'<li id="x-toy-([a-z0-9-]+)"', hier) == ["alpha-implies-beta", "alpha-implies-beta--sum-alpha"]
    assert "(this also follows from the others)" in hier


def test_results_with_several_hypotheses(tmp_path, monkeypatch):
    """A minimal impossible combination with two hypotheses is not an arrow: it is listed as a
    result, its theorem (or chain) first and the combination it rules out as the consequence."""
    content = _copy_lean_fixture(tmp_path, keep=("theorems/sum-gamma.md",))
    imp = ImpossibleCombination((("alpha", True), ("beta", False), ("gamma", True)), ("alpha-implies-beta", "sum-alpha"))
    single = ImpossibleCombination((("alpha", True), ("beta", False)), ("alpha-implies-beta",))
    monkeypatch.setattr(site_build.Site, "impossible_entries", staticmethod(lambda c, s: [single, imp]))
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    sec = _section(html, "impossible")
    assert "Results combining several properties" in sec and "this result rules out" in sec
    assert "either has a property but lacks one that an arrow of the diagram says it implies" in sec
    item = re.search(r'<li id="x-toy-alpha-implies-beta--sum-alpha">.*?</li>\s*</ul>', sec, re.S).group(0)
    assert "Every space that is alpha and gamma is beta, by two theorems together:" in item
    assert "So no space is alpha and gamma but not beta." in item
    assert re.findall(r'<li id="x-toy-([a-z0-9-]+)"', _section(html, "hierarchy")) == ["alpha-implies-beta"]


def test_space_page_shows_derivations(built):
    html = (built.out / "spaces" / "pair.html").read_text(encoding="utf-8")
    # pair = s110 + s001 is a sum: every value is derived through the sum transfer theorems
    assert '<details class="derivation"><summary>' in html
    assert 'id="p-alpha"' in html and "Follows from the theorem" in html
    # the reason of a derived value: the premises of its last step, linked to the derivation
    assert '<a href="#p-alpha">Because the toy space s001 is not alpha</a>' in html
    assert '<a href="#p-gamma">Because the toy space s110 is not gamma</a>' in html
    assert "../theorems/sum-alpha.html" in html
    assert "ollows from theorems" not in html
    direct = (built.out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert '<a href="#p-beta">Proved directly</a>' in direct
    # on the property page, each space with its reason (here "it" is the space listed)
    prop = (built.out / "properties" / "beta.html").read_text(encoding="utf-8")
    assert "Because it is alpha" in prop or "because it is alpha" in prop


def test_reasons_name_parts_and_side_conditions(tmp_path):
    """Summands with the same premises share a plural clause; a step's side conditions are named.
    (The condition is a toy one, "pointed", that no construction passes on: a sum with top is
    nonempty by its construction, and the toy theorem would then contradict s110.)"""
    content = _copy_lean_fixture(tmp_path)
    (content / "spaces" / "both").mkdir()
    (content / "spaces" / "both" / "index.md").write_text(
        "---\nname: both\nconstruction:\n  operator: sum\n  args: [s110, top]\nlean: null\n---\nToy sum.\n")
    top = content / "spaces" / "top" / "index.md"
    top.write_text(top.read_text().replace("construction: base\n", "construction: base\nforms: {subject: top}\n"
                                           "conditions:\n  - {condition: pointed, status: lean, lean: instance}\n"))
    (content / "conditions.yaml").write_text(
        "- {id: pointed, lean: Nonempty X, forms: {adjective: pointed, predicate: is pointed, negation: is not pointed, "
        "plural: are pointed, plural_negation: are not pointed}}\n")
    (content / "spaces" / "top" / "gamma.md").unlink()
    (content / "theorems" / "alpha-implies-gamma.md").write_text(
        "---\nname: Alpha implies gamma\nkind: implication\nhypotheses: [alpha]\nconclusion: gamma\n"
        "conditions: [pointed]\nstatus: lean\nlean: Toy.ag\n---\nToy.\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "spaces" / "both.html").read_text(encoding="utf-8")
    assert '<a href="#p-alpha">Because the toy space s110 and top are alpha</a>' in html
    top_html = (res.out / "spaces" / "top.html").read_text(encoding="utf-8")
    assert '<a href="#p-gamma">Because it is pointed and alpha</a>' in top_html
    assert "this space is pointed" in top_html  # the condition is shown among the premises
    assert "(proved directly)" in top_html
    thm = (res.out / "theorems" / "alpha-implies-gamma.html").read_text(encoding="utf-8")
    assert re.search(r"If .*X.* is pointed and <a [^>]*>alpha</a>, then it is <a [^>]*>gamma</a>\.", thm)


def test_reasons_leave_out_implied_side_conditions(tmp_path):
    """A side condition implied by another premise about the same space (``implied_by``) is left out of
    the short reason, and still listed in the full derivation."""
    content = _copy_lean_fixture(tmp_path)
    s001 = content / "spaces" / "s001" / "index.md"
    s001.write_text(s001.read_text().replace("construction: base\n", "construction: base\n"
                                             "conditions:\n  - {condition: nonempty, status: lean, lean: instance}\n"))
    (content / "conditions.yaml").write_text(
        "- {id: nonempty, lean: Nonempty X, forms: {adjective: nonempty, predicate: is nonempty, negation: is empty, "
        "plural: are nonempty, plural_negation: are empty}, implied_by: [~beta], implied_by_proof: x}\n")
    gamma = (content / "properties" / "gamma.md").read_text()
    (content / "properties" / "delta.md").write_text(
        gamma.replace("gamma", "delta").replace("---\n", "---\nrole: secondary\n", 1))
    (content / "theorems" / "not-beta-implies-delta.md").write_text(
        "---\nname: Not beta implies delta\nkind: implication\nhypotheses: [~beta]\nconclusion: delta\n"
        "conditions: [nonempty]\nstatus: lean\nlean: Toy.nbd\n---\nToy.\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert "Because it is not beta</a>" in html or "because it is not beta</a>" in html
    assert "nonempty and not beta" not in html
    assert "this space is nonempty" in html  # still a premise of the full derivation


# ----- publishing only Lean-verified results


def test_raw_fixture_excludes_unformalised(built_raw):
    ex = built_raw.exclusions
    out = built_raw.out
    # only alpha-implies-beta is Lean-verified: no space's row is, so no space is listed
    assert {t for t, _ in ex.theorems} == {"sum-alpha", "sum-beta", "sum-gamma"}
    assert {s for s, _ in ex.spaces} == {"top", "s011", "s110", "s001", "pair"}
    assert not list((out / "spaces").glob("[!i]*.html"))
    assert not (out / "theorems" / "sum-alpha.html").exists()
    html = (out / "monographs" / "toy.html").read_text(encoding="utf-8")
    # alpha => beta is Lean-verified, so the impossible combination is listed as a result; every
    # combination that occurs is expected (no space is Lean-verified), and links no space
    assert _impossible(html) == ["alpha-implies-beta"]
    assert "expected" not in _section(html, "impossible")
    page = (out / "monographs" / "toy.html").read_text(encoding="utf-8")
    occ = _section(page, "occurring")
    assert len(_occurring(page)) == 6 and occ.count("expected, not yet formalised") == 6
    assert "spaces/" not in occ and "nv-legend" in html
    assert {d for _, _, d, _ in ex.rows_expected} == {"witness"}
    assert {r for _, r, _, _ in ex.rows_expected} == {"000", "001", "010", "011", "110", "111"}
    m = _model(html)
    assert {code for code, d in m["answers"].items() if d["kind"] == "refuted"} == {"100", "101"}
    assert any("NOT VERIFIED" in line for line in ex.lines())


def test_strict_fails_on_unverified(tmp_path, lean_content):
    with pytest.raises(SiteError, match="strict"):
        build_site(tmp_path / "a", FIXTURE, SiteConfig(strict=True), with_sources=False)
    build_site(tmp_path / "b", lean_content, SiteConfig(strict=True), with_sources=False)


@needs_node
def test_partial_profile_keeps_space_and_filters_unproved_values(tmp_path):
    content = _copy_lean_fixture(tmp_path, keep=("spaces/s001/beta.md",))
    res = build_site(tmp_path / "site", content, with_sources=False)
    ex = res.exclusions
    assert ex.spaces == []
    assert ex.values == [("s001/beta", "status proved")]
    m = _model((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"))
    assert any(d["kind"] == "expected" for d in m["answers"].values())
    for s, r, d, awaiting in ex.rows_expected:
        assert "value s001/beta" in awaiting
    page = (res.out / "spaces" / "s001.html").read_text()
    assert "Currently unknown here" in page
    assert res.site.cell[("s001", "alpha")].value == "unknown"
    assert res.site.cell[("s001", "beta")].value == "unknown"
    assert res.site.cell[("s001", "gamma")].value == "true"
    assert res.site.cell[("pair", "beta")].value == "unknown"
    assert (res.out / "spaces" / "pair.html").is_file()
    assert "same value of every property" not in page
    _assert_decide_parity(res.site)
    model = res.site.decide_model("toy", "", "computed")
    base = next(b for b in model["bases"] if b["id"] == "s001")
    assert not base["verified"] and base["awaiting"] == ["value:s001/beta"]
    answers = decide_in_node({"toy": model})["toy"]
    assert answers["001"]["awaiting"] == ["value:s001/beta"]
    assert answers["000"]["awaiting"] == ["value:s001/beta"]
    with pytest.raises(SiteError, match="strict"):
        build_site(tmp_path / "strict", content, SiteConfig(strict=True), with_sources=False)


@needs_node
def test_computed_witness_uses_verified_sum_profile_when_a_summand_is_partial(tmp_path):
    content = _copy_lean_fixture(tmp_path, keep=("spaces/s011/beta.md",))
    res = build_site(tmp_path / "site", content, with_sources=False)
    _assert_decide_parity(res.site)
    model = res.site.decide_model("toy", "", "computed")
    assert not next(b for b in model["bases"] if b["id"] == "s011")["verified"]
    assert "spaces/s011/beta.md" in res.exclusions.featured
    answers = decide_in_node({"toy": model})["toy"]
    assert answers["011"]["kind"] == "expected"
    # s001 proves not-beta for the sum, independently of s011's missing beta.
    assert answers["001"]["kind"] == "witness" and answers["001"]["awaiting"] == []
    assert answers["000"]["kind"] == "witness" and answers["000"]["awaiting"] == []


@needs_node
def test_computed_named_construction_reports_unproved_argument_values(tmp_path):
    content = _copy_lean_fixture(tmp_path, keep=("spaces/s001/beta.md",))
    path = content / "slices" / "toy.md"
    path.write_text(path.read_text().replace("base_spaces: [top, s011, s110, s001]",
                                             "base_spaces: [top, s011, s110, pair]"))
    res = build_site(tmp_path / "site", content, with_sources=False)
    _assert_decide_parity(res.site)
    model = res.site.decide_model("toy", "", "computed")
    pair = next(b for b in model["bases"] if b["id"] == "pair")
    assert not pair["verified"] and pair["awaiting"] == ["value:s001/beta"]
    answer = decide_in_node({"toy": model})["toy"]["000"]
    assert answer["kind"] == "expected" and answer["awaiting"] == ["value:s001/beta"]


def _with_open_problem(tmp_path) -> Path:
    """The Lean-verified fixture without the basic example s001, so that two combinations (000 and
    001) are open; an open problem asks about one of them (not alpha, not beta, gamma), and a space
    built under an extra axiom realises it under that axiom."""
    content = _copy_lean_fixture(tmp_path, "open")
    toy = content / "slices" / "toy.md"
    toy.write_text(toy.read_text().replace("base_spaces: [top, s011, s110, s001]",
                                           "base_spaces: [top, s011, s110, s001ch]"))
    shutil.copytree(content / "spaces" / "s001", content / "spaces" / "s001ch")
    idx = content / "spaces" / "s001ch" / "index.md"
    idx.write_text(idx.read_text().replace("name: s001\n", "name: s001 under CH\nrequires: [ch]\n"))
    (content / "axioms").mkdir(exist_ok=True)
    (content / "axioms" / "ch.md").write_text(
        "---\nname: Toy hypothesis\nabbreviation: CH\nconsistency: Consistent.\nlean: \"True\"\n"
        "references:\n  - {source: toy, locator: \"p. 1\", note: consistency}\n---\n## Statement\n\nToy.\n")
    (content / "problems").mkdir(exist_ok=True)
    (content / "problems" / "toy-problem.md").write_text(
        "---\nname: The toy problem\norigin: here\nstatus: open\nstudies: [toy]\nproperties: [alpha, beta, gamma]\n"
        "combinations:\n  - [~alpha, ~beta, gamma]\n---\n## Statement\n\nIs there a toy space?\n")
    return content


def test_open_combinations(tmp_path):
    res = build_site(tmp_path / "site", _with_open_problem(tmp_path), with_sources=False)
    assert sorted(r for _, r in res.exclusions.rows_open) == ["000", "001"]
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    sec = _section(html, "open-combos")
    assert "Combinations whose status is open" in sec
    # the combination the problem asks about links to it, with what is known under the extra axiom
    item = re.search(r'<li id="o-toy-toy-problem">.*?</li>\s*(?=<li|</ul>)', sec, re.S).group(0)
    assert 'href="../problems/toy-problem.html"' in item and "Gamma but neither alpha nor beta" in item
    assert "It occurs assuming" in item and 'href="../axioms/ch.html"' in item and 'href="../spaces/s001ch.html"' in item
    assert re.search(r'<li id="o-toy-000">', sec)  # an open combination no problem asks about
    # never mixed into the other lists
    assert "001" not in _occurring(html) and "000" not in _occurring(html)
    assert "nv-legend" in html
    m = _model(html)
    assert m["answers"]["001"]["kind"] == "open" and m["answers"]["001"]["problems"] == [0]
    assert [m["bases"][i]["id"] for i in m["answers"]["001"]["cbases"]] == ["s011", "s001ch"]
    assert m["problems"][0]["key"] == "toy-problem"


def test_drafts_build(tmp_path):
    res = build_site(tmp_path / "site", FIXTURE, SiteConfig(drafts=True), with_sources=False)
    out = res.out
    for p in out.rglob("*.html"):
        assert "drafts-banner" in p.read_text(encoding="utf-8"), p
    assert (out / "spaces" / "s001.html").is_file()
    html = (out / "theorems" / "sum-alpha.html").read_text(encoding="utf-8")
    assert "not yet formalised" in html
    # expected combinations still carry their mark, alongside the unformalised example
    occ = _section((out / "monographs" / "toy.html").read_text(encoding="utf-8"), "occurring")
    assert "expected, not yet formalised" in occ and 'href="../spaces/' in occ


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
    content = _copy_lean_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text() + "\nSee [beta](beta.md) and [pair](../spaces/pair/index.md).\n"
                 "See [the open problems](../problems/index.md) and [the spaces](../spaces/index.md).\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    assert 'href="../properties/beta.html"' in html
    assert 'href="../spaces/pair.html"' in html
    # a kind's index.md is its generated index page
    assert 'href="../problems/index.html"' in html and (res.out / "problems" / "index.html").is_file()
    assert 'href="../spaces/index.html"' in html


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
    assert src not in about and "<noscript>" not in about and "window.MathJax" not in about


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


def test_site_is_self_contained(tmp_path, monkeypatch):
    """No page or stylesheet loads anything from another host, every local resource a page names
    exists, and everything MathJax fetches at run time (resolved from the script's own location)
    is in the output."""
    monkeypatch.delenv("TBX_SITE_SYMLINK_VENDOR", raising=False)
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
    assert check_site_and_resources(tmp_path) == (check_site(tmp_path), found)


def test_check_site_reports_problems(tmp_path):
    (tmp_path / "a.html").write_text('<html><body><div><a href="b.html#x">b</a></body></html>')
    (tmp_path / "b.html").write_text('<html><body><p id="y">b</p><a href="missing.html">m</a></body></html>')
    problems = check_site(tmp_path)
    assert any("never closed" in p or "closes" in p for p in problems)
    assert any("no id 'x'" in p for p in problems)
    assert any("missing.html" in p for p in problems)
    assert parse_page(tmp_path / "b.html").ids == {"y"}
    assert check_site_and_resources(tmp_path) == (problems, external_resources(tmp_path))


LEAN_SAMPLE = """/-
Copyright (c) 2026 Someone. All rights reserved.
-/
module

public import Mathlib.Topology.Basic

/-!
# A sample module

Prose with `Foo.Bar.baz` in code.
-/

@[expose] public noncomputable section

open Set Filter

namespace Foo.Bar

/-- A docstring. -/
@[simp] theorem baz : True := trivial

section Inner

variable {X : Type*}

/-- A lemma with a `let` in its statement. -/
private lemma qux : ∃ o : Nat, letI := o; o = o := by
  exact ⟨0, rfl⟩

end Inner

/-- A short definition. -/
noncomputable def f : Nat → Nat
  | 0 => 1
  | n + 1 => f n

/-- A structure. -/
structure S : Type where
  /-- A field. -/
  x : Nat
  deriving Repr

inductive T where
  | a
  | b

instance instFoo : Inhabited S where
  default := ⟨0⟩

instance [Inhabited Nat] : Inhabited T := ⟨T.a⟩

abbrev G : Type := Nat

/-! ### Later section -/

-- a label
example : True := baz

end Foo.Bar

theorem _root_.top : True := trivial
"""


def test_lean_parser():
    m = parse_module(LEAN_SAMPLE, "TopologyByExample.Sample", "lean/TopologyByExample/Sample.lean")
    assert m.title == "A sample module"
    assert m.imports == ["Mathlib.Topology.Basic"]
    decls = {d.name or d.anchor: d for d in m.decls}
    assert set(decls) >= {"Foo.Bar.baz", "Foo.Bar.qux", "Foo.Bar.f", "Foo.Bar.S", "Foo.Bar.T", "Foo.Bar.instFoo",
                          "Foo.Bar.G", "top"}
    baz = decls["Foo.Bar.baz"]
    assert baz.kind == "theorem" and baz.doc == "A docstring." and baz.statement.startswith("@[simp] theorem baz")
    assert baz.proof.strip() == ":= trivial" and baz.opens == ("Set", "Filter")
    qux = decls["Foo.Bar.qux"]
    assert qux.kind == "lemma" and "letI := o; o = o" in qux.statement and qux.proof.startswith(":= by")
    assert decls["Foo.Bar.f"].proof.lstrip().startswith("| 0 => 1")
    assert decls["Foo.Bar.S"].proof is None and "deriving Repr" in decls["Foo.Bar.S"].statement
    assert decls["Foo.Bar.instFoo"].proof.startswith("where")
    anon = [d for d in m.decls if d.kind == "instance" and d.name is None]
    assert len(anon) == 1 and anon[0].anchor.startswith("l")
    ex = [d for d in m.decls if d.kind == "example"][0]
    assert ex.label == "-- a label" and ex.namespace == "Foo.Bar"
    assert [i.text for i in m.items if i.kind == "doc"][1] == "### Later section"
    assert any(i.kind == "context" and "variable" in i.text for i in m.items)


def test_lean_parser_partial_dotted_namespace_closure():
    source = """namespace Foo.Bar
open Set
theorem first : True := trivial
end Bar
namespace Bar
theorem second : True := trivial
end Foo.Bar
theorem outside : True := trivial
"""
    module = parse_module(source, "TopologyByExample.Scope", "Scope.lean")
    decls = {d.name: d for d in module.decls}
    assert set(decls) == {"Foo.Bar.first", "Foo.Bar.second", "outside"}
    assert decls["Foo.Bar.first"].opens == ("Set",)
    assert decls["Foo.Bar.second"].opens == ()


def test_lean_highlight_escapes_tokens_and_links():
    """Highlighted code preserves its text, safely escapes URLs, and links qualified prefixes."""
    class Parsed(HTMLParser):
        def __init__(self):
            super().__init__()
            self.text = []
            self.links = []

        def handle_data(self, data):
            self.text.append(data)

        def handle_starttag(self, tag, attrs):
            assert tag in ("a", "span")
            if tag == "a":
                assert len(attrs) == 1 and attrs[0][0] == "href"
                self.links.append(attrs[0][1])

    code = 'Known.value.eq < other & "<script> & \\"quoted\\"" -- <tag>\n'
    href = 'target.html?a="quoted"&b=\'single\''

    def resolve(ident, namespace, opens):
        return href if ident == "Known.value" else None

    rendered = highlight(code, resolve, "", ())
    parsed = Parsed()
    parsed.feed(rendered)
    assert "".join(parsed.text) == code.rstrip("\n")
    assert parsed.links == [href]
    assert '</a>.eq' in rendered and "<script>" not in rendered
    own = Parsed()
    own.feed(highlight(code, resolve, "", (), self_href=href))
    assert own.links == [] and "".join(own.text) == code.rstrip("\n")


def test_lean_highlight_agrees_with_pygments():
    """The short ways of ``lean_pages.highlight`` write what Pygments' tokens give: on random
    strings of what begins and ends comments, attributes and names. (What Pygments reads of a
    keyword that touches a letter it does not know is left out: there they have always differed.)"""
    import random

    from topology_by_example.site import lean_pages

    pages = {"Foo.bar": "a.html#x", "simp": "m.html", "bar": "b.html#q'", "Set.foo'": "c&d.html",
             "ext": "e.html", "_x": "u.html", "x": "v.html"}

    def resolve(ident, namespace, opens):
        for prefix in (*([namespace + "."] if namespace else []), *(o + "." for o in opens), ""):
            if prefix + ident in pages:
                return pages[prefix + ident]
        return None

    def told(ident, namespace, opens):
        return resolve(ident, namespace, opens)

    told._all_tails = frozenset(name.rsplit(".", 1)[-1] for name in pages)
    pieces = ["/-", "-/", "/--", "--", "/", "-", "@[", "]", "[", ",", ", ", " ", "\n", "\t", "a", "simp", "ext",
              "Foo.bar", "bar", "_x", "_", "foo'", "high", "x", "1", "2.5", ".", "..", "'", "!", "?", "`x", "<-",
              "λ", "ℕ", "α", "/\\", " by ", " def ", " sorry ", "@[simp]", "@[simp, ext]", "@[_x]", "@[simp ext]",
              "@[simp, _x]", "@[ simp]", "@[simp,]", "/- a -/", "/-- b c/d-e -/", "/-/", "/--/", "/-!", "&", "<",
              "Foo.", "⁻¹", "x₁"]
    rng = random.Random(1671)
    pygments, slow = lean_pages._highlight_pygments, 0

    def counted(*args, **kwargs):
        nonlocal slow
        slow += 1
        return pygments(*args, **kwargs)

    cases = 20000
    keyword = re.compile(r"\w(?:by|def|sorry)|(?:by|def|sorry)\w")
    with pytest.MonkeyPatch.context() as mp:
        mp.setattr(lean_pages, "_highlight_pygments", counted)
        for n in range(cases):
            code = "a " + "".join(rng.choice(pieces) for _ in range(rng.randint(1, 8))) + " b"
            if keyword.search(code):
                continue
            at = (rng.choice(["", "Set", "Foo"]), rng.choice([(), ("Set",), ("Foo", "Set")]))
            own = rng.choice([None, "m.html"])
            assert (str(highlight(code, told if n % 2 else resolve, *at, own))
                    == str(pygments(code, resolve, *at, own))), code
    assert slow < cases * 2 // 3  # (the rest went a short way)


def _toy_lean(root: Path, content: Path) -> Path:
    """One handwritten theorem. The remaining proofs live in the records."""
    lib = root / "lean" / "TopologyByExample"
    (lib / "Spaces").mkdir(parents=True)
    (lib / "Spaces" / "Toy.lean").write_text(
        "/-!\n# Toy spaces\n\nThe toy library; see `TopologyByExample.Toy.alpha_beta`.\n-/\n\n"
        "namespace TopologyByExample.Toy\n\n/-- Alpha implies beta. -/\ntheorem alpha_beta : True := by\n  trivial\n\n"
        "end TopologyByExample.Toy\n")
    return root / "lean"


def test_lean_pages_and_see_it_in_lean(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    thm = content / "theorems" / "alpha-implies-beta.md"
    thm.write_text(thm.read_text().replace("lean: instance", "lean: TopologyByExample.Toy.alpha_beta"))
    lean = _toy_lean(tmp_path, content)
    res = build_site(tmp_path / "site", content, SiteConfig(lean_dir=lean), with_sources=False)
    out = res.out
    assert (out / "lean" / "index.html").is_file()
    toy = (out / "lean" / "Spaces" / "Toy.html").read_text(encoding="utf-8")
    assert 'id="TopologyByExample.Toy.alpha_beta"' in toy
    assert '<details class="lean-proof"><summary>Proof</summary>' in toy
    assert "<h1>Toy spaces</h1>" in toy and 'href="../../lean/Spaces/Toy.html#TopologyByExample.Toy.alpha_beta"><code>' in toy
    assert 'On this site: <a href="../../theorems/alpha-implies-beta.html">' in toy
    page = (out / "theorems" / "alpha-implies-beta.html").read_text(encoding="utf-8")
    assert '<a class="see-lean" href="../lean/Spaces/Toy.html#TopologyByExample.Toy.alpha_beta">See it in Lean</a>' in page
    s110 = (out / "spaces" / "s110.html").read_text(encoding="utf-8")
    assert 'href="../lean/terms/value.html#value-s110--alpha"' in s110
    assert 'href="../lean/terms/result.html#result-s110--toy-lemma"' in s110
    for p in out.rglob("*.html"):
        for href in re.findall(r'class="see-lean" href="([^"]+)"', p.read_text(encoding="utf-8")):
            path, _, frag = href.partition("#")
            target = (p.parent / path).resolve()
            assert target.is_file(), (p, href)
            if frag:
                assert f'id="{frag}"' in target.read_text(encoding="utf-8"), (p, href)
    # without a library (the default for a fixture) there are no Lean pages and no links
    plain = build_site(tmp_path / "plain", content, with_sources=False)
    assert not (plain.out / "lean").exists()
    assert "see-lean" not in (plain.out / "theorems" / "alpha-implies-beta.html").read_text(encoding="utf-8")


def test_missing_lean_declaration_fails_the_build(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    thm = content / "theorems" / "alpha-implies-beta.md"
    thm.write_text(thm.read_text().replace("lean: instance", "lean: TopologyByExample.Toy.no_such_theorem"))
    lean = _toy_lean(tmp_path, content)
    with pytest.raises(SiteError, match="no_such_theorem"):
        build_site(tmp_path / "site", content, SiteConfig(lean_dir=lean), with_sources=False)


def test_facts(tmp_path):
    """A secondary property is not a column; a space page lists its positive facts and the
    directly proved negative ones, not the negative ones that merely follow from theorems."""
    content = _copy_lean_fixture(tmp_path)
    (content / "properties" / "delta.md").write_text("---\nname: Delta\n" + forms("delta") + "role: secondary\nlean: ToyDelta X\n---\nToy delta.\n")
    (content / "properties" / "epsilon.md").write_text("---\nname: Epsilon\n" + forms("epsilon") + "role: secondary\nlean: ToyEps X\n---\nToy epsilon.\n")
    (content / "theorems" / "delta-implies-alpha.md").write_text(
        "---\nname: Delta implies alpha\nkind: implication\nhypotheses: [delta]\nconclusion: alpha\nstatus: lean\n"
        "lean: instance\n---\nToy.\n")
    (content / "spaces" / "s110" / "delta.md").write_text("---\nvalue: true\nstatus: lean\nlean: Toy.d\n---\nToy fact.\n")
    (content / "spaces" / "s110" / "epsilon.md").write_text("---\nvalue: false\nstatus: lean\nlean: Toy.e\n---\nToy fact.\n")
    res = build_site(tmp_path / "site", content, with_sources=False)

    def listed(sid):
        html = (res.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        block = re.search(r'<ul class="facts-list">(.*?)</ul>', html, re.S)
        return re.findall(r'href="#p-([a-z0-9-]+)"', block.group(1)) if block else []

    assert listed("s110") == ["delta", "epsilon"]  # positive first, then the directly proved negative
    assert listed("s011") == []  # "not delta" follows from theorems: not listed
    assert "delta" not in res.site.property_order
    grid_html = (res.out / "grid.html").read_text(encoding="utf-8")
    assert "properties/delta.html" not in grid_html
    prop = (res.out / "properties" / "delta.html").read_text(encoding="utf-8")
    assert 'href="../spaces/s110.html#p-delta"' in prop and "Every space" not in prop
    plist = (res.out / "properties" / "index.html").read_text(encoding="utf-8")
    assert plist.index("properties/alpha.html") < plist.index('id="secondary"') < plist.index("properties/delta.html")


def test_references_section(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    p = content / "properties" / "alpha.md"
    p.write_text(p.read_text().replace("lean: ToyAlpha X\n", "lean: ToyAlpha X\nreferences:\n"
                                       "  - {source: pi-base, locator: P000001}\n  - {source: toy, locator: \"p. 3\", note: definition}\n"))
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    refs = re.search(r'<section class="references".*?</section>', html, re.S).group(0)
    assert 'π-Base, <a href="https://topology.pi-base.org/properties/P000001">P000001</a>' in refs
    assert "toy, p. 3" in refs and "(definition)" in refs
    assert "references" not in (res.out / "properties" / "beta.html").read_text(encoding="utf-8").split("<main", 1)[1]


def _with_study_in_progress(tmp_path) -> Path:
    """The Lean-verified fixture plus a study in progress, over a main property (delta) that only
    it lists and that nothing settles yet."""
    content = _copy_lean_fixture(tmp_path)
    (content / "properties" / "delta.md").write_text("---\nname: Delta\n" + forms("delta") + "---\n## Definition\n\nDelta.\n")
    (content / "slices" / "later.md").write_text(
        "---\nname: Later study\nproperties: [alpha, delta]\nbase_spaces: [top, s011]\ntop_space: top\n"
        "in_progress: true\n---\nA study in progress.\n")
    return content


def test_study_in_progress_is_left_out_of_publishing_builds(tmp_path):
    content = _with_study_in_progress(tmp_path)
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    out = res.out
    assert not (out / "monographs" / "later.html").exists()
    assert (out / "monographs" / "toy.html").is_file() and res.site.featured == "toy"
    assert (out / "properties" / "delta.html").is_file()  # properties are always listed
    assert "delta" not in res.site.c.main_properties  # but not a column of the published grid
    assert res.exclusions.in_progress == ["later"]
    # nor do the errata name it
    res.site.src.pinned_differences = [{"slice": s, "source": "pi-base"} for s in ("later", "toy", None)]
    assert [d["slice"] for d in res.site.other_differences()] == ["toy", None]


def test_study_in_progress_keeps_the_columns_of_property_groups(tmp_path):
    content = _with_study_in_progress(tmp_path)
    (content / "property-groups.yaml").write_text("- {id: further, name: Further properties, properties: [delta]}\n")
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    assert res.exclusions.in_progress == ["later"]
    assert "delta" in res.site.c.main_properties


def test_study_in_progress_is_in_drafts_builds(tmp_path):
    content = _with_study_in_progress(tmp_path)
    res = build_site(tmp_path / "site", content, SiteConfig(drafts=True), with_sources=False)
    assert (res.out / "monographs" / "later.html").is_file()
    assert res.site.front_studies == ["toy"]  # the front page presents published studies only
    assert 'href="monographs/later.html"' in (res.out / "index.html").read_text(encoding="utf-8")
    # in a drafts build the unsettled study shows open rows; --strict is about published studies
    assert res.exclusions.rows_open or res.exclusions.rows_expected


# ---------------------------------------------------------------------------
# Results about a single space


def test_space_results_section(built):
    out = built.out
    html = (out / "spaces" / "s110.html").read_text(encoding="utf-8")
    sec = re.search(r'<section aria-labelledby="results-h">.*?(?=<section aria-labelledby="row-h">)', html, re.S).group(0)
    assert '<h2 id="results-h">Results</h2>' in sec
    # in page order, each with an anchor, its title, statement and proof
    assert re.findall(r'<section class="result-detail" id="(r-[a-z0-9-]+)"', sec) == ["r-toy-first", "r-toy-lemma"]
    assert "<h4>Statement</h4>" in sec and "<h4>Proof</h4>" in sec
    assert 'A toy lemma about <span class="math">' in sec
    # links between results, from a value proof of the space, and from another space's page
    assert 'href="../spaces/s110.html#r-toy-lemma"' in sec and 'href="../spaces/s110.html#p-alpha"' in sec
    detail = re.search(r'<section class="cell-detail" id="p-alpha".*?</section>', html, re.S).group(0)
    assert 'href="../spaces/s110.html#r-toy-lemma"' in detail
    assert 'href="../spaces/s110.html#r-toy-lemma"' in (out / "spaces" / "s011.html").read_text(encoding="utf-8")
    # the Results section sits after the space's description and before its properties and proofs
    assert html.index('id="results-h"') < html.index('id="row-h"') < html.index('id="details-h"')
    # no page of its own, and not in the theorem index
    assert not (out / "spaces" / "s110").exists()
    assert "toy-lemma" not in (out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "draft-label" not in sec


def test_unformalised_results_are_left_out(tmp_path, built_raw):
    assert ("s110/toy-lemma", "status proved") in built_raw.exclusions.results
    content = _copy_lean_fixture(tmp_path, keep=("spaces/s110/results/toy-lemma.md",))
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "spaces" / "s110.html").read_text(encoding="utf-8")
    assert 'id="r-toy-first"' in html and 'id="r-toy-lemma"' not in html
    # links to it are plain text
    assert '<span class="excluded-ref">a toy lemma</span>' in html
    assert ("spaces/s110/alpha.md", "spaces/s110/results/toy-lemma.md") in res.exclusions.links
    drafts = build_site(tmp_path / "drafts", content, SiteConfig(drafts=True), with_sources=False)
    html = (drafts.out / "spaces" / "s110.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="result-detail" id="r-toy-lemma".*?</section>', html, re.S).group(0)
    assert "not yet formalised" in sec


# ---------------------------------------------------------------------------
# Where a theorem or result is cited


def _with_citations(tmp_path, keep: tuple[str, ...] = ()) -> Path:
    """The Lean-verified fixture (except ``keep``) plus a general theorem cited from a value proof,
    from a result about a space and from another theorem's proof, a general theorem nothing cites,
    and a citation of an implication from a space's description."""
    content = _copy_fixture(tmp_path)
    general = "---\nname: {}\nkind: general\nstatus: proved\n---\n## Statement\n\nA toy statement.\n\n## Proof\n\nToy.\n"
    (content / "theorems" / "toy-general.md").write_text(general.format("The toy general theorem"))
    (content / "theorems" / "toy-uncited.md").write_text(general.format("An uncited toy theorem"))
    for rel, line in (("spaces/s110/alpha.md", "Also by [the general theorem](../../theorems/toy-general.md)."),
                      ("spaces/s110/results/toy-first.md", "See [the general theorem](../../../theorems/toy-general.md)."),
                      ("theorems/sum-alpha.md", "By [the general theorem](toy-general.md)."),
                      ("spaces/s001/index.md", "Compare [the implication](../../theorems/alpha-implies-beta.md).")):
        p = content / rel
        p.write_text(p.read_text() + "\n" + line + "\n")
    return leanify(content, keep)


def _uses_section(html: str) -> str | None:
    m = re.search(r'<section aria-labelledby="uses-h">.*?</section>', html, re.S)
    return m.group(0) if m else None


def test_general_theorem_lists_where_it_is_cited(tmp_path):
    res = build_site(tmp_path / "site", _with_citations(tmp_path), with_sources=False)
    out = res.out
    sec = _uses_section((out / "theorems" / "toy-general.html").read_text(encoding="utf-8"))
    assert sec is not None and "A general result" not in sec and "Not used yet" not in sec
    hrefs = re.findall(r'<li><a href="([^"]+)"', sec)
    # spaces first (in page order: results, then proofs), then theorems
    assert hrefs == ["../spaces/s110.html#r-toy-first", "../spaces/s110.html#p-alpha", "../theorems/sum-alpha.html"]
    assert sec.index("Cited on space pages") < sec.index("Cited in proofs of other theorems")
    assert "s110 — The first toy result" in sec and "s110 — alpha" in sec.lower()
    # nothing cites it: no section, no placeholder
    uncited = (out / "theorems" / "toy-uncited.html").read_text(encoding="utf-8")
    assert _uses_section(uncited) is None and "A general result" not in uncited
    # an implication lists prose citations with the uses the derivation makes of it
    sec = _uses_section((out / "theorems" / "alpha-implies-beta.html").read_text(encoding="utf-8"))
    assert "Cited on space pages" in sec and '<a href="../spaces/s001.html">s001</a>' in sec


def test_result_lists_where_it_is_cited(tmp_path):
    res = build_site(tmp_path / "site", _with_citations(tmp_path), with_sources=False)
    html = (res.out / "spaces" / "s110.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="result-detail" id="r-toy-lemma".*?</section>', html, re.S).group(0)
    line = re.search(r'<p class="how used-in">(.*?)</p>', sec, re.S).group(1)
    # in the order of the spaces, each in page order; places on the same page by their local names
    assert re.findall(r'href="([^"]+)"', line) == ["../spaces/s011.html", "../spaces/s110.html#r-toy-first",
                                                   "../spaces/s110.html#p-alpha"]
    assert ">s011<" in line
    assert "the proof that it is alpha" in line.lower() and "“The first toy result”" in line
    # a result nothing cites has no such line
    first = re.search(r'<section class="result-detail" id="r-toy-first".*?</section>', html, re.S).group(0)
    assert "used-in" not in first


def test_citations_from_excluded_material_are_not_listed(tmp_path):
    content = _with_citations(tmp_path, keep=("spaces/s110/results/toy-first.md", "theorems/sum-alpha.md"))
    res = build_site(tmp_path / "site", content, with_sources=False)
    sec = _uses_section((res.out / "theorems" / "toy-general.html").read_text(encoding="utf-8"))
    assert re.findall(r'<li><a href="([^"]+)"', sec) == ["../spaces/s110.html#p-alpha"]
    assert "Cited in proofs of other theorems" not in sec
    drafts = build_site(tmp_path / "drafts", content, SiteConfig(drafts=True), with_sources=False)
    sec = _uses_section((drafts.out / "theorems" / "toy-general.html").read_text(encoding="utf-8"))
    assert re.findall(r'<li><a href="([^"]+)"', sec) == ["../spaces/s110.html#r-toy-first", "../spaces/s110.html#p-alpha",
                                                         "../theorems/sum-alpha.html"]


def test_link_to_missing_result_fails_the_build(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    p = content / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text() + "\nSee [nothing](../s110/results/no-such-result.md).\n")
    with pytest.raises(SiteError, match="no-such-result"):
        build_site(tmp_path / "site", content, with_sources=False)


def test_study_order_field():
    from types import SimpleNamespace

    from topology_by_example.site.build import Site

    def sl(order=None, lean_name=None):
        return SimpleNamespace(order=order, lean_name=lean_name)

    fake = SimpleNamespace(all=SimpleNamespace(slices={
        "s1": sl(), "s2": sl(), "later": sl(order=2), "first": sl(order=1, lean_name="S9")}))
    assert Site.study_order(fake, ["s2", "s1", "later", "first"]) == ["first", "later", "s1", "s2"]


# ----- studies with chains, open combinations and conditional spaces (tests/study_fixtures.py)

import study_fixtures as sf  # noqa: E402


def test_real_chain_in_a_study(tmp_path):
    """A chain listed by the study record: its impossible combination, the theorem pages, and the
    decide control (both modes)."""
    content = leanify(sf.chain_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    assert _impossible(html) == [sf.CHAIN_KEY]
    item = re.search(rf'<li id="x-toy-{sf.CHAIN_KEY}">.*?</li>\s*</ul>', _section(html, "hierarchy"), re.S).group(0)
    assert '<ol class="chain">' in item and "two theorems" in item
    assert item.index("theorems/alpha-implies-delta.html") < item.index("theorems/delta-implies-beta.html")
    m = _model(html)
    assert m["answers"]["100"]["kind"] == "refuted" and m["impossible"][m["answers"]["100"]["imp"]]["key"] == sf.CHAIN_KEY
    page = (res.out / "theorems" / "delta-implies-beta.html").read_text(encoding="utf-8")
    assert f"monographs/toy.html#x-toy-{sf.CHAIN_KEY}" in page
    assert not res.exclusions.unverified
    ref = str(res.site.clause_ref(sf.CHAIN_KEY, ""))
    assert ref.index("theorems/alpha-implies-delta.html") < ref.index("theorems/delta-implies-beta.html")
    if node() is not None:
        _assert_decide_parity(res.site)
    # with a step of the chain unformalised, what it rules out is expected, awaiting that step
    content = leanify(sf.chain_study(_copy_fixture(tmp_path, "c2")), keep=("theorems/delta-implies-beta.md",))
    res = build_site(tmp_path / "site2", content, with_sources=False)
    assert sorted((r, d, a) for _, r, d, a in res.exclusions.rows_expected if d == "refuted") == [
        ("100", "refuted", "theorem delta-implies-beta"), ("101", "refuted", "theorem delta-implies-beta")]


def test_open_combinations_explained_by_a_problem(tmp_path):
    """Combinations set aside because an open problem asks about them: listed as open under the
    problem, and accepted by --strict (unlike an open combination that nothing explains)."""
    content = leanify(sf.open_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    ex = res.exclusions
    assert sorted(r for _, r in ex.rows_open) == ["000", "001"]
    assert sorted(ex.rows_explained) == [("toy", "000", "toy-problem"), ("toy", "001", "toy-problem")]
    assert ex.rows_unexplained == [] and not ex.unverified
    assert any("open because an open problem asks about them" in line for line in ex.lines())
    sec = _section((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"), "open-combos")
    assert re.search(r'<li id="o-toy-toy-problem">', sec) and 'href="../problems/toy-problem.html"' in sec
    # the fixture whose open combination 000 no problem asks about still fails --strict
    with pytest.raises(SiteError, match="strict"):
        build_site(tmp_path / "b", _with_open_problem(tmp_path), SiteConfig(strict=True), with_sources=False)


def test_conditional_spaces_in_a_study(tmp_path):
    """A conditional space gives the open combinations an example under the problem's axiom."""
    content = leanify(sf.conditional_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    sec = _section(html, "open-combos")
    row = re.search(r'<li class="open-row" data-combo="001">.*?</li>', sec, re.S).group(0)
    assert "It occurs assuming" in row and 'href="../axioms/toy-axiom.html"' in row
    # the single conditional space with exactly the combination is the example
    assert 'href="../spaces/s001.html"' in row and 'href="../spaces/s011.html"' not in row
    m = _model(html)
    ids = [b["id"] for b in m["bases"]]
    assert ids == ["top", "s011", "s110", "s001"] and m["bases"][3]["conditional"] is True
    d = m["answers"]["001"]
    assert d["kind"] == "open" and [ids[i] for i in d["cbases"]] == ["s001"] and d["caxioms"] == ["toy-axiom"]
    assert m["conditionalWitnesses"]["001"] == {"bases": [3], "axioms": ["toy-axiom"]}
    assert "toy-axiom" in m["axioms"]
    if node() is not None:
        _assert_decide_parity(res.site)


def test_product_study_page(tmp_path):
    """A study whose witnesses are products: the page names the operation from the operator's record
    (its lists, summary and occurring paragraph), writes the formulas with ×, and the decide control
    (both modes; Node) gives the package's answers and writes the products the same way."""
    content = leanify(sf.product_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    assert not res.exclusions.unverified
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    summary = re.search(r'<dl class="summary">.*?</dl>', html, re.S).group(0)
    assert "<strong>4</strong>; binary products of them give the other 2" in summary
    assert "disjoint sum" not in html and "Sums of" not in html
    occ = _section(html, "occurring")
    assert 'realised by the <a href="../constructions/product.html">binary product</a> of the basic examples' in occ
    assert '<h3 class="occ-group">Products of 2 basic examples</h3>' in occ
    assert '<h3 class="occ-group">Products of 3 basic examples</h3>' in occ
    item = re.search(r'<li id="c-toy-000".*?</li>', occ, re.S).group(0)
    assert re.search(r's011</a> × <a [^>]*>s110</a> × <a [^>]*>(the toy space )?s001</a>', item), item
    # the constructions listed are the product theorems
    cons = re.search(r'<h2 id="cons-h">Constructions</h2>.*?</section>', html, re.S).group(0)
    assert "theorems/product-alpha.html" in cons and "theorems/sum-alpha.html" not in cons
    # a basic example is a factor of the examples built from it
    space = (res.out / "spaces" / "s011.html").read_text(encoding="utf-8")
    assert "A factor of the example for 2 of the combinations that occur in" in space  # 010 and 000
    m = _model(html)
    assert m["combine"] == {"operator": "product", "symbol": "×"}
    ids = [b["id"] for b in m["bases"]]
    assert [ids[i] for i in m["answers"]["000"]["bases"]] == ["s011", "s110", "s001"]
    if node() is not None:
        _assert_decide_parity(res.site)
        shown = decide_in_node({"toy": res.site.decide_model("toy", "", "computed")}, html=True)["toy"]
        assert " × " in shown["010"] and "⊔" not in shown["010"]
        assert "for example the toy space s001" not in shown["010"]
    # a sum study's model is as it was (no "combine"), and its answers are written with ⊔
    plain = build_site(tmp_path / "plain-site", _copy_lean_fixture(tmp_path, "plain"), with_sources=False)
    pm = plain.site.decide_model("toy", "", "computed")
    assert "combine" not in pm
    if node() is not None:
        assert " ⊔ " in decide_in_node({"toy": pm}, html=True)["toy"]["010"]


def test_conditional_result_with_exceptions_on_the_study_page(tmp_path):
    """A conditional result that leaves out some open combinations: the sentence says which occur and
    which remain open, and bounds the count."""
    content = leanify(sf.exception_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, with_sources=False)
    html = (res.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="conditional".*?</section>', html, re.S).group(0)
    text = re.sub(r"<[^>]+>", "", sec)
    assert ("Assuming TA, the open combination that is not gamma occurs; the one that is gamma remains open, so "
            "between 5 and 6 combinations occur.") in " ".join(text.split())
    site = res.site
    s = site.c.slices["toy"]
    # one property that separates them, positive for the combinations that occur: its adjective
    cr = dataclasses.replace(s.conditional[0], except_combinations=((("gamma", False),),))
    s.conditional = (cr,)
    plain = lambda m: " ".join(re.sub(r"<[^>]+>", "", str(m)).split())  # noqa: E731
    assert plain(site.conditional_sentence("toy", 1, "")) == (
        "Assuming TA, the gamma open combination occurs; the other remains open, so between 5 and 6 combinations "
        "occur.")
    # several, and no single property that separates them: by number
    assert plain(site._exception_phrases(s, [1, 2], [3, 4, 5], cr, "")[0]) == "two of the five open combinations occur"
    assert plain(site._exception_phrases(s, [1, 2], [3, 4, 5], cr, "")[1]) == "the other three remain open"
    # several, with a separating property
    occur, rest = site._exception_phrases(s, [0, 2], [4, 6], cr, "")  # gamma false / true
    assert (plain(occur), plain(rest)) == ("the two open combinations that are not gamma occur",
                                           "the two that are gamma remain open")
    occur, rest = site._exception_phrases(s, [4, 6], [0, 2], cr, "")
    assert (plain(occur), plain(rest)) == ("the two gamma open combinations occur", "the other two remain open")


def test_independent_value_on_the_space_page(tmp_path):
    """An independent value is shown as independent with its cases (each assuming its axioms); it
    is verified exactly when every case is Lean-verified."""
    content = leanify(sf.independent_study(_copy_fixture(tmp_path)))
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    html = (res.out / "spaces" / "s001.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="cell-detail" id="p-beta".*?</section>', html, re.S).group(0)
    assert '<p class="how">Independent of ZFC. Its value in each case:</p>' in sec
    assert '<a href="#p-beta">Proved separately in each case</a>' in html
    assert "Proved directly: independent" not in html
    grid = (res.out / "grid.html").read_text(encoding="utf-8")
    assert '<td class="i"><a href="spaces/s001.html#p-beta"><i>independent of ZFC</i></a></td>' in grid
    cases = re.search(r'<ul class="cases">(.*?)</ul>', sec, re.S).group(1)
    items = re.findall(r"<li>(.*?)</li>", cases, re.S)
    assert len(items) == 2
    assert "false" in items[0] and 'href="../axioms/toy-axiom.html"' in items[0] and "¬" not in items[0]
    assert "true" in items[1] and "¬" in items[1]
    m = _model((res.out / "monographs" / "toy.html").read_text(encoding="utf-8"))
    assert m["conditionalWitnesses"]["001"] == {"bases": [3], "axioms": ["toy-axiom"]}
    # One case not in Lean: omit the independent claim, retaining the partial space.
    p = content / "spaces" / "s001" / "beta.md"
    p.write_text(p.read_text().replace("value: true, status: lean, lean: Toy.decl", "value: true, status: proved"))
    res = build_site(tmp_path / "site2", content, SiteConfig(), with_sources=False)
    assert ("s001/beta", "status proved") in res.exclusions.values
    assert not any(s == "s001" for s, _ in res.exclusions.spaces)
    assert res.site.cell[("s001", "beta")].value == "unknown"
    drafts = build_site(tmp_path / "site3", content, SiteConfig(drafts=True), with_sources=False)
    sec = re.search(r'<section class="cell-detail" id="p-beta".*?</section>',
                    (drafts.out / "spaces" / "s001.html").read_text(encoding="utf-8"), re.S).group(0)
    items = re.findall(r"<li>(.*?)</li>", re.search(r'<ul class="cases">(.*?)</ul>', sec, re.S).group(1), re.S)
    assert "not yet formalised" not in items[0] and "not yet formalised" in items[1]


@needs_node
@pytest.mark.parametrize("verified", [True, False])
def test_conditional_decision_html_checks_values_under_its_axioms(tmp_path, verified):
    content = leanify(sf.independent_study(_copy_fixture(tmp_path)))
    if not verified:
        p = content / "spaces" / "s001" / "beta.md"
        p.write_text(p.read_text().replace("value: true, status: lean, lean: Toy.decl",
                                         "value: true, status: proved"))
    res = build_site(tmp_path / "site", content, with_sources=False)
    _assert_decide_parity(res.site)
    for mode in ("lookup", "computed"):
        model = res.site.decide_model("toy", "", mode)
        base = next(b for b in model["bases"] if b["id"] == "s001")
        # An empty list of blockers says nothing about a missing unconditional
        # profile. The conditional example must be checked under its own axiom.
        assert base["row"] is None and not base["verified"] and base["awaiting"] == []
        html = decide_in_node({"toy": model}, html=True)["toy"]
        for code in ("001", "000"):
            assert model["conditionalWitnessVerified"][code] is verified
            assert (res.site.studies["toy"].conditionals[code].witness_kind == "witness") is verified
            assert 'axioms/toy-axiom.html' in html[code] and "TA" in html[code]
            if verified:
                assert "It occurs assuming" in html[code] and "for example" in html[code]
            else:
                assert "It is expected to occur assuming" in html[code]
                assert "It occurs assuming" not in html[code] and "for example" not in html[code]


@needs_node
def test_conditional_decision_html_keeps_verified_sum_with_partial_summand(tmp_path):
    content = _with_open_problem(tmp_path)
    shutil.copyfile(FIXTURE / "spaces/s011/beta.md", content / "spaces/s011/beta.md")
    res = build_site(tmp_path / "site", content, with_sources=False)
    _assert_decide_parity(res.site)
    for mode in ("lookup", "computed"):
        model = res.site.decide_model("toy", "", mode)
        assert not next(b for b in model["bases"] if b["id"] == "s011")["verified"]
        html = decide_in_node({"toy": model}, html=True)["toy"]
        for code in ("001", "000"):
            # The conditional summand proves not-beta for the whole sum despite
            # the other summand's unverified beta; the example remains verified.
            assert model["conditionalWitnessVerified"][code]
            assert "It occurs assuming" in html[code] and "for example" in html[code]
            assert 'axioms/ch.html' in html[code] and "CH" in html[code]


# ---------------------------------------------------------------------------
# Open cells: a cell that an open problem asks is published as an open question


def test_explained_open_cell_is_published(tmp_path):
    content = leanify(sf.open_cell(_copy_fixture(tmp_path, "cell")))
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    sid, pid, prob = sf.OPEN_CELL
    ex = res.exclusions
    assert not ex.unverified and ex.unverified_cells == [] and ex.spaces == []
    assert ex.cells_explained == [(sid, pid, prob)]
    assert any("open because an open problem asks them" in x for x in ex.lines())
    assert not any(v.startswith(f"{sid}/{pid}") for v, _ in ex.values)
    # the space page: the row shows the cell as open, and its section names the problem
    page = (res.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
    sec = re.search(rf'<section class="cell-detail" id="p-{pid}".*?</section>', page, re.S).group(0)
    assert "An open question, asked in" in sec and f'href="../problems/{prob}.html"' in sec
    assert "Nothing is known yet" in sec
    row = re.search(rf'<tr><th scope="row"><a href="#p-{pid}">.*?</tr>', page, re.S).group(0)
    assert "val-unknown" in row and "Open question" in row and f'href="#p-{pid}"' in row
    # the grid: the open cell is recorded in grid-data.js, with the legend and count linked to problems
    grid_html = (res.out / "grid.html").read_text(encoding="utf-8")
    assert "1 currently unknown (each on the list of" in grid_html and 'href="problems/index.html"' in grid_html
    assert "Researched questions link to" in grid_html
    gdata = json.loads((res.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    p_idx = [p["i"] for p in gdata["props"]].index(pid)
    sp_rec = next(s for s in gdata["spaces"] if s["i"] == sid)
    assert sp_rec["c"][p_idx] == "u"
    # the problem: a question of our own, saying honestly what we know of the literature
    ppage = (res.out / "problems" / f"{prob}.html").read_text(encoding="utf-8")
    assert "A question of our own" in ppage and "we have not searched thoroughly" in ppage
    assert f'Whether <a href="../spaces/{sid}.html#p-{pid}">the toy space s110</a> is delta' in ppage
    plist = (res.out / "problems" / "index.html").read_text(encoding="utf-8")
    assert "Questions of our own" in plist and "From the literature" not in plist
    assert f'It asks whether <a href="../spaces/{sid}.html#p-{pid}">the toy space s110</a> is delta.' in plist


@pytest.mark.parametrize("recorded", [False, True])
def test_unknown_outside_study_is_published_without_open_problem(tmp_path, recorded):
    content = leanify(sf.open_cell(_copy_fixture(tmp_path, "cell"), explained=False))
    sid, pid, _ = sf.OPEN_CELL
    if not recorded:
        (content / "spaces" / sid / f"{pid}.md").unlink()
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    ex = res.exclusions
    assert not ex.unverified and ex.unverified_cells == [] and ex.cells_explained == []
    assert (sid, pid) in ex.cells_unknown and ex.spaces == []
    assert (res.out / "spaces" / "pair.html").exists()
    page = (res.out / "spaces" / f"{sid}.html").read_text()
    sec = re.search(rf'<section class="cell-detail" id="p-{pid}".*?</section>', page, re.S).group(0)
    assert "Currently unknown here" in sec and "An open question" not in sec
    assert "problems/delta-question" not in sec


def test_problem_list_groups_by_origin(tmp_path):
    content = leanify(sf.open_cell(_copy_fixture(tmp_path, "cell")))
    (content / "problems" / "old-problem.md").write_text(
        "---\nname: An old toy problem\norigin: literature\nstatus: open\nproperties: [alpha]\n"
        "references:\n  - {source: toy, locator: 'p. 9'}\n---\n## Statement\n\nIs there a toy space?\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    plist = (res.out / "problems" / "index.html").read_text(encoding="utf-8")
    lit, own = plist.index("From the literature"), plist.index("Questions of our own")
    assert lit < plist.index("problems/old-problem.html") < own < plist.index("problems/delta-question.html")
    page = (res.out / "problems" / "old-problem.html").read_text(encoding="utf-8")
    assert "From the literature" in page and "searched" not in page


def test_transfer_clauses_of_an_equivalence_read_as_one(built):
    """Transfer clauses that amount to "the result is P if and only if the arguments are Q..." read as
    one sentence, or two when a direction has an extra hypothesis; other clause sets read clause by
    clause."""
    t = built.site.c.theorems["sum-alpha"]

    def statement(*clauses):
        th = dataclasses.replace(t, rule=None, rule_property=None, clauses=tuple(tuple(cl) for cl in clauses))
        return re.sub(r"<[^>]+>", "", str(built.site.statement_html(th, ""))).replace("\\(", "").replace("\\)", "")

    r, x, y = "result", "arg1", "arg2"
    assert statement([(r, "alpha", False), (x, "beta", True)], [(r, "alpha", False), (y, "beta", True)],
                     [(x, "beta", False), (y, "beta", False), (r, "alpha", True)]) == \
        "X \\sqcup Y is alpha if and only if X and Y are beta."
    assert statement([(x, "gamma", False), (r, "alpha", False), (x, "beta", True)],
                     [(x, "beta", False), (r, "alpha", True)]) == \
        "If X is beta, then X \\sqcup Y is alpha. Conversely, if X is gamma and X \\sqcup Y is alpha, then X is beta."
    # not an equivalence: two "if" clauses
    assert statement([(x, "beta", False), (r, "alpha", True)], [(y, "beta", False), (r, "alpha", True)]) == \
        "If X is beta, then X \\sqcup Y is alpha. If Y is beta, then X \\sqcup Y is alpha."
    # not an equivalence: the "if" clause does not need the conclusion of the "only if" one
    assert statement([(r, "alpha", False), (x, "beta", True)], [(y, "gamma", False), (r, "alpha", True)]) == \
        "If X \\sqcup Y is alpha, then X is beta. If Y is gamma, then X \\sqcup Y is alpha."


# ----- mathematics in names


@pytest.mark.parametrize("tex,text", [
    (r"\binom{\Omega}{\Gamma}", "(Ω choose Γ)"), (r"\binom n{k_1}", "(n choose k₁)"),
    (r"G_\delta", "Gδ"), (r"F_\sigma", "Fσ"), (r"\omega_1", "ω₁"), (r"T_2", "T₂"), (r"c_n", "cₙ"),
    (r"2^{\mathfrak{t}} \le \mathfrak{c}", "2^𝔱 ≤ 𝔠"), (r"X^{\mathbb{N}}", "X^ℕ"),
    (r"(\omega_1^{\mathbb{N}})^+", "(ω₁^ℕ)⁺"), (r"\mathfrak{t} = \aleph_1", "𝔱 = ℵ₁"), (r"[0, \Omega)", "[0, Ω)"),
    (r"\#P", "#P"), (r"\mathbb{CP}^2\mathbin{\#}(S^1 \times S^3)", "ℂℙ² # (S¹ × S³)"),
])
def test_tex_to_text(tex, text):
    from topology_by_example.site.render import tex_to_text

    assert tex_to_text(tex) == text


def test_plain_text_of_a_name():
    from topology_by_example.site.render import plain_text, tex_to_text

    assert plain_text(r"Weak topology on $\ell^2$") == "Weak topology on ℓ²"
    assert plain_text(r"Closed sets are $G_\delta$ sets, by *Urysohn*") == "Closed sets are Gδ sets, by Urysohn"
    assert plain_text("Plain T₁ spaces") == "Plain T₁ spaces"
    with pytest.raises(SiteError, match="no plain-text form"):
        tex_to_text(r"\frobnicate{x}")


def test_tex_in_names_is_typeset_everywhere(tmp_path):
    """A name carrying inline TeX is typeset wherever it is shown (headings, lists, links in
    generated sentences, the decide control's data, the Lean "On this site" lists), has a plain-text
    form where markup cannot go (<title>, title= attributes), and makes its page load MathJax."""
    content = _copy_lean_fixture(tmp_path)

    def rename(rel: str, old: str, new: str) -> None:
        p = content / rel
        text = p.read_text()
        assert old in text
        p.write_text(text.replace(old, new, 1))

    rename("theorems/alpha-implies-beta.md", "name: Alpha implies beta", r"name: 'Alpha implies $G_\delta$-beta'")
    rename("properties/gamma.md", "name: Gamma", r"name: '$\Gamma_1$-gamma'")
    rename("spaces/s011/index.md", "name: s011", r"name: 'The space $X^{\mathbb{N}}$'")
    rename("spaces/s110/results/toy-first.md", "name: The first toy result", r"name: 'The first result on $\omega_1$'")
    res = build_site(tmp_path / "site", content, with_sources=False)
    out = res.out
    assert external_resources(out) == []

    def page(rel: str) -> str:
        return (out / rel).read_text(encoding="utf-8")

    gd = '<span class="math">\\(G_\\delta\\)</span>'
    thm = page("theorems/alpha-implies-beta.html")
    assert f"<h1>Alpha implies {gd}-beta</h1>" in thm
    assert "<title>Alpha implies Gδ-beta · " in thm
    assert "tex-chtml.js" in thm
    # the theorems index has mathematics only through the name, and still loads MathJax
    index = page("theorems/index.html")
    assert gd in index and "tex-chtml.js" in index
    # the property: its page, the grid's column heading and client data
    assert "<title>Γ₁-gamma · " in page("properties/gamma.html")
    grid = page("grid.html")
    assert '<span class="math">\\(\\Gamma_1\\)</span>-gamma' in grid
    assert "tex-chtml.js" in grid
    # plain text in the client grid data: space filter text and property chooser name
    gdata = json.loads((out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert any(s["f"].startswith("The space X^ℕ") for s in gdata["spaces"])
    assert any(p["n"] == "Γ₁-gamma" for p in gdata["props"])
    # the space: its heading and title; a result's heading on the space page
    s011 = page("spaces/s011.html")
    assert '<h1>The space <span class="math">\\(X^{\\mathbb{N}}\\)</span></h1>' in s011
    assert "<title>The space X^ℕ · " in s011
    assert '<span class="math">\\(\\omega_1\\)</span>' in page("spaces/s110.html")
    # the decide control's embedded model carries the typeset name (the script typesets it on insertion)
    study = page("monographs/toy.html")
    # the combinations it rules out name it, typeset, in the generated sentences
    # (the list beneath the diagram typesets it; the diagram, which cannot hold mathematics, gives
    # names as plain text)
    assert gd in _section(study, "hierarchy") and 'aria-label="Alpha implies Gδ-beta"' in _section(study, "hierarchy")
    assert ">Γ₁-gamma</tspan>" in _section(study, "hierarchy")
    assert "class=\\\"math\\\"" in study.split('class="decide-data"', 1)[1].split("</script>", 1)[0]
    # nothing anywhere shows a dollar sign, a TeX command or a TeX subscript outside mathematics
    for f in out.rglob("*.html"):
        if f.relative_to(out).parts[0] == "lean":
            continue
        html = f.read_text(encoding="utf-8")
        for m in re.finditer(r"<title>(.*?)</title>|\btitle=\"([^\"]*)\"", html):
            v = m.group(1) or m.group(2)
            assert "$" not in v and "\\" not in v, (f, v)
        text = re.sub(r"<head>.*?</head>|<script.*?</script>|<span class=\"math[^\"]*\">.*?</span>|<code>.*?</code>",
                      "", html, flags=re.S)
        text = re.sub(r"<[^>]+>", " ", text)
        bad = re.search(r".{0,40}(?:\$|\\[A-Za-z(]|G_δ|X\^).{0,40}", text)
        assert bad is None, (f, bad.group(0))


def test_tex_in_references_and_bibliography_is_typeset(tmp_path):
    """Inline TeX in bibliography titles and reference locators is typeset inside citation links,
    bibliography entries, and backlink locators (both native and Jinja), and loads MathJax even
    when references are the page's only mathematics."""
    from topology_by_example.content_references import ReferenceContext
    from topology_by_example.site.build import SiteConfig, Sources
    from topology_by_example.site import views

    content = _copy_lean_fixture(tmp_path)
    ax_dir = content / "axioms"
    ax_dir.mkdir(exist_ok=True)
    (ax_dir / "partition.md").write_text(
        "---\n"
        "name: Closed partition axiom\n"
        "consistency: Holds relative to ZFC.\n"
        "lean: Toy.partition\n"
        "references:\n"
        "  - {source: miller-1980, locator: 'Definition of $D(\\kappa)$, Theorem 3', note: 'consistency on $\\aleph_1$'}\n"
        "---\n"
        "## Statement\n\n"
        "Every interval splits cleanly.\n",
        encoding="utf-8",
    )
    bib = [{
        "id": "miller-1980",
        "kind": "reference",
        "authors": ["Arnold W. Miller"],
        "title": r"Covering $2^\omega$ with $\omega_1$ disjoint closed sets",
        "year": 1980,
    }]
    src = Sources(bibliography=bib, ref_ctx=ReferenceContext(bibliography={e["id"]: e for e in bib}))
    res = build_site(
        tmp_path / "site",
        content,
        config=SiteConfig(
            lean_dir=None,
            strict=False,
            monographs_source_dir=None,
            open_problems_catalogue=None,
            open_problems_solutions=None,
            journal_dir=None,
        ),
        sources=src,
    )
    out = res.out
    expected_title = (
        '<cite>Covering <span class="math">\\(2^\\omega\\)</span> with '
        '<span class="math">\\(\\omega_1\\)</span> disjoint closed sets</cite>'
    )
    expected_loc = 'Definition of <span class="math">\\(D(\\kappa)\\)</span>, Theorem 3'

    ax_html = (out / "axioms" / "partition.html").read_text(encoding="utf-8")
    assert f'<a href="../bibliography.html#bib-miller-1980">{expected_title}</a>' in ax_html
    assert expected_loc in ax_html
    assert "tex-chtml.js" in ax_html
    ax_jinja = res.site.render_html_jinja(
        "axioms/partition.html", "axiom.html", view=views.axiom_view(res.site, "partition", "../")
    )
    assert ax_html == ax_jinja

    bib_html = (out / "bibliography.html").read_text(encoding="utf-8")
    assert expected_title in bib_html
    assert f'<span class="bib-loc">({expected_loc})</span>' in bib_html
    assert "tex-chtml.js" in bib_html
    bib_jinja = res.site.render_html_jinja(
        "bibliography.html", "bibliography.html", view=views.bibliography_view(res.site, "")
    )
    assert bib_html == bib_jinja

    for f in out.rglob("*.html"):
        html = f.read_text(encoding="utf-8")
        for m in re.finditer(r"<title>(.*?)</title>|\btitle=\"([^\"]*)\"", html):
            v = m.group(1) or m.group(2)
            assert "$" not in v and "\\" not in v, (f, v)
        text = re.sub(
            r"<head>.*?</head>|<script.*?</script>|<span class=\"math[^\"]*\">.*?</span>|<code>.*?</code>",
            "",
            html,
            flags=re.S,
        )
        text = re.sub(r"<[^>]+>", " ", text)
        bad = re.search(r".{0,40}(?:\$|\\[A-Za-z(]).{0,40}", text)
        assert bad is None, (f, bad.group(0))


# ----- navigation, the front page and leading on


def test_every_page_has_the_site_menu_and_landmarks(built, tmp_path):
    """Every page: a skip link first, the site menu (a labelled <nav> with a no-script link to it and
    a scripted button), one <main id="main">; the menu marks the current section."""
    for p in built.out.rglob("*.html"):
        html = p.read_text(encoding="utf-8")
        assert html.index('<a class="skip" href="#main">') < html.index('<nav id="site-nav"'), p
        assert '<button type="button" class="menu-button js-only" aria-expanded="false" aria-controls="site-nav">' in html
        assert '<a class="menu-link no-js-only" href="#site-nav">' in html
        assert html.count('<main id="main"') == 1
        # the page marks itself as scripted before it is drawn (so the menu does not jump)
        assert html.index('classList.add("js")') < html.index('<link rel="stylesheet"')
    page = (built.out / "spaces" / "s011.html").read_text(encoding="utf-8")
    nav = re.search(r'<nav id="site-nav".*?</nav>', page, re.S).group(0)
    assert re.search(r'<a href="\.\./spaces/index\.html" aria-current="true">Spaces', nav)
    assert nav.count("aria-current") == 1
    study = (built.out / "monographs" / "toy.html").read_text(encoding="utf-8")
    nav = re.search(r'<nav id="site-nav".*?</nav>', study, re.S).group(0)
    assert 'href="../monographs/toy.html" aria-current="page"' in nav  # the study itself, under Studies
    for heading in ("Catalogue", "Explore", "Progress", "Research", "About"):
        assert f'<p class="nav-heading" id="nav-{heading.lower()}">{heading}</p>' in nav
    # a page without the menu is reported by the checker
    (tmp_path / "bare.html").write_text('<html><body><main id="main"><p>x</p></main></body></html>')
    problems = check_site(tmp_path)
    assert any("bare.html: no skip link" in x for x in problems)
    assert any("bare.html: no site menu" in x for x in problems)


def test_front_page_introduces_and_features(built, built_raw):
    html = (built.out / "index.html").read_text(encoding="utf-8")
    # the introduction is content/home.md's body, its links resolved
    assert 'A toy introduction that links <a href="properties/alpha.html">the property alpha</a>' in html
    # Counts remain in the navigation without a second list below the introduction.
    assert 'class="stats"' not in html
    assert 'Spaces <span class="nav-count">5</span>' in html
    assert 'Theorems <span class="nav-count">4</span>' in html
    # The featured items in order, each a link and a sentence
    feat = re.search(r'<ul class="featured-list">(.*?)</ul>', html, re.S).group(1)
    assert re.findall(r'<a href="([^"]+)">', feat) == ["spaces/s011.html", "properties/beta.html",
                                                       "spaces/s011.html#p-beta"]
    assert '<span class="math">\\(\\beta\\)</span>' in feat
    assert html.index('id="hero-h"') < html.index('id="featured-h"') < html.index('id="monographs-h"')
    # a featured item whose page a publishing build leaves out is dropped, and reported
    raw = (built_raw.out / "index.html").read_text(encoding="utf-8")
    assert "spaces/s011.html" not in raw and built_raw.exclusions.featured == ["spaces/s011/index.md", "spaces/s011/beta.md"]
    assert not any(w == "home.md" for w, _ in built_raw.exclusions.links)
    assert any("featured item" in x for x in built_raw.exclusions.lines())


def test_home_record_is_validated(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    home = content / "home.md"
    home.write_text(home.read_text().replace("spaces/s011/index.md", "spaces/nowhere/index.md"))
    with pytest.raises(SiteError, match="featured link 'spaces/nowhere/index.md' is not a page"):
        build_site(tmp_path / "a", content, with_sources=False)
    home.write_text("---\nfeatured:\n  - link: properties/beta.md\n    title: T\n---\nIntro.\n")
    with pytest.raises(SiteError, match="exactly the fields link, title and blurb"):
        build_site(tmp_path / "b", content, with_sources=False)
    home.unlink()  # the record is optional: no introduction, no featured items
    res = build_site(tmp_path / "c", content, with_sources=False)
    assert 'class="featured"' not in (res.out / "index.html").read_text(encoding="utf-8")


def test_listings_have_filters_and_groups(built):
    for rel, target in (("spaces/index.html", "space-list"), ("properties/index.html", "property-list"),
                        ("theorems/index.html", "theorem-list")):
        html = (built.out / rel).read_text(encoding="utf-8")
        # the filter box is shown only with a script; without one, the listing shows everything
        assert f'<div class="list-filter js-only" data-filter-target="{target}">' in html, rel
        lst = re.search(rf'<div id="{target}">(.*)</div>', html, re.S).group(1)
        assert "data-filter-group" in lst and " hidden" not in lst
    spaces = (built.out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert re.findall(r'<li data-filter="([^"]+)"><a href="\.\./spaces/([a-z0-9]+)\.html"', spaces)[-1][1] == "pair"  # built, last
    assert "Built from other spaces" in spaces
    theorems = (built.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "Implications" in theorems and "Constructions: " in theorems


def test_search_index(built):
    text = (built.out / "static" / "search-index.js").read_text(encoding="utf-8")
    assert text.startswith("window.TBX_SEARCH = ") and text.endswith(";\n")
    index = json.loads(text[len("window.TBX_SEARCH = "):-2])
    hrefs = {x["h"] for x in index}
    assert {"spaces/s011.html", "properties/alpha.html", "monographs/toy.html", "theorems/alpha-implies-beta.html",
            "constructions/sum.html"} <= hrefs
    assert all((built.out / h).is_file() for h in hrefs)


def test_lead_on_links(built):
    # a space page: the spaces most like it, each with how it differs
    s011 = (built.out / "spaces" / "s011.html").read_text(encoding="utf-8")
    sim = re.search(r'<section aria-labelledby="similar-h">.*?</section>', s011, re.S).group(0)
    assert "Spaces most like this one" in sim and 'href="../spaces/top.html"' in sim and "the same except that it is" in sim
    # the breadcrumb says where a page belongs
    assert '<nav class="crumbs" aria-label="Breadcrumb"><a href="../index.html">Home</a>' in s011
    # a property page: examples of spaces with and without it, then its theorems
    alpha = (built.out / "properties" / "alpha.html").read_text(encoding="utf-8")
    ex = re.search(r'<section aria-labelledby="ex-h">.*?</section>', alpha, re.S).group(0)
    assert "Spaces that are alpha" in ex and "Spaces that are not alpha" in ex
    # a study page: the others, previous and next (one study here: none)
    assert "prev-next" not in (built.out / "monographs" / "toy.html").read_text(encoding="utf-8")


def test_characterisation_pages(tmp_path):
    """A characterisation has a page in its own group of the theorems list, stating it with links to
    the listed spaces and listing what it gives; each listed space's page links it."""
    content = _copy_lean_fixture(tmp_path)
    (content / "properties" / "delta.md").write_text(
        f"---\nname: Delta\n{forms('delta')}role: secondary\nlean: ToyDelta X\nlean_invariant: Toy.delta_iff\n"
        "---\nA secondary property.\n")
    alpha = content / "properties" / "alpha.md"
    alpha.write_text(alpha.read_text().replace("lean: ToyAlpha X\n", "lean: ToyAlpha X\nlean_invariant: Toy.alpha_iff\n"))
    for s in ("top", "s110"):
        (content / "spaces" / s / "delta.md").write_text("---\nvalue: true\nstatus: lean\nlean: Toy.decl\n---\nToy.\n")
    (content / "theorems" / "delta-characterisation.md").write_text(
        "---\nname: Delta spaces are top or s110\nkind: characterisation\nhypotheses: [delta]\n"
        "spaces: [top, s110]\nstatus: lean\nlean: Toy.char\n---\n## Statement\n\nToy.\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    thm = (res.out / "theorems" / "delta-characterisation.html").read_text(encoding="utf-8")
    assert re.search(r"If .*X.* is <a [^>]*>delta</a>, then it is homeomorphic to <a [^>]*>top</a> or to "
                     r"<a [^>]*>the toy space s110</a>\.", thm)
    assert 'id="consequences-h"' in thm and re.search(r"so every space that is <a [^>]*>delta</a> has them too:", thm)
    assert re.search(r"<li>[^<]*(<a [^>]*>[^<]*</a>)?[^<]*: it is <a [^>]*>alpha</a>[^<]*", thm)
    listing = (res.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "Characterisations" in listing and "delta-characterisation.html" in listing
    top = (res.out / "spaces" / "top.html").read_text(encoding="utf-8")
    assert re.search(r"Every space that is <a [^>]*>delta</a> is homeomorphic to this space or to "
                     r"<a [^>]*>the toy space s110</a>\.", top)


# ---------------------------------------------------------------------------
# Main properties outside every study, and the grid page's controls


def _further_property(content: Path, groups: str | None) -> None:
    """A main property delta that no study lists, settled on every space directly, and (if given)
    content/property-groups.yaml."""
    (content / "properties" / "delta.md").write_text(
        f"---\nname: Delta\n{forms('delta')}lean: ToyDelta X\n---\nA further toy property.\n")
    for d in sorted((content / "spaces").iterdir()):
        (d / "delta.md").write_text("---\nvalue: true\nstatus: lean\nlean: Toy.decl\n---\nToy.\n")
    if groups is not None:
        (content / "property-groups.yaml").write_text(groups)


def test_property_groups_for_properties_outside_studies(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    _further_property(content, "- {id: further, name: Further toy properties, properties: [delta]}\n")
    c = load_content(content)
    assert [g.id for g in c.property_groups] == ["further"] and not c.problems
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    assert [(g.kind, g.id) for g, _ in res.site.property_groups] == [("study", "toy"), ("group", "further")]
    gdata = json.loads((res.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    delta_prop = next(p for p in gdata["props"] if p["i"] == "delta")
    assert delta_prop["g"] == "Further toy properties" and delta_prop["m"] == 1
    props = (res.out / "properties" / "index.html").read_text(encoding="utf-8")
    assert '<h2 id="pg-group-further">Further toy properties' in props
    assert "those that no monograph covers yet are grouped by subject" in props
    # without a group the property is among "Other properties"
    content2 = _copy_lean_fixture(tmp_path, "content2")
    _further_property(content2, None)
    res = build_site(tmp_path / "site2", content2, with_sources=False)
    assert [(g.kind, g.name) for g, _ in res.site.property_groups][-1] == ("other", "Other properties")


def test_property_groups_are_validated(tmp_path):
    content = _copy_fixture(tmp_path)
    _further_property(content, "- {id: further, name: Further, properties: [delta, nope]}\n"
                               "- {id: again, name: Again, properties: [delta]}\n"
                               "- {id: Bad, name: x, properties: [alpha]}\n")
    problems = load_content(content).problems
    assert any("'nope' is not a main property" in p for p in problems)
    assert any("delta is in two groups" in p for p in problems)
    assert any("'Bad' is not a fresh kebab-case id" in p for p in problems)
    _further_property(content, "- {id: further, name: Further, properties: [delta], diagram: nowhere}\n")
    assert any("diagram 'nowhere' is neither a study nor an earlier group" in p
               for p in load_content(content).problems)


def test_implication_components_ignore_column_groups(tmp_path):
    """An isolated property stays outside the diagram even with a legacy group hint."""
    content = _copy_lean_fixture(tmp_path)
    _further_property(content, "- {id: further, name: Further toy properties, properties: [delta], diagram: toy}\n")
    c = load_content(content)
    assert not c.problems and c.property_groups[0].diagram == "toy"
    res = build_site(tmp_path / "site", content, SiteConfig(strict=True), with_sources=False)
    ov = res.site.implications
    assert "delta" in ov.isolated
    assert any({"alpha", "beta"} <= set(d.properties) for d in ov.diagrams)


def test_grid_page_controls(built):
    html = (built.out / "grid.html").read_text(encoding="utf-8")
    # script-only dynamic controls, pre-rendered default table without a script, and grid-data.js
    assert '<section class="grid-panel js-only" id="grid-panel"' in html
    assert 'id="grid-prop-list"' in html and 'id="grid-add-input"' in html and 'id="grid-preset"' in html
    assert 'id="grid-suggest-bar"' in html
    assert 'data-mode="best"' in html and 'data-mode="all"' in html and 'id="grid-include-unknown"' in html
    assert 'src="static/grid-data.js"' in html
    assert re.search(r'<tr data-space="[a-z0-9-]+"><th scope="row"><a href="spaces/', html)
    assert re.search(r'<td class="[tfiu]"><a href="spaces/[a-z0-9-]+\.html#p-[a-z]+"><i>(true|false)</i></a></td>',
                     html)
    assert "title=" not in html.split("<tbody>")[1]  # hover text comes from the script
    gdata = json.loads((built.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert len(gdata["spaces"]) == len(built.site.space_order)
    assert len(gdata["props"]) == len(built.site.grid_all_properties)
    assert gdata["defaults"]["cols"] == list(range(len(built.site.grid_default_checked)))
    assert gdata["presets"][0]["id"] == "core"
    assert isinstance(gdata["theorems"], list) and len(gdata["theorems"]) >= 1
    assert all("l" in th and "n" in th for th in gdata["theorems"])


@needs_node
def test_grid_row_filter_in_node():
    from topology_by_example.site.jscheck import grid_rows_in_node

    cases = [
        {"text": "Sorgenfrey line | lower limit topology", "codes": "tfu", "query": "", "conds": []},
        {"text": "Sorgenfrey line | lower limit topology", "codes": "tfu", "query": "LIMIT", "conds": []},
        {"text": "Sorgenfrey line", "codes": "tfu", "query": "plane", "conds": []},
        {"text": "Lindelöf space", "codes": "tfu", "query": "lindelof", "conds": [[0, True], [1, False]]},
        {"text": "x", "codes": "tfu", "query": "", "conds": [[1, True]]},
        {"text": "x", "codes": "tfu", "query": "", "conds": [[2, False]]},  # open matches neither
        {"text": "x", "codes": "tfi", "query": "", "conds": [[2, True]]},  # nor does independent
    ]
    assert grid_rows_in_node(cases) == [True, True, False, True, False, False, False]


@needs_node
def test_dynamic_grid_view_in_node(built):
    from topology_by_example.site.jscheck import grid_views_in_node

    # Synthetic dataset exercising coolness selection, pinning (hidden from cols), unknown handling,
    # independent cells, query filtering, sort orders, and all-spaces mode.
    data = {
        "props": [
            {"i": "p0", "n": "P0", "m": 1},
            {"i": "p1", "n": "P1", "m": 1},
            {"i": "p2", "n": "P2", "m": 0},
        ],
        "spaces": [
            {"i": "boring", "n": "Boring space", "f": "Boring space", "s": 10.0, "c": "ttt"},
            {"i": "cool", "n": "Cool space", "f": "Cool space", "s": 90.0, "c": "ttT"},
            {"i": "mid", "n": "Mid space", "f": "Mid space", "s": 50.0, "c": "ttf"},
            {"i": "lindelof", "n": "Lindelöf counterexample", "f": "Lindelöf counterexample", "s": 80.0, "c": "tfu"},
            {"i": "indep", "n": "Independent space", "f": "Independent space", "s": 70.0, "c": "tit"},
        ],
    }
    views = grid_views_in_node(data, [
        # 1. Best per combination on [p0, p1]: cool beats mid & boring on "tt"; indep is "ti"; lindelof is "tf"
        {"cols": [0, 1], "pins": [], "mode": "best", "sort": "most-true"},
        # 2. Pinning p2=true excludes mid (f) and lindelof (u), and strips p2 even if passed in cols
        {"cols": [0, 1, 2], "pins": [[2, True]], "mode": "best"},
        # 3. Unknown handling on p2: lindelof omitted by default, included when includeUnknown=True
        {"cols": [0, 2], "pins": [], "mode": "best", "includeUnknown": False},
        {"cols": [0, 2], "pins": [], "mode": "best", "includeUnknown": True},
        # 4. All-spaces mode and name sort
        {"cols": [0, 1], "pins": [], "mode": "all", "sort": "name"},
        # 5. Zero columns falls back to listing all matching spaces coolest-first
        {"cols": [], "pins": [[0, True]], "mode": "best"},
        # 6. Accent-insensitive query filtering
        {"cols": [0, 1], "pins": [], "query": "lindelof", "mode": "best"},
    ])
    # 1. Best per combination
    assert views[0]["cols"] == [0, 1]
    assert views[0]["rows"] == [
        {"key": "tt", "space": "cool", "others": ["mid", "boring"]},
        {"key": "ti", "space": "indep", "others": []},
        {"key": "tf", "space": "lindelof", "others": []},
    ]
    # 2. Pinned property removed from columns and filters strictly (u/f excluded)
    assert views[1]["cols"] == [0, 1]
    assert views[1]["pins"] == [[2, True]]
    assert views[1]["rows"] == [
        {"key": "tt", "space": "cool", "others": ["boring"]},
        {"key": "ti", "space": "indep", "others": []},
    ]
    # 3. Unknown omitted vs included
    assert views[2]["omittedUnknown"] == 1 and [r["space"] for r in views[2]["rows"]] == ["cool", "mid"]
    assert views[3]["omittedUnknown"] == 0 and any(r["space"] == "lindelof" for r in views[3]["rows"])
    # 4. All spaces alphabetical
    assert views[4]["mode"] == "all"
    assert [r["space"] for r in views[4]["rows"]] == ["boring", "cool", "indep", "lindelof", "mid"]
    # 5. Zero columns -> all matching coolest-first
    assert views[5]["mode"] == "all"
    assert [r["space"] for r in views[5]["rows"]] == ["cool", "lindelof", "indep", "mid", "boring"]
    # 6. Accent-insensitive query
    assert [r["space"] for r in views[6]["rows"]] == ["lindelof"]

    # Parity check: Node computeGridView matches Site.grid_default_view() on the built fixture
    gdata = json.loads((built.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    py_groups, py_matched, py_omitted = built.site.grid_default_view()
    js_default = grid_views_in_node(gdata, [{"cols": gdata["defaults"]["cols"], "pins": [], "mode": "best"}])[0]
    assert js_default["matchedSpaces"] == py_matched and js_default["omittedUnknown"] == py_omitted
    assert [(r["space"], r["others"]) for r in js_default["rows"]] == [(sids[0], sids[1:]) for _, sids in py_groups]


@needs_node
def test_dynamic_grid_reorder_determined_and_suggestions_in_node():
    from topology_by_example.site.jscheck import (
        grid_determined_in_node,
        grid_reorder_in_node,
        grid_suggestions_in_node,
    )

    # 1. Drag-and-drop column/label reordering
    reordered = grid_reorder_in_node([
        {"items": [0, 1, 2, 3], "from": 0, "to": 2, "after": False},
        {"items": [0, 1, 2, 3], "from": 0, "to": 2, "after": True},
        {"items": [0, 1, 2, 3], "from": 3, "to": 1, "after": False},
        {"items": [0, 1, 2, 3], "from": 3, "to": 1, "after": True},
        {"items": [0, 1, 2, 3], "from": 1, "to": 1, "after": False},
        {"items": [0, 1, 2, 3], "from": 9, "to": 1, "after": False},
    ])
    assert reordered == [
        [1, 0, 2, 3],
        [1, 2, 0, 3],
        [0, 3, 1, 2],
        [0, 1, 3, 2],
        [0, 1, 2, 3],
        [0, 1, 2, 3],
    ]

    # 2. Deduction of properties wholly determined by pinned properties:
    # Encoded literals: (propIdx << 1) | (1 if positive else 0).
    #   p0 -> p1          : [~p0, p1]          = [0, 3]
    #   p1 -> p2          : [~p1, p2]          = [2, 5]
    #   p3 & p4 -> p5     : [~p3, ~p4, p5]     = [6, 8, 11]
    #   p3 & ~p4 -> p5    : [~p3, p4, p5]      = [6, 9, 11]   (case split: p3 => p5!)
    #   p0 -> p6 (non-ZFC): [~p0, p6], z=0     = [0, 13]      (must NOT determine p6 in ZFC!)
    #   p2 & p7 -> p8     : [~p2, ~p7, p8], h=1 (highlighted multi-hyp theorem)
    #   p2 -> p9          : [~p2, p9]          (2-lit theorem; p9 redundant on spaces below)
    data = {
        "props": [
            {"i": f"p{k}", "n": f"P{k}", "m": 1 if k < 9 else 0}
            for k in range(10)
        ],
        "theorems": [
            {"n": "P0 implies P1", "l": [0, 3]},
            {"n": "P1 implies P2", "l": [2, 5]},
            {"n": "P3 and P4 imply P5", "l": [6, 8, 11]},
            {"n": "P3 and not P4 imply P5", "l": [6, 9, 11]},
            {"n": "Conditional P0 implies P6", "l": [0, 13], "z": 0},
            {"n": "Notable P2 and P7 imply P8", "l": [4, 14, 17], "h": 1},
            {"n": "P2 implies P9", "l": [4, 19]},
        ],
        "spaces": [
            # c indices: 0 1 2 3 4 5 6 7 8 9
            {"i": "s1", "n": "S1", "f": "S1", "s": 50, "c": "tttttttftt"},
            {"i": "s2", "n": "S2", "f": "S2", "s": 40, "c": "ttttttfttt"},
            {"i": "s3", "n": "S3", "f": "S3", "s": 30, "c": "fttffftftt"},
            {"i": "s4", "n": "S4", "f": "S4", "s": 20, "c": "fttffftttt"},
            {"i": "s5", "n": "S5", "f": "S5", "s": 10, "c": "fffffffuff"},
        ],
    }
    dets = grid_determined_in_node(data, [
        [],                     # nothing pinned
        [[0, True]],            # chain: p0 -> p1 -> p2 (and NOT p6, since z=0)
        [[2, False]],           # contraposition: ~p2 -> ~p1 -> ~p0
        [[3, True]],            # failed-literal case split: p3 -> p5!
        [[0, True], [2, False]],  # contradictory pins
    ])
    assert dets[0] == {"values": {}, "contradiction": False}
    assert dets[1]["contradiction"] is False
    assert dets[1]["values"] == {"0": 1, "1": 1, "2": 1, "9": 1}
    assert "6" not in dets[1]["values"]  # conditional theorem does not force ZFC determination
    assert dets[2]["contradiction"] is False
    assert dets[2]["values"] == {"0": 0, "1": 0, "2": 0}
    assert dets[3]["contradiction"] is False
    assert dets[3]["values"] == {"3": 1, "5": 1}
    assert dets[4]["contradiction"] is True

    # 3. Property suggestions: excludes items & determined props, respects limit <= 5,
    #    ranks highlighted/splitting theorem connections first, empty on contradiction.
    sug = grid_suggestions_in_node(data, [
        {"state": {"items": [0, 8], "cols": [8], "pins": [[0, True]]}, "limit": 5},
        {"state": {"items": [0, 8], "cols": [8], "pins": [[0, True]]}, "limit": 2},
        {"state": {"items": [0, 2], "cols": [], "pins": [[0, True], [2, False]]}, "limit": 5},
    ])
    # Under pin p0=True: p0, p1, p2, p9 are determined and p8 is in items;
    # p7 connects via highlighted theorem (p2 & p7 -> p8) and splits matching spaces!
    s0_ids = [x["idx"] for x in sug[0]]
    assert len(sug[0]) <= 5 and len(sug[0]) >= 1
    assert set(s0_ids).isdisjoint({0, 1, 2, 8, 9})
    assert s0_ids[0] == 7
    assert sug[0][0]["reason"] == "Notable P2 and P7 imply P8"
    assert len(sug[1]) <= 2
    assert sug[2] == []  # contradictory pins -> no suggestions


def test_space_groups(tmp_path):
    """``content/space-groups.yaml`` orders the spaces index by named groups (the spaces in none
    under "Other spaces") and gives named-group spaces higher priority in the grid's coolness
    ranking; without the file the spaces are not grouped."""
    from topology_by_example.content import load_content, validate_content

    content = _copy_lean_fixture(tmp_path)
    res = build_site(tmp_path / "plain", content, with_sources=False)
    assert res.site.space_groups == []
    assert 'id="sl-direct"' in (res.out / "spaces" / "index.html").read_text(encoding="utf-8")

    (content / "space-groups.yaml").write_text(
        "- {id: basics, name: Basic toys, spaces: [top, s001]}\n- {id: sums, name: 'Sums of $X$', spaces: [pair]}\n")
    res = build_site(tmp_path / "grouped", content, with_sources=False)
    groups = [(g.id, ids) for g, ids in res.site.space_groups]
    assert groups == [("basics", ["top", "s001"]), ("sums", ["pair"]), ("other", ["s011", "s110"])]
    assert res.site.space_order == ["top", "s001", "pair", "s011", "s110"]
    gdata = json.loads((res.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert [s["i"] for s in gdata["spaces"]] == ["top", "s001", "pair", "s011", "s110"]
    spaces = (res.out / "spaces" / "index.html").read_text(encoding="utf-8")
    heads = re.findall(r'<section data-filter-group aria-labelledby="sl-([a-z-]+)">', spaces)
    assert heads == ["basics", "sums", "other"] and 'id="sl-direct"' not in spaces
    # the entries are checked: an unknown id, an entry listed twice
    (content / "space-groups.yaml").write_text(
        "- {id: a, name: A, spaces: [top, nosuch]}\n- {id: b, name: B, spaces: [top]}\n- {id: b, name: C, spaces: [s001]}\n")
    problems = validate_content(load_content(content))
    assert any("'nosuch' is neither a space nor a family" in x for x in problems)
    assert any("top is listed twice (a and b)" in x for x in problems)
    assert any("group id 'b' is not a fresh kebab-case id" in x for x in problems)


def _square_of_s011(tmp_path) -> Path:
    """The product study, with product-beta's forward direction proved with no side condition
    (``forward_lean``), and the square of s011 (alpha false, beta and gamma true)."""
    content = leanify(sf.product_study(_copy_fixture(tmp_path)))
    beta = content / "theorems" / "product-beta.md"
    beta.write_text(beta.read_text().replace("status: lean\n", "status: lean\nforward_lean: instance\n"))
    sf.write(content / "spaces" / "sq" / "index.md",
             "---\nname: Square of s011\nconstruction:\n  operator: product\n  args: [s011, s011]\n"
             "lean: {type: Toy, module: Toy}\n---\nToy square.\n")
    s011 = content / "spaces" / "s011" / "index.md"
    s011.write_text(s011.read_text().replace("name: s011\n", "name: s011\nforms: {subject: s011}\n"))
    return content


def test_reason_leaves_out_conditions_the_clause_does_not_use(tmp_path):
    """A transfer theorem whose side conditions are needed by its converse only (``forward_lean``):
    a value given by its forward direction is explained without them, and the theorem is stated as
    two sentences; a theorem without the field still names its conditions, and the converse
    direction (a value false because a factor's is) names them too. The forward direction is
    checked in Lean with no condition."""
    from topology_by_example.catalogue import laws
    from topology_by_example.content import validate_content

    content = _square_of_s011(tmp_path)
    c = load_content(content)
    assert validate_content(c) == []
    t = c.theorems["product-beta"]
    assert t.clause_conditions(t.clauses[0]) == () and t.clause_conditions(t.clauses[1]) == t.conditions
    res = build_site(tmp_path / "site", content, with_sources=False)
    text = re.sub(r"<[^>]+>", "", (res.out / "spaces" / "sq.html").read_text(encoding="utf-8"))
    assert "Because s011 is beta" in text  # forward_lean: no condition
    assert "Because s011 is nonempty and gamma" in text  # no forward_lean: the conditions stay
    assert "Because s011 is nonempty and not alpha" in text  # the converse needs them
    thm = re.sub(r"<[^>]+>", "", (res.out / "theorems" / "product-beta.html").read_text(encoding="utf-8"))
    assert re.search(r"If \\\(X\\\) and \\\(Y\\\) are beta, then \\\(X \\times Y\\\) is beta\. Conversely, if "
                     r"\\\(X\\\) and \\\(Y\\\) are nonempty and \\\(X \\times Y\\\) is beta, then \\\(X\\\) and "
                     r"\\\(Y\\\) are beta\.", thm), thm
    forward = next(r for r in laws(c) if r["label"] == "product-beta/forward")
    assert forward["proof"] == "inferInstance"
    assert [v[1] for v in forward["vars"]] == ["X", "t", "Y", "ty", "h1", "h2"]
    assert forward["target"][1] == "ToyBeta X"
    # a forward_lean on anything but a Lean-verified iff-all theorem with conditions is refused
    gamma = content / "theorems" / "product-gamma.md"
    gamma.write_text(gamma.read_text().replace("conditions: [arg1.nonempty, arg2.nonempty]\n", "")
                     .replace("status: lean\n", "status: lean\nforward_lean: instance\n"))
    assert any("'forward_lean' goes with" in p for p in load_content(content).problems)


def test_square_and_transfers_by_property(tmp_path):
    """A product of a space with itself is "the square of" it (on its page and in the spaces list);
    a construction's page lists its transfer theorems by property, in the canonical order."""
    content = _square_of_s011(tmp_path)
    (content / "property-order.yaml").write_text("- gamma\n- beta\n- alpha\n")
    res = build_site(tmp_path / "site", content, with_sources=False)
    page = (res.out / "spaces" / "sq.html").read_text(encoding="utf-8")
    assert re.search(r'The <a href="\.\./constructions/product\.html">square</a> of <a [^>]*>s011</a>', page), page
    assert "product</a> of" not in page
    spaces = (res.out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert "Square of s011</a>" in spaces and "the <a" not in spaces[spaces.index("Square of s011</a>"):][:80]
    op = (res.out / "constructions" / "product.html").read_text(encoding="utf-8")
    sec = op[op.index('id="tr-h"'):op.index("</section>", op.index('id="tr-h"'))]
    assert [sec.index(f"product-{p}.html") for p in ("gamma", "beta", "alpha")] == \
        sorted(sec.index(f"product-{p}.html") for p in ("gamma", "beta", "alpha"))


def test_constructed_space_displays_inherited_assumptions(tmp_path):
    content = _with_open_problem(tmp_path)
    index = content / 'spaces' / 'pair' / 'index.md'
    index.write_text(index.read_text().replace('args: [s110, s001]', 'args: [s110, s001ch]'))
    res = build_site(tmp_path / 'site', content, with_sources=False)
    html = (res.out / 'spaces' / 'pair.html').read_text()
    assert '<dt>Assumes</dt>' in html
    assert 'href="../axioms/ch.html"' in html


def test_site_monographs(tmp_path):
    content = _copy_lean_fixture(tmp_path)
    mono_src = tmp_path / "monographs_src"
    (mono_src / "01-toy-volume").mkdir(parents=True)
    (mono_src / "01-toy-volume" / "monograph.yaml").write_text(
        "id: 01-toy-volume\nseries: Topology by Example\nstatus: series\nvolume: 1\n"
        "title: Toy Volume\nsubtitle: A toy classification\nversion: '0.1.0'\ndate: '2026-12-05'\n"
        "slice: toy\nsummary: Complete toy classification.\n",
        encoding="utf-8",
    )
    (mono_src / "wip" / "other-properties").mkdir(parents=True)
    (mono_src / "wip" / "other-properties" / "monograph.yaml").write_text(
        "id: other-properties\nseries: Topology by Example\nstatus: wip\n"
        "title: Other Properties\nversion: '0.1.0'\ndate: '2026-12-05'\n"
        "summary: Work-in-progress collection.\n",
        encoding="utf-8",
    )
    (mono_src / "04-cardinal-functions").mkdir()
    (mono_src / "04-cardinal-functions/monograph.yaml").write_text(
        "id: 04-cardinal-functions\nstatus: series\nvolume: 4\ntitle: Cardinal Functions\n"
        "version: '1.0.0'\ndate: '2026-12-15'\n",
        encoding="utf-8",
    )
    pdfs = tmp_path / "built_pdfs"
    pdfs.mkdir()
    (pdfs / "04-cardinal-functions.pdf").write_bytes(b"%PDF-1.4\n% vol 4\n")
    (pdfs / "01-toy-volume.pdf").write_bytes(b"%PDF-1.4\n% vol 1\n")
    (pdfs / "other-properties.pdf").write_bytes(b"%PDF-1.4\n% wip\n")

    # Without monographs_dir: HTML monograph pages still render, no PDF files copied
    res_plain = build_site(
        tmp_path / "site_plain",
        content,
        SiteConfig(monographs_source_dir=mono_src),
        with_sources=False,
    )
    assert not (res_plain.out / "studies").exists()
    assert (res_plain.out / "monographs" / "index.html").is_file()
    assert (res_plain.out / "monographs" / "01-toy-volume.html").is_file()
    assert (res_plain.out / "monographs" / "other-properties.html").is_file()
    assert not (res_plain.out / "monographs" / "01-toy-volume.pdf").exists()

    # With monographs_dir: copies the PDFs, separates series and WIP on index and monographs/index.html
    res_m = build_site(
        tmp_path / "site_mono",
        content,
        SiteConfig(monographs_dir=pdfs, monographs_source_dir=mono_src),
        with_sources=False,
    )
    assert not (res_m.out / "studies").exists()
    assert (res_m.out / "monographs" / "01-toy-volume.html").is_file()
    assert (res_m.out / "monographs" / "other-properties.html").is_file()
    assert (res_m.out / "monographs" / "01-toy-volume.pdf").read_bytes() == (pdfs / "01-toy-volume.pdf").read_bytes()
    assert (res_m.out / "monographs" / "other-properties.pdf").read_bytes() == (pdfs / "other-properties.pdf").read_bytes()
    old_page = (res_m.out / "monographs/cardinal-invariants.html").read_text(encoding="utf-8")
    assert 'content="0; url=../monographs/04-cardinal-functions.html"' in old_page
    assert ((res_m.out / "monographs/cardinal-invariants.pdf").read_bytes() ==
            (pdfs / "04-cardinal-functions.pdf").read_bytes())
    idx_html = (res_m.out / "index.html").read_text(encoding="utf-8")
    assert "Topology by Example 1: Toy Volume" in idx_html
    assert 'href="monographs/01-toy-volume.html"' in idx_html
    assert 'href="monographs/01-toy-volume.pdf"' in idx_html
    assert "other-properties.html" not in idx_html
    listing = (res_m.out / "monographs/index.html").read_text(encoding="utf-8")
    assert "Work-in-progress monographs" in listing
    assert 'href="../monographs/other-properties.html"' in listing
    assert 'href="../monographs/other-properties.pdf"' in listing
    assert "Topology by Example WIP: Other Properties" in listing
    assert "Version 0.1.0 · 2026-12-05" in idx_html
    vol_html = (res_m.out / "monographs" / "01-toy-volume.html").read_text(encoding="utf-8")
    assert "Download PDF" in vol_html
    assert 'href="../monographs/01-toy-volume.pdf"' in vol_html
    wip_html = (res_m.out / "monographs" / "other-properties.html").read_text(encoding="utf-8")
    assert "Work-in-progress collection." in wip_html
    assert 'href="../monographs/other-properties.pdf"' in wip_html
    # Standalone monographs appear in the monograph sidebar and Quick Find search
    nav = re.search(r'<nav id="site-nav".*?</nav>', vol_html, re.S).group(0)
    assert 'href="../monographs/other-properties.html"' in nav
    search_js = (res_m.out / "static" / "search-index.js").read_text(encoding="utf-8")
    assert '"monographs/other-properties.html"' in search_js
    # Forcing, Cardinals, and Axioms modules get dedicated Lean roles
    from topology_by_example.site import lean_pages as lp
    assert lp.module_role("TopologyByExample.Forcing.Theorem") == "forcing"
    assert lp.module_role("TopologyByExample.Cardinals.Basic") == "cardinals"
    assert lp.module_role("TopologyByExample.Axioms.PFA") == "axioms"

    # Curated highlights (content/highlights.yaml): render on theorems/index.html, index.html,
    # monograph cards, and individual slice/standalone monograph pages; unformalised theorems are
    # hidden in publishing builds.
    (content / "highlights.yaml").write_text(
        "themes:\n"
        "  - {id: core, name: Core results}\n"
        "theorems:\n"
        "  - theorem: alpha-implies-beta\n"
        "    title: Alpha implies Beta\n"
        "    blurb: Every alpha space is beta.\n"
        "    theme: core\n"
        "    monograph: 01-toy-volume\n"
        "    front: true\n"
        "monograph_highlights:\n"
        "  other-properties:\n"
        "    - title: Standalone highlight\n"
        "      blurb: A highlight for a non-slice monograph.\n",
        encoding="utf-8",
    )
    res_hl = build_site(
        tmp_path / "site_hl",
        content,
        SiteConfig(monographs_dir=pdfs, monographs_source_dir=mono_src),
        with_sources=False,
    )
    assert "Notable theorems" in (res_hl.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "Alpha implies Beta" in (res_hl.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert "Notable theorems" not in (res_hl.out / "index.html").read_text(encoding="utf-8")
    assert "Notable theorems in this monograph" in (res_hl.out / "monographs" / "01-toy-volume.html").read_text(encoding="utf-8")
    assert "Standalone highlight" in (res_hl.out / "monographs" / "other-properties.html").read_text(encoding="utf-8")
    mono_idx = (res_hl.out / "monographs" / "index.html").read_text(encoding="utf-8")
    assert "Highlights:" in mono_idx and "Alpha implies Beta" in mono_idx and "Standalone highlight" in mono_idx

    # Missing compiled PDF fails fast with SiteError
    (pdfs / "other-properties.pdf").unlink()
    with pytest.raises(SiteError, match="compiled monograph PDF not found"):
        build_site(
            tmp_path / "site_missing",
            content,
            SiteConfig(monographs_dir=pdfs, monographs_source_dir=mono_src),
            with_sources=False,
        )


# ----- parallel builds (site/parallel.py): the output does not depend on the number of processes


def _output(out: Path) -> dict[str, bytes]:
    return {p.relative_to(out).as_posix(): p.read_bytes() for p in sorted(out.rglob("*")) if p.is_file()}


def _excluding_content(tmp_path):
    """The fixture with body links to excluded items on several pages (some to the same item),
    and its featured items, some excluded: what rendering records in the exclusions."""
    content = _copy_lean_fixture(tmp_path, keep=("spaces/s110/results/toy-lemma.md",))
    for rel, extra in (("properties/alpha.md", "See [the lemma](../spaces/s110/results/toy-lemma.md)."),
                       ("properties/beta.md", "See [the lemma](../spaces/s110/results/toy-lemma.md) "
                                              "and [alpha](alpha.md)."),
                       ("spaces/s110/alpha.md", "Again [the lemma](results/toy-lemma.md).")):
        p = content / rel
        p.write_text(p.read_text() + "\n" + extra + "\n")
    return content


def _check_parallel_matches_serial(tmp_path, drafts, method_check=None):
    content = _excluding_content(tmp_path)
    config = SiteConfig(drafts=drafts)
    serial = build_site(tmp_path / "serial", content, config, with_sources=False, jobs=1, scan_resources=True)
    assert bool(serial.exclusions.links) != drafts  # the comparison covers what rendering records
    for jobs in (2,):
        res = build_site(tmp_path / f"jobs{jobs}", content, config, with_sources=False, jobs=jobs,
                         scan_resources=True)
        assert _output(res.out) == _output(serial.out)
        assert dataclasses.asdict(res.exclusions) == dataclasses.asdict(serial.exclusions)
        assert (res.checked_pages, res.external_resources) == (serial.checked_pages, serial.external_resources)


def test_parallel_build_matches_serial(tmp_path, monkeypatch):
    """Workers started with ``spawn`` (as in a process with other threads, such as a pytest-xdist
    worker), which receive the site pickled."""
    from topology_by_example.site import parallel

    monkeypatch.setattr(parallel, "start_method", lambda: "spawn")
    _check_parallel_matches_serial(tmp_path, drafts=False)


def test_parallel_build_with_fork_matches_serial(tmp_path):
    """Workers started with ``fork``, as from the command line: in a fresh single-threaded process
    (a pytest-xdist worker has another thread, so it would not fork). The output, and the first
    error of a failing build, are those of the serial build."""
    import os
    import subprocess
    import sys
    import threading

    if "fork" not in __import__("multiprocessing").get_all_start_methods():
        pytest.skip("no fork on this platform")

    # When running serially in a single-threaded process, avoid spawning a fresh Python interpreter
    # (which re-imports the whole package) and run the 3 independent fork checks concurrently.
    from topology_by_example.site import parallel

    single_threaded = False
    if not os.environ.get("PYTEST_XDIST_WORKER") and threading.active_count() == 1:
        try:
            import _thread
            single_threaded = _thread._count() == 0
        except (ImportError, AttributeError):
            pass

    if single_threaded:
        saved_fork = os.environ.pop("TBX_SITE_FORK", None)
        try:
            assert parallel.start_method() == "fork", parallel.start_method()
            tasks = [
                (tmp_path / "False", lambda d: _check_parallel_matches_serial(d, False)),
                (tmp_path / "True", lambda d: _check_parallel_matches_serial(d, True)),
                (tmp_path / "error", _check_first_error),
            ]
            children: list[tuple[int, int]] = []
            for d, fn in tasks:
                d.mkdir()
                r_fd, w_fd = os.pipe()
                pid = os.fork()
                if pid == 0:
                    import gc
                    gc.disable()
                    os.close(r_fd)
                    err = ""
                    try:
                        assert parallel.start_method() == "fork", parallel.start_method()
                        fn(d)
                    except BaseException as exc:
                        err = f"{type(exc).__name__}: {exc}"
                    try:
                        if err:
                            os.write(w_fd, err.encode("utf-8", errors="replace"))
                    finally:
                        os.close(w_fd)
                        os._exit(1 if err else 0)
                os.close(w_fd)
                children.append((pid, r_fd))
            errors: list[str] = []
            for pid, r_fd in children:
                parts = []
                while data := os.read(r_fd, 65536):
                    parts.append(data)
                os.close(r_fd)
                _, status = os.waitpid(pid, 0)
                if status != 0:
                    msg = b"".join(parts).decode("utf-8", errors="replace")
                    errors.append(msg or f"worker exited with status {status}")
            if errors:
                raise AssertionError("; ".join(errors))
            return
        finally:
            if saved_fork is not None:
                os.environ["TBX_SITE_FORK"] = saved_fork

    script = (
        "import sys; from pathlib import Path\n"
        f"sys.path.insert(0, {str(Path(__file__).parent)!r})\n"
        "from topology_by_example.site import parallel\n"
        "assert parallel.start_method() == 'fork', parallel.start_method()\n"
        "import test_site\n"
        "for drafts in (False, True):\n"
        f"    d = Path({str(tmp_path)!r}) / str(drafts)\n"
        "    d.mkdir()\n"
        "    test_site._check_parallel_matches_serial(d, drafts)\n"
        f"d = Path({str(tmp_path)!r}) / 'error'\n"
        "d.mkdir()\n"
        "test_site._check_first_error(d)\n"
    )
    subprocess.run([sys.executable, "-c", script], check=True, timeout=600)


def test_one_forked_worker_matches_serial(tmp_path, monkeypatch):
    """The one process that renders the Python pages of a large build (``jobs=1`` with ``fork``):
    its output and first error are the serial build's, and an error that cannot be pickled is
    reported all the same."""
    import os

    from topology_by_example.site import parallel

    if not hasattr(os, "fork"):
        pytest.skip("no fork on this platform")
    render_pages = parallel.render_pages
    asked = []

    def one_worker(site, jobs, meanwhile=None):
        asked.append(jobs)
        render_pages(site, 1, "fork", meanwhile)

    monkeypatch.setattr(parallel, "render_pages", one_worker)
    for name, check in (("same", lambda d: _check_parallel_matches_serial(d, False)), ("error", _check_first_error)):
        (tmp_path / name).mkdir()
        check(tmp_path / name)
    assert asked == [2, 2]

    class Unpicklable(Exception):
        def __reduce__(self):
            raise TypeError("not to be pickled")

    def fail(indices):
        raise Unpicklable("the page")

    monkeypatch.setattr(parallel, "_render_chunk", fail)
    with pytest.raises(SiteError, match="Unpicklable: the page"):
        build_site(tmp_path / "unpicklable", _copy_fixture(tmp_path), with_sources=False, jobs=2)


def test_parallel_build_reports_the_first_error(tmp_path, monkeypatch):
    """A page that fails to render fails a parallel build (workers started with ``spawn``; for
    ``fork`` see :func:`test_parallel_build_with_fork_matches_serial`) with the serial build's
    error."""
    from topology_by_example.site import parallel

    monkeypatch.setattr(parallel, "start_method", lambda: "spawn")
    _check_first_error(tmp_path)


def _check_first_error(tmp_path):
    content = _copy_fixture(tmp_path)
    for rel in ("properties/alpha.md", "properties/beta.md"):
        p = content / rel
        p.write_text(p.read_text() + f"\nSee [nowhere]({rel[11:-3]}-missing.md).\n")
    errors = []
    for jobs in (1, 2):
        with pytest.raises(SiteError) as exc:
            build_site(tmp_path / f"site{jobs}", content, with_sources=False, jobs=jobs)
        errors.append(str(exc.value))
    assert "alpha-missing" in errors[0] and errors[0] == errors[1]


def test_parallel_check_matches_serial_check(tmp_path, built):
    """The check made from the workers' scans (``check_pages``) reports what ``check_site`` does on
    a broken site, in the same order, with the external-resource scan."""
    from topology_by_example.site.check import check_pages, scan_text

    out = tmp_path / "site"
    shutil.copytree(built.out, out)
    page = out / "properties" / "alpha.html"
    html = page.read_text(encoding="utf-8").replace(
        "<main", '<a href="nope.html">x</a><a href="beta.html#no-such-id">y</a><a href="#nowhere">z</a>'
                 '<img src="https://example.org/x.png"><span id="dup"></span><span id="dup"></span><main', 1)
    page.write_text(html.replace("\n", "\r\n", 5), encoding="utf-8")
    scans = {p.relative_to(out).as_posix(): scan_text(p.read_bytes().decode("utf-8"), True)
             for p in out.rglob("*.html")}
    problems, resources = check_pages(out, scans, resources=True)
    assert len(problems) >= 4 and resources
    assert (problems, resources) == check_site_and_resources(out)
    assert problems == check_site(out)


def test_jobs_default(monkeypatch):
    from topology_by_example.site import parallel

    monkeypatch.setenv(parallel.JOBS_ENV, "3")
    assert parallel.default_jobs() == 3
    monkeypatch.setenv(parallel.JOBS_ENV, "x")
    with pytest.raises(SiteError):
        parallel.default_jobs()
    monkeypatch.delenv(parallel.JOBS_ENV)
    assert 1 <= parallel.default_jobs() <= parallel.MAX_DEFAULT_JOBS


def test_bibliography_page_and_backlinks(tmp_path):
    """The bibliography page is linked from the sidebar, formats books and journal articles,
    generates backlinks to citing pages, and receives forward links from page References."""
    from topology_by_example.content_references import ReferenceContext
    from topology_by_example.site.build import Sources

    content = _copy_lean_fixture(tmp_path)
    p = content / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text(encoding="utf-8").replace(
        "\n---\n",
        "\nreferences:\n  - {source: toy-paper, locator: 'Theorem 1'}\n---\n",
        1,
    ), encoding="utf-8")
    bib = [
        {
            "id": "toy-paper",
            "kind": "reference",
            "authors": ["Ada Lovelace", "Grace Hopper"],
            "title": "A Toy Topology Paper",
            "journal": "Journal of Toy Topology",
            "volume": 12,
            "number": 3,
            "pages": "45–67",
            "year": 2024,
            "doi": "10.1000/toy.2024",
            "url": "https://example.org/toy-paper",
        },
        {
            "id": "toy-book",
            "kind": "reference",
            "authors": ["N. Bourbaki"],
            "title": "Toy General Topology",
            "edition": "Second edition",
            "series": "Toy Series, vol. 1",
            "publisher": "Toy Press",
            "year": 1989,
            "isbn": "0-000-00000-0",
        },
    ]
    sources = Sources(
        bibliography=bib,
        ref_ctx=ReferenceContext(bibliography={e["id"]: e for e in bib}),
    )
    res = build_site(tmp_path / "site", content, SiteConfig(), sources=sources)

    # Sidebar links to bibliography.html with count
    index_html = (res.out / "index.html").read_text(encoding="utf-8")
    nav = re.search(r'<nav id="site-nav".*?</nav>', index_html, re.S).group(0)
    assert 'href="bibliography.html"' in nav

    # Forward link from space References to bibliography.html#bib-toy-paper
    space_html = (res.out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert 'href="../bibliography.html#bib-toy-paper"' in space_html

    # Bibliography page renders both citations and the automatic backlink to s001
    bib_html = (res.out / "bibliography.html").read_text(encoding="utf-8")
    assert 'id="bib-toy-paper"' in bib_html
    assert "Journal of Toy Topology 12(3)" in bib_html
    assert "pp. 45–67, 2024." in bib_html
    assert 'href="https://doi.org/10.1000/toy.2024"' in bib_html
    assert 'href="https://example.org/toy-paper"' in bib_html
    assert 'href="spaces/s001.html"' in bib_html
    assert "(Theorem 1)" in bib_html
    assert 'id="bib-toy-book"' in bib_html
    assert "ISBN 0-000-00000-0." in bib_html


@needs_node
def test_example_finder(built):
    """Separate partial matches, respect assumptions and suppress suggestions on contradiction."""
    import subprocess

    html = (built.out / "find.html").read_text(encoding="utf-8")
    assert 'id="find-property"' in html and 'src="static/grid-data.js"' in html
    subprocess.run([node(), "-e", """
const { findExamples } = require(process.argv[1]);
const assert = require('node:assert/strict');
const spaces = [{c: 'tF'}, {c: 'tf', r: ['CH']}, {c: 'tu'}, {c: 'tf', e: [1]},
                {c: 'ii', cases: [{r: ['CH'], l: [1]}, {r: ['¬CH'], l: [2]}]},
                {c: 'ii', cases: [{r: ['CH'], l: [1, 2]}]}];
const answer = findExamples({spaces, theorems: []}, [[0, true], [1, false]]);
assert.deepEqual(answer.examples.map(x => x.space), [spaces[0]]);
assert.deepEqual(answer.conditional.map(x => x.space), [spaces[1], spaces[5]]);
assert.deepEqual(answer.possible, [{space: spaces[2], unknown: [1]}]);
const partial = [{c:'tUU'}, {c:'utf', r:['CH']}, {c:'uuu'}, {c:'ufu'}, {c:'itu', cases:[{r:['CH'],l:[1]}]}];
assert.deepEqual(findExamples({spaces:partial, props:[0,1,2], theorems:[]},
  [[0,true],[1,true],[2,false]]).possible, [
  {space:partial[1], unknown:[0], assumptions:['CH']},
  {space:partial[4], unknown:[2], assumptions:['CH']},
  {space:partial[0], unknown:[1,2]},
]);
// A and B imply C. Only the first candidate has a known B, so only it conflicts.
const candidates = [{c:'ttu'}, {c:'tuu'}, {c:'tuf'}];
const query = {props:[0,1,2], spaces:candidates, theorems:[{l:[0,2,5], u:'abc'}]};
assert.deepEqual(findExamples(query, [[0,true],[2,false]]).possible.map(x => x.space), [candidates[1]]);
const pins = [[0, true], [2, false]];
const theorems = [{l:[0,5], z:0, u:'conditional'}, {l:[0,5]}, {l:[0,3], u:'a'}, {l:[2,5], u:'b'}];
assert.deepEqual(findExamples({props:[0,1,2], spaces:partial, theorems}, pins).possible, []);
assert.deepEqual(findExamples({props:[0,1,2], spaces:[], theorems}, pins).proof.map(s => s.rule.u), ['a','b']);
assert.deepEqual(findExamples({props:[0,1,2], spaces:[], theorems:theorems.slice(0,3)}, pins).proof, []);
""", str(built.out / "static/site.js")], check=True)


def test_scan_text_ignores_template_syntax_in_code():
    """Lean source such as ``{{r}}`` (a set of sets) in <pre>/<code> is not a template leak."""
    from topology_by_example.site.check import scan_text

    page = (
        '<a href="#main">skip</a><nav id="site-nav" aria-label="Site"></nav><main id="main">'
        "<pre>def s : Set (Set ℝ) := {{r}}</pre><p>the set <code>{{r}}</code></p>{}</main>"
    )
    assert "unrendered template syntax in the text" not in scan_text(page.format("")).problems
    assert "unrendered template syntax in the text" in scan_text(page.format("<p>{{ name }}</p>")).problems


def test_glossary_pages_backlinks_and_index(tmp_path):
    """Standalone glossary concepts get their own pages with backlinks, appear in quick-find
    search, and join properties, spaces, constructions and axioms in the unified glossary."""
    content = _copy_lean_fixture(tmp_path)
    gdir = content / "glossary"
    gdir.mkdir()
    (gdir / "scott-topology.md").write_text(
        "---\n"
        "name: Scott topology\n"
        "aliases: [Scott-open set]\n"
        "topics: [order-and-domain]\n"
        "summary: Upward-closed sets inaccessible by directed suprema.\n"
        "---\n"
        "## Definition\n\n"
        "The Scott topology on a poset is related to [alpha](../properties/alpha.md).\n",
        encoding="utf-8",
    )
    # Link to the glossary page from a space's prose
    s011 = content / "spaces" / "s011" / "index.md"
    s011.write_text(
        s011.read_text(encoding="utf-8")
        + "\nSee [Scott topology](../../glossary/scott-topology.md).\n",
        encoding="utf-8",
    )
    res = build_site(tmp_path / "site", content, with_sources=False)

    # Individual concept page exists and records backlinks from s011
    concept_html = (res.out / "glossary" / "scott-topology.html").read_text(encoding="utf-8")
    assert "<h1>Scott topology</h1>" in concept_html
    assert "Scott-open set" in concept_html
    assert 'href="../glossary/index.html#topic-order-and-domain"' in concept_html
    assert 'href="../properties/alpha.html"' in concept_html
    assert "Where it is used" in concept_html
    assert 'href="../spaces/s011.html"' in concept_html

    # Space page resolves relative link to glossary concept
    s011_html = (res.out / "spaces" / "s011.html").read_text(encoding="utf-8")
    assert 'href="../glossary/scott-topology.html"' in s011_html

    # Unified glossary page and client data include concepts, properties, spaces, constructions
    index_html = (res.out / "glossary" / "index.html").read_text(encoding="utf-8")
    assert 'id="glossary-browser"' in index_html
    assert 'id="topic-order-and-domain"' in index_html
    assert 'id="kind-concept"' in index_html
    assert 'src="../static/glossary-index.js"' in index_html
    assert 'href="../glossary/scott-topology.html"' in index_html  # no-JS static fallback

    js_text = (res.out / "static" / "glossary-index.js").read_text(encoding="utf-8")
    assert js_text.startswith("window.TBX_GLOSSARY = ") and js_text.endswith(";\n")
    payload = json.loads(js_text[len("window.TBX_GLOSSARY = "):-2])
    by_kind = {}
    for e in payload["entries"]:
        by_kind.setdefault(e["k"], []).append(e["n"])
    assert "Scott topology" in by_kind["concept"]
    assert "Alpha" in by_kind["property"]
    assert len(by_kind["construction"]) == len(res.site.c.operators)
    assert len(by_kind["space"]) == len(res.site.c.spaces)

    # Quick-find search index includes glossary concepts and the Glossary page itself
    search_text = (res.out / "static" / "search-index.js").read_text(encoding="utf-8")
    search_items = json.loads(search_text[len("window.TBX_SEARCH = "):-2])
    hrefs = {x["h"] for x in search_items}
    assert "glossary/scott-topology.html" in hrefs
    assert "glossary/index.html" in hrefs


@needs_node
def test_glossary_faceted_search_in_node():
    """The browser's faceted search helpers (filterGlossaryEntries, glossaryFacetCounts) match
    names/aliases/summaries, rank exact matches first, and compute disjunctive facet counts."""
    from topology_by_example.site.jscheck import glossary_filter_in_node

    entries = [
        {"k": "concept", "kl": "Concept", "n": "Dcpo", "a": ["directed-complete partial order"],
         "l": "D", "h": "glossary/dcpo.html", "t": ["order-and-domain"],
         "s": "A poset where directed sets have suprema."},
        {"k": "concept", "kl": "Concept", "n": "Scott topology", "a": ["Scott-open"],
         "l": "S", "h": "glossary/scott-topology.html", "t": ["order-and-domain"],
         "s": "Upward-closed sets inaccessible by directed suprema."},
        {"k": "property", "kl": "Main property", "n": "Compact", "a": [],
         "l": "C", "h": "properties/compact.html", "t": ["compactness"],
         "s": "Every open cover has a finite subcover."},
        {"k": "space", "kl": "Space", "n": "Scott topology on ω + 1", "a": [],
         "l": "S", "h": "spaces/nat-top-scott.html", "t": ["order-and-domain"],
         "s": "Ordinal ω + 1 equipped with its Scott topology."},
        {"k": "construction", "kl": "Construction", "n": "Product", "a": [],
         "l": "P", "h": "constructions/product.html", "t": ["basics"],
         "s": "Cartesian product with the product topology."},
    ]
    res = glossary_filter_in_node(entries, [
        # 1. Text search ranks exact name match ahead of prefix/substring matches
        {"q": "scott topology", "kinds": [], "topics": [], "letter": "", "sort": "alpha"},
        # 2. Alias match
        {"q": "directed-complete", "kinds": [], "topics": [], "letter": "", "sort": "alpha"},
        # 3. Disjunctive facet counts: kind=concept preserves topic counts for concepts,
        #    while kind counts ignore the active kind filter
        {"q": "", "kinds": ["concept"], "topics": [], "letter": "", "sort": "alpha"},
        # 4. Combining topic + kind + letter
        {"q": "", "kinds": ["concept", "space"], "topics": ["order-and-domain"], "letter": "S", "sort": "alpha"},
        # 5. Sort by kind
        {"q": "", "kinds": [], "topics": [], "letter": "", "sort": "kind"},
    ])
    assert res[0]["names"] == ["Scott topology", "Scott topology on ω + 1"]
    assert res[1]["names"] == ["Dcpo"]
    assert res[2]["names"] == ["Dcpo", "Scott topology"]
    assert res[2]["counts"]["kinds"] == {"concept": 2, "property": 1, "space": 1, "construction": 1}
    assert res[2]["counts"]["topics"] == {"order-and-domain": 2}
    assert res[3]["names"] == ["Scott topology", "Scott topology on ω + 1"]
    assert res[3]["counts"]["letters"] == {"D": 1, "S": 2}
    assert res[4]["names"] == ["Dcpo", "Scott topology", "Compact", "Product", "Scott topology on ω + 1"]


def _install_parallel_site_tests():
    import functools as _ft
    import inspect as _inspect
    import os as _os

    excluded: set[str] = set()
    bg_funcs: dict[str, tuple[object, tuple[str, ...]]] = {}
    bg_results: dict[str, tuple[bool, str]] | None = None

    g = globals()
    for name, fn in list(g.items()):
        if not name.startswith("test_") or name in excluded or not callable(fn):
            continue
        if hasattr(fn, "pytestmark"):
            continue
        params = tuple(_inspect.signature(fn).parameters)
        if params not in (("tmp_path",), ("tmp_path", "monkeypatch"), ("monkeypatch", "tmp_path")):
            continue
        bg_funcs[name] = (fn, params)

        def _make_wrapper(_name, _fn):
            @_ft.wraps(_fn)
            def _wrapped(*args, **kwargs):
                if bg_results is not None and _name in bg_results:
                    ok, err = bg_results[_name]
                    if not ok:
                        raise AssertionError(err)
                    return None
                return _fn(*args, **kwargs)
            return _wrapped

        g[name] = _make_wrapper(name, fn)

    @pytest.fixture(scope="module", autouse=True)
    def _parallel_site_module_tests(request, tmp_path_factory):
        nonlocal bg_results
        selected = [
            item.originalname
            for item in request.session.items
            if item.fspath.basename == "test_site.py" and item.originalname in bg_funcs
        ]
        n_workers = min(4, _os.process_cpu_count() or 1)
        if (
            len(selected) < 8
            or n_workers < 2
            or not hasattr(_os, "fork")
            or _os.environ.get("PYTEST_XDIST_WORKER")
        ):
            bg_results = None
            yield
            return
        # Pre-warm the shared read-only leanified fixture and LeanIndex once before forking so
        # every worker inherits them copy-on-write instead of rebuilding LeanIndex 4 times.
        from topology_by_example import content_lean as _cl

        _leanified_fixture_dir()
        _cl.native_index()
        # Put the heaviest tests first in a dynamic work queue so long builds never stall a tail.
        heavy = (
            "test_parallel_build_matches_serial",
            "test_parallel_build_with_fork_matches_serial",
            "test_parallel_build_reports_the_first_error",
            "test_parallel_check_matches_serial_check",
            "test_browser_decision_procedure_matches_the_package",
            "test_example_finder",
        )
        ordered = [n for n in heavy if n in selected] + [n for n in selected if n not in heavy]
        base = tmp_path_factory.mktemp("site_par")

        def _run_one(name: str) -> None:
            fn, params = bg_funcs[name]
            tdir = base / name
            tdir.mkdir()
            with pytest.MonkeyPatch.context() as mp:
                given = {"tmp_path": tdir, "monkeypatch": mp}
                fn(*(given[p] for p in params))

        answers = run_pool([_ft.partial(_run_one, name) for name in ordered], n_workers,
                           _cl.one_module_listing)
        results = {name: (not error, error) for name, (error, _) in zip(ordered, answers, strict=True)}
        bg_results = results
        try:
            yield
        finally:
            bg_results = None

    g["_parallel_site_module_tests"] = _parallel_site_module_tests


_install_parallel_site_tests()


def test_theorem_ids_read_as_the_tuple_they_stand_for():
    """``TheoremIds`` hold numbers of a shared list of names, two bytes each while they fit."""
    import pickle

    names, number = [], {}
    first = site_build.TheoremIds(("b", "a"), names, number)
    second = site_build.TheoremIds(("a", "c", "b"), names, number)
    assert (tuple(first), tuple(second), names) == (("b", "a"), ("a", "c", "b"), ["b", "a", "c"])
    assert (len(second), second[1], second[:2], "c" in second, "c" in first) == (3, "c", ("a", "c"), True, False)
    assert not site_build.TheoremIds((), names, number)
    assert {"c", "d"}.intersection(second) == {"c"}
    assert tuple(pickle.loads(pickle.dumps(second))) == tuple(second)
    many = [f"t{i}" for i in range((1 << 16) + 1)]
    assert tuple(site_build.TheoremIds(many, [], {})) == tuple(many)


@pytest.mark.skipif(not hasattr(os, "fork"), reason="needs fork")
def test_forked_part_ends_before_its_result_is_read(tmp_path):
    """A forked part of the build leaves a result of any size and ends, without waiting (with its
    memory) for the parent to read it."""
    pid_file = tmp_path / "pid"
    big = 1 << 20  # (more than a pipe holds)

    def task():
        pid_file.write_text(str(os.getpid()))
        return "x" * big

    wait = site_build._aside(task)
    deadline = time.monotonic() + 30
    ended = None
    while ended is None and time.monotonic() < deadline:
        if pid_file.exists() and pid_file.read_text():
            # (without reaping it, which is for ``wait``)
            ended = os.waitid(os.P_PID, int(pid_file.read_text()), os.WEXITED | os.WNOHANG | os.WNOWAIT)
        time.sleep(0.01)
    assert ended is not None
    assert wait() == ("x" * big,)

    def fail():
        raise SiteError("no such page")

    with pytest.raises(SiteError, match="no such page"):
        site_build._aside(fail)()
    assert site_build._aside(lambda: os._exit(3))() is None
