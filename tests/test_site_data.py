"""Data test: the real site builds from content/, every internal link resolves, every content
record has a page, and the front page's row table agrees with the slice algorithm."""

import html as html_lib
import re
from urllib.parse import unquote

import pytest

from topology_by_example.content import CONTENT_DIR, facts, iter_records, load_content
from topology_by_example.content_lint import RULES
from topology_by_example.content_references import load_reference_context, record_references
from topology_by_example.site import SiteConfig, build_site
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
    """Every listed record has a page; properties, constructions, axioms and problems are always
    listed; a study in progress and anything not Lean-verified is left out of a publishing build."""
    c = built.site.c
    for d, table in (("properties", content.properties), ("spaces", c.spaces),
                     ("theorems", c.theorems), ("operators", content.operators),
                     ("axioms", content.axioms), ("slices", c.slices), ("problems", content.open_problems)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)
    for sid, s in content.slices.items():
        assert (built.out / "slices" / f"{sid}.html").is_file() == (not s.in_progress), sid
    # Lean-verified, so published even though its study is in progress
    assert (built.out / "spaces" / "omega-one.html").is_file()
    assert (built.out / "spaces" / "rationals.html").is_file()  # Lean-verified on the published grid
    assert (built.out / "problems" / "index.html").is_file()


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
    c = built.site.c
    assert "compact" not in c.main_properties  # main only in the study in progress
    for sid in c.spaces:
        html = (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        for pid in c.main_properties:
            assert f'id="p-{pid}"' in html
        for cell in built.site.shown_facts[sid]:
            assert f'id="p-{cell.property}"' in html


def _facts_listed(html: str) -> list[str]:
    block = re.search(r'<ul class="facts-list">(.*?)</ul>', html, re.S)
    return re.findall(r'href="#p-([a-z0-9-]+)"', block.group(1)) if block else []


def test_facts_section_follows_the_scope_rule(built):
    """Each space page's Facts section lists its positive facts (proved directly or following from
    theorems) and its directly proved negative facts, in the order of content.facts."""
    c = built.site.c
    seen_negative_derived = False
    for sid in c.spaces:
        html = (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        want = []
        for cell in facts(c, sid):
            direct = cell.derivation is not None and cell.derivation.asserted
            if cell.value == "true" or (cell.value == "false" and direct):
                want.append(cell.property)
            elif cell.value == "false":
                seen_negative_derived = True
        assert _facts_listed(html) == want, sid
    assert seen_negative_derived  # the rule is not vacuous (e.g. the lexicographic square is not finite)
    lex = (built.out / "spaces" / "lexicographic-square.html").read_text(encoding="utf-8")
    assert _facts_listed(lex)[:2] == ["compact", "complete-linearly-orderable"]
    assert "countable-chain-condition" in _facts_listed(lex) and "finite" not in _facts_listed(lex)


def _lean_pages(built):
    return {p.relative_to(built.out).as_posix(): p.read_text(encoding="utf-8")
            for p in (built.out / "lean").rglob("*.html")}


def test_every_lean_field_resolves(built, content):
    """Every lean-status theorem and value, every space with a Lean type and every slice's Lean
    theorems has a "See it in Lean" target: an anchor of a declaration block on a Lean page."""
    site = built.site
    content = site.c
    pages = _lean_pages(built)
    keys = [("theorem", t) for t, x in content.theorems.items() if x.status == "lean"]
    keys += [("axiom", a) for a in content.axioms]
    keys += [("value", f"{s}/{p}") for s, sp in content.spaces.items() for p, v in sp.values.items() if v.status == "lean"]
    keys += [("space", s) for s, sp in content.spaces.items() if sp.lean]
    keys += [(f"slice-{r}", s) for s, sl in content.slices.items() if sl.lean for r in ("correctness", "completeness")]
    assert len(keys) > 60
    for key in keys:
        page, anchor = site.lean_links[key]
        assert page in pages, key
        if anchor:
            assert f'<section class="lean-decl" id="{anchor}"' in pages[page], key
    # results proved by a declaration of ours land on that declaration
    t = content.theorems["complete-linearly-orderable-implies-compact"]
    assert site.lean_links[("theorem", t.id)][1] == t.lean
    # results proved by instance search land on their statement in the generated check
    assert site.lean_links[("theorem", "compact-implies-sigma-compact")] == (
        "lean/Generated/ContentCheck.html", "check-compact-implies-sigma-compact")
    # a general theorem proved by a Mathlib declaration lands on its check, ours on the declaration
    assert site.lean_links[("theorem", "tychonoff")] == ("lean/Generated/ContentCheck.html", "check-tychonoff")
    assert site.lean_links[("theorem", "first-countable-linear-order-criterion")][1] == \
        "TopologyByExample.firstCountableTopology_of_countable_cofinal"
    assert site.lean_links[("axiom", "ch")] == ("lean/Generated/ContentCheck.html", "check-ch")
    assert site.lean_links[("space", "k-topology")][1] == "TopologyByExample.KTopology"


def test_see_it_in_lean_links_resolve(built):
    n = 0
    for p in built.out.rglob("*.html"):
        for href in re.findall(r'class="see-lean" href="([^"]+)"', p.read_text(encoding="utf-8")):
            path, _, frag = href.partition("#")
            target = (p.parent / path).resolve()
            assert target.is_file(), (p, href)
            if frag:
                assert f'<section class="lean-decl" id="{unquote(frag)}"' in target.read_text(encoding="utf-8"), (p, href)
            n += 1
    assert n > 80
    for rel in ("spaces/k-topology.html", "spaces/lexicographic-square.html", "theorems/compact-implies-sigma-compact.html",
                "theorems/tychonoff.html", "axioms/ch.html",
                "index.html", "slices/s1.html", "properties/lindelof.html"):
        assert 'class="see-lean"' in (built.out / rel).read_text(encoding="utf-8"), rel


def test_lean_pages(built):
    pages = _lean_pages(built)
    assert "lean/index.html" in pages and "lean/Spaces/KTopology.html" in pages
    k = pages["lean/Spaces/KTopology.html"]
    block = re.search(r'<section class="lean-decl" id="TopologyByExample.KTopology.not_regularSpace".*?</section>', k, re.S).group(0)
    assert '<pre class="lean lean-statement">' in block and '<details class="lean-proof"><summary>Proof</summary>' in block
    assert 'href="../../spaces/k-topology.html#p-regular"' in block  # back to the result it proves
    assert "<h1>The K-topology on the real line</h1>" in k
    assert "mathlib4/blob/" in k  # Mathlib identifiers link to the pinned source
    index = pages["lean/index.html"]
    for role in ("Spaces", "Theorems", "Operators", "The decision procedure", "Checks against the content"):
        assert f">{role}</h2>" in index


def _ref_items(html: str) -> list[str] | None:
    sec = re.search(r'<section class="references" aria-labelledby="refs-h">(.*?)</section>', html, re.S)
    if sec is None:
        return None
    return [html_lib.unescape(re.sub(r"<[^>]+>", "", li)) for li in re.findall(r"<li>(.*?)</li>", sec.group(1), re.S)]


def test_references_sections_match_record_references(built, content):
    ctx = load_reference_context()
    kinds = {"Property": "properties", "Space": "spaces", "Theorem": "theorems", "Operator": "operators",
             "Axiom": "axioms", "Slice": "slices", "Problem": "problems"}
    checked = 0
    content = built.site.c
    for rec in iter_records(content):
        kind = type(rec).__name__
        refs = record_references(rec, ctx)
        if kind == "Value":
            continue  # shown with the proof (below)
        html = (built.out / kinds[kind] / f"{rec.id}.html").read_text(encoding="utf-8")
        items = _ref_items(html)
        if not refs:
            assert items is None, rec.id
            continue
        assert items is not None and len(items) == len(refs), rec.id
        for item, r in zip(items, refs):
            assert r.locator in item, (rec.id, item)
            if r.source == "steen-seebach-2e":
                assert item.startswith("Steen and Seebach, Counterexamples in Topology, 2nd ed. (1978), "), item
        checked += 1
    assert checked > 10
    # a value's references are shown with its proof
    for sid, sp in content.spaces.items():
        html = (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        for pid, v in sp.values.items():
            refs = record_references(v, ctx)
            sec = re.search(rf'<section class="cell-detail" id="p-{pid}".*?</section>', html, re.S).group(0)
            assert sec.count('<div class="proof-refs">') == (1 if refs else 0), (sid, pid)


def test_pibase_names_are_typeset(built):
    html = (built.out / "spaces" / "lexicographic-square.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="references".*?</section>', html, re.S).group(0)
    assert "π-Base, <a href=" in sec and '<span class="math">' in sec and "$" not in sec


#: pages where Lean and the sources may be discussed: About, Errata, the Lean library
_EXEMPT = ("about.html", "errata.html")

#: lint rules that legitimately match the site's own interface: the word Lean ("See it in Lean")
#: and the word "slice" (the site's sections); code spans are checked as <code> elements instead
_UI_RULES = {"lean-word", "lean-code", "internal-slice"}


def _reader_text(html: str) -> str:
    """The visible text of a page's main content, without its References section."""
    main = html.split('<main id="main">', 1)[1].split("</main>", 1)[0]
    main = re.sub(r"<script.*?</script>|<noscript>.*?</noscript>", "", main, flags=re.S)
    main = re.sub(r'<section class="references".*?</section>|<div class="proof-refs">.*?</div>', "", main, flags=re.S)
    return html_lib.unescape(re.sub(r"<[^>]+>", " ", main))


def test_no_lean_identifiers_or_internal_vocabulary_on_reader_pages(built, content):
    site = built.site
    names = set(site.lean_decl) | set(site.mathlib_decls)
    names |= {p.lean for p in content.properties.values() if p.lean}
    names |= {o.lean for o in content.operators.values() if o.lean}
    names |= {sp.lean["type"] for sp in content.spaces.values() if sp.lean}
    # identifiers, not English words ("Countable", "Finite"): qualified or camel-case names
    names = {n for n in names if "." in n or re.search(r"[a-z][A-Z]|[A-Z][0-9]", n)}
    rules = [r for r in RULES if r.category in ("lean", "internal") and r.id not in _UI_RULES and r.scope is None]
    pages = [p for p in built.out.rglob("*.html")
             if p.relative_to(built.out).parts[0] != "lean" and p.name not in _EXEMPT]
    assert len(pages) > 50
    for p in pages:
        html = p.read_text(encoding="utf-8")
        main = html.split('<main id="main">', 1)[1]
        assert "<code>" not in main, p
        text = _reader_text(html)
        for r in rules:
            m = r.pattern.search(text)
            assert m is None, (p.name, r.id, m and text[max(0, m.start() - 60):m.end() + 60])
        for n in names:
            assert n not in text, (p.name, n)
        for word in ("asserted", "derived", "base space", "top space"):
            assert word not in text.lower(), (p.name, word)


def test_no_source_ids_outside_references(built):
    """Book example numbers, page numbers and π-Base ids appear only in References sections (and
    on the About and Errata pages)."""
    rules = [r for r in RULES if r.id in ("source-example", "source-page", "source-pibase")]
    for p in built.out.rglob("*.html"):
        rel = p.relative_to(built.out)
        if rel.parts[0] == "lean" or p.name in _EXEMPT:
            continue
        html = p.read_text(encoding="utf-8")
        text = _reader_text(html)
        for r in rules:
            m = r.pattern.search(text)
            if m and m.group(0).startswith("π-Base") and "about.html#pi-base" in html:
                m = re.search(r"\b[PST][0-9]{6}\b", text)
            assert m is None, (p.name, r.id, m and m.group(0))


def test_slice_name_has_no_id(built, content):
    for s in content.slices.values():
        assert not re.match(r"S[0-9]+\b", s.name)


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
    # Only the second edition of the book is a source: nothing on the page refers to the first.
    for s in ("first edition", "First edition", "1970", "1st ed.", "both editions"):
        assert s not in html, s
    assert 'href="errata.html"' in (built.out / "index.html").read_text(encoding="utf-8")


def test_no_source_comparison_outside_errata(built):
    pages = [built.out / "index.html", built.out / "grid.html"]
    pages += sorted((built.out / "spaces").glob("*.html")) + sorted((built.out / "properties").glob("*.html"))
    for p in pages:
        html = p.read_text(encoding="utf-8")
        for marker in ("What the sources say", "Chart", "disagree", "≠", "deduced", "π-Base:"):
            assert marker not in html, (p.name, marker)


def test_general_theorems_and_conditions_on_pages(built):
    index = (built.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert ">General results</h2>" in index and "theorems/tychonoff.html" in index.replace("../", "")
    page = (built.out / "theorems" / "compact-linearly-orderable-implies-complete-linearly-orderable.html")
    assert "Assume that" in page.read_text(encoding="utf-8")
    nyikos = (built.out / "problems" / "nyikos-problem-1.html").read_text(encoding="utf-8")
    assert "Open" in nyikos and 'href="../axioms/ch.html"' in nyikos


def test_drafts_build_includes_the_study_in_progress(tmp_path):
    res = build_site(tmp_path / "drafts", config=SiteConfig(drafts=True))
    assert (res.out / "slices" / "compactness.html").is_file()
    assert (res.out / "spaces" / "omega-one.html").is_file()
    assert res.site.featured == "s1"


def test_real_site_is_fully_verified(built):
    """S1 is fully formalised: no row or cell is expected or open, nothing is excluded."""
    ex = built.exclusions
    assert not ex.unverified, "\n".join(ex.lines())
