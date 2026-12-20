"""Data test: the real site builds from content/, every internal link resolves, every content
record has a page, the front page presents the studies and content/home.md, and each study's
page agrees with the slice algorithm."""

import html as html_lib
import hashlib
import json
import re
from pathlib import Path
from urllib.parse import unquote

import pytest

from topology_by_example.content import facts, iter_records, parse_expr
from topology_by_example.content_references import load_reference_context, record_references
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.hierarchy import implication_of
from topology_by_example.site.jscheck import decide_in_node, node
from topology_by_example.slices import (Witness, decide, pretty, row_str)

SPARSE_STUDY = "connectedness-separation-covering"


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    """The publishing build. The builder checks its links (failing on any problem) and, asked to,
    scans what its pages load from the same parse of each page."""
    return build_site(tmp_path_factory.mktemp("site") / "site", config=SiteConfig(strict=True),
                      scan_resources=True)


@pytest.fixture(scope="module")
def content(built):
    """Everything in content/, as the builder loaded it (not a second load)."""
    return built.site.all


def space_html(built, sid: str) -> str:
    """A space's page; for a member of a family, its section of the family's page, with the
    member's anchor prefix (``m-<id>-``) taken off its ids and local links, so that it reads like a
    space page."""
    sp = built.site.c.spaces[sid]
    if sp.family is None:
        return (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
    html = (built.out / "families" / f"{sp.family}.html").read_text(encoding="utf-8")
    start = html.index(f'<section class="member" id="m-{sid}"')
    ends = [i for i in (html.find('<section class="member"', start + 1),
                        html.find('<section class="references" aria-labelledby="refs-h">', start),
                        html.find("</main>", start)) if i >= 0]
    return html[start:min(ends)].replace(f"m-{sid}-", "")


@pytest.mark.integration
def test_links_resolve(built):
    # The builder checked every page of this output (it fails on any problem).
    assert built.checked_pages == sum(1 for _ in built.out.rglob("*.html")) > 1000


@pytest.mark.integration
def test_self_contained(built):
    """Viewing the real site loads nothing from another host (MathJax and its font are vendored).
    (The scan, ``external_resources`` of the output, is made with the builder's link check.)"""
    assert built.external_resources == ()


@pytest.mark.integration
def test_every_record_has_a_page(built, content):
    """Every listed record has a page; archived non-monograph slices stay in content/slices/
    but are hidden from the published site, which exposes monographs/ instead of studies/."""
    c = built.site.c
    assert not (built.out / "studies").exists()
    spaces = {sid: sp for sid, sp in c.spaces.items() if sp.family is None}
    for d, table in (("glossary", content.glossary), ("properties", content.properties), ("spaces", spaces),
                     ("theorems", c.theorems), ("constructions", content.operators),
                     ("axioms", content.axioms), ("problems", content.open_problems),
                     ("families", c.families)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)
    assert (built.out / "monographs" / "index.html").is_file()
    for sid in c.slices:
        assert (built.out / built.site.page_path("slice", sid)).is_file(), sid
    # a member of a family has no page of its own: a section of its family's page
    for sid, sp in c.spaces.items():
        if sp.family is not None:
            assert not (built.out / "spaces" / f"{sid}.html").exists(), sid
            assert f'id="m-{sid}"' in (built.out / "families" / f"{sp.family}.html").read_text(encoding="utf-8")
    assert set(c.main_properties) == set(content.main_properties)
    assert (built.out / "problems" / "index.html").is_file()


@pytest.mark.integration
def test_study_diagrams(built, content):
    """Each published monograph draws its implications between single properties: one box per
    property, one arrow per implication of its transitive reduction (dashed for a chain), each
    linking to a page or to its entry in the list beneath, which names every implication with its
    "See it in Lean" link."""
    published = list(built.site.c.slices)
    for sid in published:
        s = content.slices[sid]
        page = (built.out / built.site.page_path("slice", sid)).read_text(encoding="utf-8")
        hier = re.search(r'<section class="hierarchy".*?</section>', page, re.S).group(0)
        svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(s.properties), sid
        edges = re.findall(r'<a class="dag-edge([^"]*)" href="([^"]*)" aria-label="([^"]*)"', svg)
        h = built.site.hierarchy(sid, "../")
        assert len(edges) == len(h.drawn)
        for cls, href, label in edges:
            assert href.startswith("../theorems/") or href.startswith(f"#x-{sid}-"), (sid, href)
            assert label and "$" not in label and "\\" not in label
        details = re.search(r'<details class="dag-list".*?</details>', hier, re.S).group(0)
        assert len(re.findall(rf'<li id="x-{sid}-', details)) == len(h.implications)
        assert details.count("See it in Lean") >= len(h.implications)
        # the labels are plain text: no TeX survives into the picture
        assert "$" not in svg and "\\(" not in svg


@pytest.mark.integration
def test_implications_page(built, content):
    """All verified single-property arrows, reduced across the entire catalogue."""
    index = (built.out / "properties/index.html").read_text(encoding="utf-8")
    assert 'href="../implications/index.html"' in index and "dag-properties-" not in index
    page = (built.out / "implications/index.html").read_text(encoding="utf-8")
    svgs = re.findall(r'<svg class="dag-svg" id="dag-properties-([a-z0-9-]+)".*?</svg>', page, re.S)
    ov = built.site.implications
    assert svgs == [d.key for d in ov.diagrams]
    from topology_by_example.site.implication_topics import TOPICS
    assert all(set(ps.split()) <= content.properties.keys() for _, _, ps in TOPICS)
    assert len(svgs) == len(set(svgs))
    appearances = [p for d in ov.diagrams for p in d.properties]
    assert set(ov.isolated).isdisjoint(appearances)
    assert set(ov.isolated).union(appearances) == set(content.properties)
    expected = {tid: implication_of(t.forbidden()) for tid, t in content.theorems.items()
                if t.kind == "implication" and t.status == "lean" and not t.conditions and not t.axioms}
    expected = {tid: e for tid, e in expected.items() if e}
    assert {t for d in ov.diagrams for t in d.theorems + d.other + d.outside} == set(expected)
    representatives = {p: r for d in ov.diagrams for p, r in d.representative.items()}
    graph = {p: set() for p in representatives.values()}
    for a, b in expected.values():
        if representatives[a] != representatives[b]:
            graph[representatives[a]].add(representatives[b])
    for p in graph:
        for a in graph:
            if p in graph[a]:
                graph[a].update(graph[p])
    assert all(p not in graph[p] for p in graph)
    for d in ov.diagrams:
        svg = re.search(rf'<svg class="dag-svg" id="dag-properties-{d.key}".*?</svg>', page, re.S).group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(set(d.representative.values()))
        for pid, rep in d.representative.items():
            text = (built.out / "properties" / f"{pid}.html").read_text(encoding="utf-8")
            assert f'href="../implications/index.html#dag-properties-{d.key}-node-{rep}"' in text
        edges = re.findall(r'<a class="dag-edge[^"]*" href="\.\./theorems/([a-z0-9-]+)\.html"', svg)
        assert edges == d.theorems
        for tid in d.theorems + d.other + d.outside:
            a, b = (representatives[p] for p in expected[tid])
            assert f'href="../theorems/{tid}.html"' in page
            if tid in d.outside:
                assert (a in nodes) != (b in nodes)
            else:
                assert a in nodes and b in nodes
            if tid in d.theorems:
                assert a != b and not any(b in graph[mid] for mid in graph[a])


def _study_card_counts(block: str) -> dict[str, int]:
    """The resolution counts stated on a sparse study's card."""
    text = re.sub(r"<[^>]+>", " ", block)
    def count(pattern: str) -> int:
        m = re.search(pattern, text)
        return int(m.group(1)) if m else 0
    counts = {
        "zfc": count(r"(\d+) combinations have examples in ZFC"),
        "conditional": count(r"(\d+) further combinations have conditional examples"),
        "independent": count(r"(\d+) combinations? ha(?:s|ve) opposite answers under different axioms"),
        "refuted": count(r"(\d+) further combinations are conditionally impossible"),
        "unresolved": count(r"(\d+) candidates remain unresolved"),
    }
    assert re.search(r"\d+ combinations have examples in ZFC", text)
    assert re.search(r"\d+ candidates remain unresolved", text)
    return counts


@pytest.mark.integration
def test_front_page_lists(built, content):
    """The front page introduces the site (from content/home.md), features its chosen items, and
    lists published volumes and companions. The full list is on the monographs index. The front page
    carries no study's lists or decide control. Each study's page lists exactly the combinations
    that occur and its minimal impossible combinations, each example linking the spaces of the
    package's answer (a basic example: the space itself)."""
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert set(built.site.front_studies) == set(built.site.c.slices)
    monos_html = (built.out / "monographs/index.html").read_text(encoding="utf-8")
    assert "decide-data" not in html and 'id="x-' not in html and 'id="c-' not in html
    for sid in built.site.front_studies:
        s = content.slices[sid]
        mono = built.site.monograph_by_slice[sid]
        block = re.search(rf'<li class="study-card" id="monograph-{mono.id}">.*?</li>', monos_html, re.S).group(0)
        assert f'href="../{mono.page_href}"' in block
        assert (f'id="monograph-{mono.id}"' in html) == (mono.status != "wip")
        page = (built.out / mono.page_href).read_text(encoding="utf-8")
        occ = re.findall(rf'<li id="c-{sid}-([01]+)" data-combo="\1"', page)
        counts = _study_card_counts(block)
        # The card's numbers are the sizes of the lists on the study page, and those lists
        # partition the candidates.
        assert counts["zfc"] == len(occ)
        assert counts["conditional"] == len(re.findall(rf'<li id="conditional-{sid}-[01]+"', page))
        assert counts["independent"] == len(re.findall(rf'<li id="i-{sid}-[01]+"', page))
        assert counts["refuted"] == len(re.findall(rf'<li id="conditional-refutation-{sid}-[01]+"', page))
        assert counts["unresolved"] == len(re.findall(rf'<li id="o-{sid}-[01]+"', page))
        assert sum(counts.values()) == len(s.sparse.candidates)
        assert ("Incomplete classification" in block) == (counts["unresolved"] > 0)
        if sid in (SPARSE_STUDY, "weak-separation"):
            # These studies are completely classified; a regression would reopen candidates.
            assert counts["unresolved"] == 0
        assert counts["zfc"] == s.sparse.manifest["witness_count"]
        assert sorted(occ) == sorted(w['pattern'] for w in s.sparse.manifest['witnesses'])
        assert 'class="decide' in page and "decide-data" in page
        assert built.site.decide_mode(sid) == "sparse"


def _check_browser_decisions(site):
    """The decide control's in-browser procedure (static/site.js, run with Node) gives the package's
    answer on every dense combination and sparse candidate, plus complement probes, in the
    built site; the embedded answers agree with the checked results."""
    for sid in site.studies:
        s = site.full.slices[sid]
        lookup = site.decide_model(sid, "", "lookup")
        if s.sparse is not None:
            # Every explicit candidate plus three complement probes. Reuse the
            # site's checked result table instead of rehashing 25 MB of source
            # and revalidating the complete manifest for each query.
            candidates = s.sparse.candidates
            outside = [r for r in range(min(1 << len(s.properties), len(candidates) + 3))
                       if r not in candidates][:3]
            codes = list(candidates.values()) + [row_str(r, len(s.properties)) for r in outside]
            assert len(codes) == len(candidates) + len(outside) and outside
            got = decide_in_node({sid: site.decide_model(sid, "", "computed")}, rows={sid: codes})[sid]
            assert got == {code: lookup['answers'].get(code, lookup['outside']) for code in codes}
            assert len(lookup['answers']) == len(candidates) and lookup['mode'] == 'sparse'
            for r, outcome in site._results[sid].items():
                actual = got[candidates[r]]['kind']
                if outcome.kind in ('unresolved', 'open'):
                    conditional = any(cd.witness_kind == 'witness' for cd in
                                      site.studies[sid].sparse_conditionals.get(candidates[r], []))
                    assert actual == ('conditional' if conditional else outcome.kind)
                else:
                    assert actual == outcome.kind
            assert all(got[row_str(r, len(s.properties))]['kind'] == 'refuted' for r in outside)
            continue
        got = decide_in_node({sid: site.decide_model(sid, "", "computed")})[sid]
        assert got == lookup["answers"], sid
        for r in range(2 ** len(s.properties)):
            res, d = decide(site.full, s, r), lookup["answers"][row_str(r, len(s.properties))]
            if isinstance(res, Witness):
                # a sum reads "a + b", a product (a study combined by products) "a × b"
                assert [lookup["bases"][i]["id"] for i in d["bases"]] == re.split(r" [+×] ", pretty(res.expression))
            elif res.kind == "refuted":
                assert lookup["impossible"][d["imp"]]["key"] == res.theorem
            else:
                assert d["kind"] in ("open", "independent", "expected")


@pytest.mark.skipif(node() is None, reason="node is not installed")
@pytest.mark.integration
def test_browser_decision_procedure_matches_decide_on_every_real_study(built):
    """The in-browser decide procedure agrees with the package in the publishing build."""
    _check_browser_decisions(built.site)


@pytest.mark.integration
def test_sparse_study_resolution_counts_and_assumptions(built):
    """The study page's lists of unconditional, conditional and unresolved combinations partition
    the candidates and agree with the site's own summary."""
    site = built.site
    summary = site.study_summary(SPARSE_STUDY)
    sparse = site.c.slices[SPARSE_STUDY].sparse
    page = (built.out / site.page_path('slice', SPARSE_STUDY)).read_text(encoding='utf-8')
    conditional = set(re.findall(rf'<li id="conditional-{SPARSE_STUDY}-([01]+)"', page))
    unresolved = set(re.findall(rf'<li id="o-{SPARSE_STUDY}-([01]+)"', page))
    unconditional = {w['pattern'] for w in sparse.manifest['witnesses']}
    assert conditional == {v.row for v in site.sparse_conditional_rows(SPARSE_STUDY)}
    assert unresolved == {v.row for v in site.sparse_unresolved_rows(SPARSE_STUDY)}
    assert not (conditional & unresolved or conditional & unconditional or unresolved & unconditional)
    assert conditional | unresolved | unconditional == set(sparse.candidates.values())
    assert summary['candidates'] == len(sparse.candidates)
    assert summary['occurring'] == len(unconditional)
    assert summary['conditional_only'] == len(conditional)
    assert summary['outside'] == summary['total'] - summary['candidates']


@pytest.mark.integration
def test_sparse_recipe_proof_links_and_exact_certificate_downloads(built):
    """Each selected recipe reaches its own proof, with all certificate anchors preserved.

    Read each large output and raw source once, never once per linked witness.
    """
    site = built.site
    sparse = site.c.slices[SPARSE_STUDY].sparse
    manifest = sparse.manifest
    prefix, declarations = manifest['module_prefix'], manifest['declarations']
    shard_files = sorted(k for k in manifest['source_sha256'] if k.startswith('WitnessShard'))
    expected = {
        prefix + ('.CandidateTable' if 'CandidateTable.lean' in manifest['source_sha256']
                  else '.CandidateCoverage'): {declarations['candidates']},
        prefix + '.AllWitnessRows': {
            declarations['row'], declarations['realised'], declarations['witness_rows'],
        } if shard_files else {
            declarations['row'], declarations['realised'], declarations['witness_rows'],
            *(f"{prefix}.Witnesses.realises{w['proof_index']}" for w in manifest['witnesses']),
        },
        prefix + '.StudyClassification': {
            declarations['classify'], *(manifest['lean'][k] for k in ('correctness', 'coverage', 'bounds')),
        },
    }
    if shard_files:
        from topology_by_example.sparse_studies import partition_witness_shards
        for sf in shard_files:
            expected[prefix + '.' + Path(sf).stem] = set()
        pattern_to_shard = partition_witness_shards(manifest['witnesses'], len(shard_files))
        for w in manifest['witnesses']:
            shard_idx = pattern_to_shard[w['pattern']]
            expected[f"{prefix}.WitnessShard{shard_idx:02d}"].add(
                f"{prefix}.Witnesses.realises{w['proof_index']}"
            )
    for extra in manifest['source_sha256']:
        mod_name = prefix + '.' + Path(extra).stem
        expected.setdefault(mod_name, set())
    all_certificate_mods = set()
    for s in site.c.slices.values():
        if s.sparse is not None:
            m = s.sparse.manifest
            p = m['module_prefix']
            for extra in m['source_sha256']:
                all_certificate_mods.add(p + '.' + Path(extra).stem)
    assert {m.name for m in site.lean_modules if m.certificate_mode and not m.compact} == all_certificate_mods
    sections = {}
    for name, endpoints in expected.items():
        mod = site.lean_module[name]
        assert mod.endpoint_names == endpoints
        page = (built.out / mod.page).read_text(encoding='utf-8')
        sections[mod.page] = dict(re.findall(r'<section class="lean-decl" id="([^"]+)"(.*?)</section>', page, re.S))
        assert set(sections[mod.page]) == endpoints
        assert page.count('class="lean lean-statement"') == len(endpoints)
        assert 'class="lean-proof"' not in page
        ids = set(re.findall(r'\bid="([^"]+)"', page))
        assert {d.anchor for d in mod.decls} <= ids
        index = re.search(r'<table class="lean lean-declaration-index">(.*?)</table>', page, re.S).group(1)
        assert len(re.findall(r'<tr(?: |>)', index)) == len(mod.decls) + 1
        for decl in mod.endpoints:
            code = re.search(r'<pre class="lean lean-statement"><code>(.*?)</code></pre>',
                             sections[mod.page][decl.anchor], re.S).group(1)
            assert html_lib.unescape(re.sub(r'<[^>]+>', '', code)).strip() == decl.statement.strip()
        raw = (built.out / mod.raw_page).read_bytes()
        assert raw == mod.raw_bytes()
        assert hashlib.sha256(raw).hexdigest() == manifest['source_sha256'][Path(mod.raw_page).name]
        assert raw == site.lean_dir.joinpath(*name.split('.')).with_suffix('.lean').read_bytes()
        links = re.findall(r'<a href="([^"]+)" download>', page)
        assert len(links) == 1
        assert ((built.out / mod.page).parent / links[0]).resolve() == (built.out / mod.raw_page).resolve()

    study_page = (built.out / site.page_path('slice', SPARSE_STUDY)).read_text(encoding='utf-8')
    occurrence_items = dict(re.findall(rf'<li id="c-{SPARSE_STUDY}-([01]+)"(.*?)</li>', study_page, re.S))
    for witness in manifest['witnesses']:
        key = ('slice-witness', f"{SPARSE_STUDY}/{witness['pattern']}")
        target, anchor = site.lean_links[key]
        assert anchor == f"{prefix}.Witnesses.realises{witness['proof_index']}"
        assert anchor in sections[target]
        item = occurrence_items[witness['pattern']]
        assert f'href="{site.lean_href(*key, "../")}"' in item
    conditional_page = (built.out / 'lean/Generated/SliceCheck.html').read_text(encoding='utf-8')
    conditional_anchors = set(re.findall(r'<section class="lean-decl" id="([^"]+)"', conditional_page))
    conditional_items = dict(re.findall(rf'<li id="conditional-{SPARSE_STUDY}-([01]+)"(.*?)</li>', study_page, re.S))
    for i, recipe in enumerate(sparse.conditional_recipes):
        key = ('slice-conditional-witness', f'{SPARSE_STUDY}/{i}')
        target, anchor = site.lean_links[key]
        assert target == 'lean/Generated/SliceCheck.html'
        assert anchor == f'TopologyByExample.Generated.SliceCheck.«sparse.{SPARSE_STUDY}».conditionalWitness{i}'
        assert anchor in conditional_anchors
        # Check the actual recipe association, not just existence of an arbitrary proof link.
        matching = [code for code, records in site.studies[SPARSE_STUDY].sparse_conditionals.items()
                    if any(cd.proof_key == key[1] and cd.witness == parse_expr(recipe.recipe)
                           and cd.witness_requires == recipe.axioms for cd in records)]
        assert len(matching) == 1
        row = matching[0]
        item = occurrence_items[row] if row in occurrence_items else conditional_items[row]
        assert f'href="{site.lean_href(*key, "../")}"' in item
        for axiom in recipe.axioms:
            assert f'href="../axioms/{axiom}.html"' in item


@pytest.mark.integration
def test_every_cell_is_on_its_space_page(built, content):
    c = built.site.c
    assert {p for st in c.slices.values() if not st.ambient for p in st.properties} <= set(c.main_properties)
    for sid in c.spaces:
        html = space_html(built, sid)
        for pid in c.main_properties:
            assert f'id="p-{pid}"' in html
        for cell in built.site.shown_facts[sid]:
            assert f'id="p-{cell.property}"' in html


def _facts_listed(html: str) -> list[str]:
    block = re.search(r'<ul class="facts-list">(.*?)</ul>', html, re.S)
    return re.findall(r'href="#p-([a-z0-9-]+)"', block.group(1)) if block else []


@pytest.mark.integration
def test_facts_section_follows_the_scope_rule(built):
    """Each space page's Facts section lists its positive facts (proved directly or following from
    theorems), its directly proved negative and independent facts, and the open questions a recorded problem asks, in
    the order of content.facts."""
    c = built.site.c
    seen_negative_derived = False
    for sid in c.spaces:
        html = space_html(built, sid)
        want = []
        for cell in facts(c, sid):
            direct = cell.derivation is not None and cell.derivation.asserted
            if cell.value in ("true", "independent") or (cell.value == "false" and direct) or cell.explained:
                want.append(cell.property)
            elif cell.value == "false":
                seen_negative_derived = True
        assert _facts_listed(html) == want, sid
    assert seen_negative_derived  # the rule is not vacuous (e.g. the lexicographic square is not finite)


@pytest.mark.integration
def test_every_lean_field_resolves(built):
    """Every lean-status theorem and value, every space with a Lean type and every slice's Lean
    theorems has a "See it in Lean" target: an anchor on a Lean page."""
    site = built.site
    content = site.c
    keys = [("theorem", t) for t, x in content.theorems.items() if x.status == "lean"]
    keys += [("axiom", a) for a in content.axioms]
    keys += [("value", f"{s}/{p}") for s, sp in content.spaces.items() for p, v in sp.values.items()
             if v.status == "lean" and v.value != "independent"]
    # an independent value links each of its cases to its own declaration
    keys += [("case", f"{s}/{p}/{k}") for s, sp in content.spaces.items() for p, v in sp.values.items()
             if v.value == "independent" for k, cs in enumerate(v.cases, start=1) if cs.status == "lean"]
    keys += [("space", s) for s, sp in content.spaces.items() if sp.lean]
    keys += [(f"slice-{r}", s) for s, sl in content.slices.items() if sl.lean
             for r in (("correctness", "coverage", "bounds") if sl.sparse is not None
                       else ("correctness", "completeness"))]
    assert keys
    for key in keys:
        page, anchor = site.lean_links[key]
        assert page.startswith("lean/") and page in site.scans, key
        if anchor:
            assert anchor in site.scans[page].ids, key


def _ref_items(html: str) -> list[str] | None:
    sec = re.search(r'<section class="references" aria-labelledby="refs-h">(.*?)</section>', html, re.S)
    if sec is None:
        return None
    return [html_lib.unescape(re.sub(r"<[^>]+>", "", li)) for li in re.findall(r"<li>(.*?)</li>", sec.group(1), re.S)]


@pytest.mark.integration
def test_references_sections_match_record_references(built, content):
    ctx = load_reference_context()
    kinds = {"Property": "properties", "Space": "spaces", "Theorem": "theorems", "Operator": "constructions",
             "Axiom": "axioms", "Slice": "studies", "Problem": "problems", "Family": "families",
             "GlossaryEntry": "glossary"}
    checked = 0
    content = built.site.c
    for rec in iter_records(content):
        kind = type(rec).__name__
        refs = record_references(rec, ctx)
        if kind in ("Value", "SpaceResult", "FamilyValue", "FamilyResult"):
            continue  # shown with the proof or the result (below)
        if kind == "Space":
            html = space_html(built, rec.id)
        elif kind == "Slice":
            html = (built.out / built.site.page_path("slice", rec.id)).read_text(encoding="utf-8")
        else:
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
        html = space_html(built, sid)
        for pid, v in sp.values.items():
            refs = record_references(v, ctx)
            sec = re.search(rf'<section class="cell-detail" id="p-{pid}".*?</section>', html, re.S).group(0)
            assert sec.count('<div class="proof-refs">') == (1 if refs else 0), (sid, pid)
        for rid, r in sp.results.items():
            refs = record_references(r, ctx)
            sec = re.search(rf'<section class="result-detail" id="r-{rid}".*?</section>', html, re.S).group(0)
            assert sec.count('<div class="proof-refs">') == (1 if refs else 0), (sid, rid)


#: pages where Lean and the sources may be discussed: About, Bibliography, Errata, the Lean library,
#: and the open-problems challenge desk (which explicitly displays Lean statements and CLI commands)
_EXEMPT = ("about.html", "bibliography.html", "errata.html")


def _is_open_problems_desk_page(rel: Path) -> bool:
    """True for the formalized open-problems desk pages (index, leaderboard, resolved log, FAQ,
    domains, and TBE-OP-* problem pages), while leaving curated ``content/problems/*.md`` pages checked."""
    if rel.parts[0] != "problems":
        return False
    if len(rel.parts) >= 3 and rel.parts[1] in ("domain", "resolved"):
        return True
    name = rel.name
    return name in ("index.html", "leaderboard.html", "faq.html") or name.startswith("tbe-op-")

def _reader_text(html: str) -> str:
    """The visible text of a page's main content, without its References section."""
    main = html.split('<main id="main" tabindex="-1">', 1)[1].split("</main>", 1)[0]
    main = re.sub(r"<script.*?</script>|<noscript>.*?</noscript>", "", main, flags=re.S)
    main = re.sub(r'<section class="references".*?</section>|<div class="proof-refs">.*?</div>', "", main, flags=re.S)
    return html_lib.unescape(re.sub(r"<[^>]+>", " ", main))


_IDENT_TRIGGER = re.compile(r"[a-z][A-Z]|[A-Z][0-9]")


@pytest.mark.integration
def test_no_lean_identifiers_on_reader_pages(built, content):
    """Reader-facing pages name no Lean declaration and show no code: the site links each item to
    its Lean instead. Pages are read one at a time and compared word by word."""
    site = built.site
    names = set(site.lean_decl) | set(site.mathlib_decls)
    names |= {p.lean for p in content.properties.values() if p.lean}
    names |= {o.lean for o in content.operators.values() if o.lean}
    names |= {sp.lean["type"] for sp in content.spaces.values() if sp.lean}
    # identifiers, not English words ("Countable", "Finite"): qualified or camel-case names
    names = {n for n in names if "." in n or _IDENT_TRIGGER.search(n)}
    word = re.compile(r"[\w.'«»]+")
    rules = [re.compile(r"\bTopologyByExample\.|\bCounterexamples\.[A-Z]"), re.compile(r"×ₗ")]
    checked = 0
    for rel in site.scans:
        if (rel.startswith("lean/") or rel.rsplit("/", 1)[-1] in _EXEMPT
                or _is_open_problems_desk_page(Path(rel))):
            continue
        html = (built.out / rel).read_text(encoding="utf-8")
        assert "<code>" not in html.split('<main id="main" tabindex="-1">', 1)[1], rel
        text = _reader_text(html)
        for r in rules:
            m = r.search(text)
            assert m is None, (rel, r.pattern, m and text[max(0, m.start() - 60):m.end() + 60])
        found = {w.strip(".") for w in set(word.findall(text))} & names
        assert not found, (rel, sorted(found))
        checked += 1
    assert checked > 50


@pytest.mark.integration
def test_attribution_and_authorship(built):
    about = (built.out / "about.html").read_text(encoding="utf-8")
    assert "primarily AI-authored" in about
    assert "CC BY 4.0" in about and "π-Base" in about
    assert "does not endorse" in about
    # π-Base is credited near the top of the About page, with counts computed from the content,
    # and on the front page, both linking to its site
    credit = about.split('id="pi-base-credit"', 1)[1].split('id="method"', 1)[0]
    pb = built.site.pibase_counts
    assert f"{pb['rows_pibase']} of the {pb['rows']} rows" in credit
    assert 'href="https://topology.pi-base.org"' in credit
    index = (built.out / "index.html").read_text(encoding="utf-8")
    hero = re.search(r'<section class="hero".*?</section>', index, re.S).group(0)
    assert 'href="https://topology.pi-base.org/theorems"' in hero and "about.html#pi-base-credit" in hero


@pytest.mark.integration
def test_errata_page(built):
    html = (built.out / "errata.html").read_text(encoding="utf-8")
    entries = set(re.findall(r'<section class="erratum" id="e-([a-z0-9-]+?)-(%s)"' % "|".join(
        map(re.escape, built.site.c.properties)), html))
    flagged = {(x.space, x.property) for x in built.site.cells if x.flags}
    assert entries == flagged
    assert 'href="errata.html"' in (built.out / "index.html").read_text(encoding="utf-8")


@pytest.mark.integration
def test_holding_directory_is_not_presented(built):
    """Lean files in the holding directory (work for a later study) are not part of the library's pages."""
    assert not any(p.startswith("lean/Wip/") for p in built.site.scans)
    assert not any(m.name.startswith("TopologyByExample.Wip.") for m in built.site.lean_modules)
    assert "Wip" not in (built.out / "lean/index.html").read_text(encoding="utf-8")


@pytest.mark.integration
def test_grid_data_and_browser_deduction(built):
    """The grid's data file covers every property and space, and the in-browser deduction and
    suggestions work on it."""
    gdata = json.loads((built.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert len(gdata["props"]) == len(built.site.grid_all_properties)
    assert sum(1 for p in gdata["props"] if p["m"] == 1) == len(built.site.property_order)
    assert len(gdata["spaces"]) == len(built.site.space_order)
    from topology_by_example.site.jscheck import grid_determined_in_node, grid_suggestions_in_node, node
    if node():
        prop_idx = {p["i"]: i for i, p in enumerate(gdata["props"])}
        det = grid_determined_in_node(gdata, [
            [[prop_idx["compact"], True], [prop_idx["t2"], True]],
            [[prop_idx["t2"], False]],
        ])
        assert det[0]["contradiction"] is False
        assert det[0]["values"][str(prop_idx["normal"])] == 1
        assert det[0]["values"][str(prop_idx["regular"])] == 1
        assert str(prop_idx["connected"]) not in det[0]["values"]
        assert det[1]["contradiction"] is False
        assert det[1]["values"][str(prop_idx["metrizable"])] == 0
        sugs = grid_suggestions_in_node(gdata, [{
            "state": {
                "items": gdata["defaults"]["starter"],
                "cols": gdata["defaults"]["cols"],
                "pins": [[prop_idx["compact"], True], [prop_idx["t2"], True]],
            },
            "limit": 5,
        }])[0]
        assert 3 <= len(sugs) <= 5
        excluded = set(gdata["defaults"]["starter"]) | {int(k) for k in det[0]["values"]}
        assert all(s["idx"] not in excluded and s["reason"] for s in sugs)


@pytest.mark.integration
def test_bibliography_states_each_year_once(built):
    """Each entry of the Bibliography page gives its year once (URLs/DOIs aside), and the sidebar links to it."""
    bib_html = (built.out / "bibliography.html").read_text(encoding="utf-8")
    entries = re.findall(r'<li id="bib-([^"]+)"[^>]*>.*?<p class="bib-citation">(.*?)</p>', bib_html, re.S)
    assert len(entries) == len(built.site.src.bibliography)
    years = {e["id"]: str(e["year"]) for e in built.site.src.bibliography if e.get("year")}
    for bid, text in entries:
        # Strip trailing ISBN / DOI / URL segments before checking year formatting
        plain = html_lib.unescape(re.sub(r"<[^>]+>", "", text))
        head = re.split(r"\.\s+(?:ISBN |DOI |https?://|[a-z0-9.-]+\.[a-z]{2,}/)", plain, maxsplit=1)[0] + "."
        if bid in years:
            assert f", {years[bid]}." in head, (bid, head)
    # Sidebar links to bibliography.html and backlinks are rendered
    index_html = (built.out / "index.html").read_text(encoding="utf-8")
    nav = re.search(r'<nav id="site-nav".*?</nav>', index_html, re.S).group(0)
    assert 'href="bibliography.html"' in nav
    assert "Used in" in bib_html


@pytest.mark.integration
def test_front_page_and_navigation(built, content):
    """The real front page has a short selection from content/home.md, with counts in the sidebar and study links in the monographs section."""
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert built.exclusions.featured == []
    feat = re.search(r'<ul class="featured-list">(.*?)</ul>', html, re.S).group(1)
    assert 'href="monographs/' not in feat
    assert 'href="find.html"' in html and 'href="implications/index.html"' in html
    nav = re.search(r'<nav id="site-nav".*?</nav>', html, re.S).group(0)
    for label, records in (("Spaces", content.spaces), ("Properties", content.properties),
                           ("Theorems", content.theorems)):
        assert f'{label} <span class="nav-count">{len(records)}</span>' in nav
    assert 'class="nav-sub"' not in nav
    monos = (built.out / "monographs/index.html").read_text(encoding="utf-8")
    mono_nav = re.search(r'<nav id="site-nav".*?</nav>', monos, re.S).group(0)
    for sid in built.site.front_studies:
        assert f'href="../{built.site.page_path("slice", sid)}"' in mono_nav
    assert 'href="lean/index.html"' in nav
    # the search index names every listed space
    text = (built.out / "static" / "search-index.js").read_text(encoding="utf-8")
    index = json.loads(text[len("window.TBX_SEARCH = "):-2])
    assert {x["h"] for x in index if x["k"].startswith("Space")} == {built.site.href("space", s) for s in built.site.c.spaces}
    assert {x["h"] for x in index if x["k"] == "Family of spaces"} == {f"families/{f}.html" for f in built.site.c.families}


@pytest.mark.integration
def test_generated_lean_modules_are_compact(built):
    """The generated check modules get compact pages: every declaration the site links to, from a
    content page or from code or a docstring shown on any Lean page, shown as on a full page
    (statement, proof collapsed, its links), an index of every declaration (each keeping its anchor)
    and the exact source as a download. Every link to a declaration of a compact page lands on a
    shown declaration."""
    import os

    site = built.site
    compact = {m.page: m for m in site.lean_modules if m.compact}
    assert {m.name for m in compact.values()} == {
        m.name for m in site.lean_modules if m.name.startswith(site_build.COMPACT_PREFIX)}
    check = site.lean_module["TopologyByExample.Generated.ContentCheck.Core"]
    assert check.compact and check.endpoints
    html = (built.out / check.page).read_text(encoding="utf-8")
    assert "Statements referred to on this site" in html and 'id="declaration-index"' in html
    assert (built.out / check.raw_page).read_bytes() == (site.repo_root / check.path).read_bytes()
    assert all(f'id="{d.anchor}"' in html for d in check.decls)
    shown = {}
    for page in compact:
        text = (built.out / page).read_text(encoding="utf-8")
        shown[page] = dict(re.findall(r'<section class="lean-decl" id="([^"]+)"(.*?)</section>', text, re.S))
    # a shown statement keeps its proof, collapsed as on a full page, with its links
    slice_check = site.lean_module["TopologyByExample.Generated.SliceCheck"]
    with_proof = [d for d in slice_check.endpoints if d.proof and not site.show_body_inline(d)]
    assert with_proof
    for d in with_proof:
        sec = shown[slice_check.page][d.anchor]
        assert '<details class="lean-proof">' in sec and re.search(r'<details class="lean-proof">.*<a href=', sec, re.S)
    # every link to a declaration of a compact page, from any page, lands on a shown declaration
    anchors = {page: {d.anchor for d in m.decls} for page, m in compact.items()}
    missed, followed = [], 0
    for rel, scan in site.scans.items():
        parent = os.path.dirname(rel)
        for link, _line in scan.links:
            path, sep, frag = link.partition("#")
            if not sep or ":" in path:
                continue
            target = os.path.normpath(os.path.join(parent, path)) if path else rel
            frag = unquote(frag)
            if target in compact and frag in anchors[target]:
                followed += 1
                if frag not in shown[target]:
                    missed.append((rel, target, frag))
    assert followed > 1000 and missed == []


@pytest.mark.integration
def test_catalogue_answer_paths_have_live_lean_proofs(built):
    site = built.site
    assert site.answer_proofs
    for key in (True, False):
        seed = max((s for s in site.answer_paths if s.startswith('~') != key),
                   key=lambda s: len(site.answer_paths[s]))
        entry = site.catalogue.by_id[seed.lstrip('~')]
        html = (built.out / entry.page_path).read_text()
        assert f'If the answer is {"yes" if key else "no"}' in html
        for answer, path in site.answer_paths[seed].items():
            target = site.catalogue.by_id[answer.lstrip('~')]
            assert target.page_path in html
            assert not target.is_solved and target != entry
            for edge in zip(path, path[1:]):
                module, decl = site.lean_decl[site.answer_proofs[edge]]
                assert module.page + '#' + site_build.fragment(decl.anchor) in html


@pytest.mark.integration
def test_cardinal_functions(built):
    """Members have their own anchors and exact sizes use the underlying type."""
    site = built.site
    t = site.cardinals
    assert len(t.functions) == 15
    assert set(t.profiles) == set(site.c.spaces)
    for sid in ("sierpinski-space", "real-line", "finite-discrete", "sorgenfrey-line"):
        html = space_html(built, sid)
        for key in t.functions:
            assert html.count(f'id="cardinal-{key}"') == 1
    assert t.profiles["sierpinski-space"].values["size"].exact == "2"
    assert "Undefined outside T₁" in space_html(built, "sierpinski-space")
    assert ("finite-discrete", "size") in t.witness
    line = t.profiles["sorgenfrey-line"]
    assert line.values["networkWeight"].exact == line.values["weight"].exact == "c"
    assert line.values["density"].exact == line.values["piWeight"].exact == "aleph0"
    assert line.order.compare("density", "weight") == "<"
    grid = (built.out / "cardinals" / "index.html").read_text()
    assert grid.count("data-order=") == len(t.profiles) + len(t.unfloored)
    assert set(t.unfloored) == t.finite
    assert len(t.unfloored) >= 26
    assert t.unfloored["empty-space"].values == dict.fromkeys(t.functions, 0)
    assert t.unfloored["sierpinski-space"].values["pseudocharacter"] is None
    assert t.unfloored["finite-discrete"].values["pseudocharacter"] == 1
    assert t.unfloored["finite-presentation-22851dff"].parameters == (93, 93, 6, 42, 45, 42)
    for sid, raw in t.unfloored.items():
        assert set(raw.values) == set(t.functions)
        assert len(raw.comparisons()) == len(t.functions) ** 2
        assert 'href="../cardinals/index.html#finite-comparison"' in space_html(built, sid)
        if site.lean_modules:
            assert f'title="{raw.theorem}"' in space_html(built, sid)
    for k in t.functions:
        assert (built.out / "cardinals" / f"{k}.html").is_file()


@pytest.mark.integration
def test_classic_six(built):
    from topology_by_example.classic_six import NS, WITNESSES

    grid = (built.out / "cardinals" / "index.html").read_text()
    assert 'href="../cardinals/classic-six.html"' in grid
    html = (built.out / "cardinals" / "classic-six.html").read_text()
    assert re.findall(r'<tr id="rank-([0-7]{8})"', html) == [
        r.rank for r in built.site.cardinals.ledger.rows]
    assert html.count('href="../problems/tbe-op-11191.html"') == 2
    assert html.count('href="../problems/tbe-op-11192.html"') == 33
    assert "No witness recorded" not in html
    if built.site.lean_modules:
        for w in WITNESSES.values():
            assert f'title="{NS}{w.theorem}"' in html
        for theorem in ("Coverage.gch_classification", "Coverage.two_gaps_lower", "Coverage.below_iff",
                        "Coverage.plateau_lower", "Coverage.smallDegree_of_arithmetic",
                        "Coverage.one_step_classification", "Coverage.oneStepConsistentWithZFC",
                        "Coverage.full_classification", "Coverage.spectrum_exact", "Coverage.exactSpectrum",
                        "Coverage.obstructionSplit", "Coverage.spectrumGap", "Coverage.spectrum_complete"):
            assert f'title="{NS}{theorem}"' in html


@pytest.mark.integration
def test_cardinal_bridges_close_in_both_directions(built):
    """Every binary consequence in the published profiles reaches the space grid."""
    from topology_by_example.cardinals import BRIDGES, premises

    site = built.site
    for sid, profile in site.cardinals.profiles.items():
        literals = premises(site.c, sid)
        for pid, bridge in BRIDGES.items():
            if bridge.domain and bridge.domain not in literals:
                continue
            value = profile.order.binary(pid)
            if value is not None:
                assert (pid if value else "~" + pid) in literals, (sid, pid, value)


@pytest.mark.integration
def test_cardinal_examples_and_finite_realisation(built):
    tables = built.site.cardinals
    assert len(tables.keys) == len(set(tables.keys))
    for key in ("uniformWeight", "logPower", "dominatingOne", "dominatingReal", "powerOne"):
        assert key in tables.keys
    # New families may begin with only partial information.
    assert sum(all(v.exact or v.domain == "Undefined outside T₁" for v in p.values.values())
               for sid, p in tables.profiles.items() if built.site.c.spaces[sid].family) >= 51
    for sid, key, expected in (
        ("appert-space", "character", "densityZeroCof"),
        ("ordinal-fan", "weight", "ordinalFanCof"),
        ("novak-space", "tightness", "c"),
        ("novak-space-square", "weight", "c"),
        ("tight-novak", "spread", "power"),
        ("double-tight-novak", "lindelofDegree", "power"),
        ("line-power-set-many-origins", "extent", "power"),
        ("line-uncountably-many-origins", "lindelofDegree", "c"),
        ("arens-fort-space", "character", "dominating"),
        ("cocountable-reals", "networkWeight", "sepCountable"),
        ("continuum-sequential-fan", "character", "dominatingReal"),
        ("cantor-cube-two-to-c", "density", "logPower"),
        ("uniform-ultrafilter-doubled-cantor", "weight", "uniformWeight"),
    ):
        assert tables.profiles[sid].values[key].exact == expected
    assert ("line-power-set-many-origins", "extent") in tables.witness
    remainder = tables.profiles["stone-cech-remainder"].values["piCharacter"]
    assert (remainder.lower.term, remainder.upper.term) == ("cofContinuum", "c")
    grid = (built.out / "cardinals" / "index.html").read_text()
    assert 'id="finite-test"' in grid and "first occur at 47 points" in grid
    assert 'id="symbols"' in grid and "sepω(𝔠)" in grid


@pytest.mark.integration
def test_cardinal_questions_and_bounds(built):
    tables = built.site.cardinals
    fan = tables.profiles["countable-power-real-cofinite-fan"].values["tightness"]
    assert (fan.lower.term, fan.upper.term) == ("boundingStar", "c")
    assert fan.exact is None
    for sid in ("tight-novak", "double-tight-novak"):
        w = tables.profiles[sid].values["weight"]
        assert (w.lower.term, w.upper.term) == ("power", "doublePower")
        assert tables.profiles[sid].order.binary("weight-at-most-c") is False
    for sid, questions in tables.questions.items():
        html = space_html(built, sid)
        for pid, _ in questions:
            assert f'problems/{pid.lower()}.html"' in html, (sid, pid)
    assert len({pid for qs in tables.questions.values() for pid, _ in qs}) >= 7


@pytest.mark.integration
def test_cardinal_monograph(built):
    book = built.site.monograph_by_id["04-cardinal-functions"]
    assert (book.volume, book.status) == (4, "series")
    assert ("chapter", "Inequalities in ZFC") in built.site.monograph_outline(book)
    for path in ("cardinals/index.html", "cardinals/classic-six.html", "monographs/cardinal-invariants.html"):
        assert f'href="../{book.page_href}"' in (built.out / path).read_text(encoding="utf-8")
    html = (built.out / book.page_href).read_text(encoding="utf-8")
    assert 'href="../cardinals/classic-six.html"' in html
    assert 'href="../cardinals/index.html"' in html


@pytest.mark.integration
def test_glossary_page_and_concepts(built, content):
    """The unified glossary covers concepts, properties, spaces, families, constructions, cardinal
    functions and axioms, and spaces such as nat-top-scott link to standalone concept definitions."""
    assert len(content.glossary) >= 40
    index_html = (built.out / "glossary" / "index.html").read_text(encoding="utf-8")
    assert 'id="glossary-browser"' in index_html
    assert 'src="../static/glossary-index.js"' in index_html

    js_text = (built.out / "static" / "glossary-index.js").read_text(encoding="utf-8")
    assert js_text.startswith("window.TBX_GLOSSARY = ") and js_text.endswith(";\n")
    payload = json.loads(js_text[len("window.TBX_GLOSSARY = "):-2])
    kinds = {e["k"] for e in payload["entries"]}
    assert kinds == {"concept", "property", "space", "family", "construction", "cardinal", "axiom"}
    assert sum(1 for e in payload["entries"] if e["k"] == "concept") == len(content.glossary)

    nat_scott = (built.out / "spaces" / "nat-top-scott.html").read_text(encoding="utf-8")
    assert 'href="../glossary/scott-topology.html"' in nat_scott
    assert 'href="../glossary/dcpo.html"' in nat_scott

    scott_page = (built.out / "glossary" / "scott-topology.html").read_text(encoding="utf-8")
    assert "Where it is used" in scott_page
    assert 'href="../spaces/nat-top-scott.html"' in scott_page
