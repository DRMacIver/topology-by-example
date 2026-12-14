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

from topology_by_example.content import CONTENT_DIR, facts, iter_records, load_content, parse_expr
from topology_by_example.content_references import load_reference_context, record_references
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.hierarchy import implication_of
from topology_by_example.site.jscheck import decide_in_node, node
from topology_by_example.slices import (Witness, base_rows, check_slice, decide, impossible_combinations, parse_row,
                                        pretty, row_str)

SPARSE_STUDY = "connectedness-separation-covering"
COMPACT_HAUSDORFF_STUDY = "compact-hausdorff"
BICONNECTED_POLISH_STUDY = "biconnected-polish-spaces"
COMPACT_CW_STUDY = "compact-connected-cw-complexes"
DOMAIN_THEORY_STUDY = "non-hausdorff-domain-theory"
LIPHAM_SPACES_STUDY = "lipham-spaces"
WIP_STUDY = "other-properties"
POLISH_SPACES_STUDY = "polish-spaces"
HOMEO_GROUPS_STUDY = "homeomorphism-groups"
WEAK_STUDY = "weak-separation"
PUBLISHED_MONOS = [
    SPARSE_STUDY, COMPACT_HAUSDORFF_STUDY, BICONNECTED_POLISH_STUDY, COMPACT_CW_STUDY,
    HOMEO_GROUPS_STUDY, LIPHAM_SPACES_STUDY, DOMAIN_THEORY_STUDY, WIP_STUDY, POLISH_SPACES_STUDY,
    WEAK_STUDY,
]


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    """The publishing build. The builder checks its links (failing on any problem) and, asked to,
    scans what its pages load from the same parse of each page."""
    return build_site(tmp_path_factory.mktemp("site") / "site", config=SiteConfig(strict=True),
                      scan_resources=True)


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
    for d, table in (("properties", content.properties), ("spaces", spaces),
                     ("theorems", c.theorems), ("constructions", content.operators),
                     ("axioms", content.axioms), ("problems", content.open_problems),
                     ("families", c.families)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)
    assert (built.out / "monographs" / "index.html").is_file()
    for sid in PUBLISHED_MONOS:
        assert sid in c.slices
        assert (built.out / built.site.page_path("slice", sid)).is_file(), sid
    # archived smaller slices stay in content/slices/ but are hidden from the published site
    assert set(c.slices) == set(PUBLISHED_MONOS)
    for archived in ("s1", "compactness", "countability-and-compactness",
                     "metrizability-normality-compactness", "separation", "connectedness"):
        assert archived in content.slices
        assert not (built.out / "monographs" / f"{archived}.html").exists()
    # a member of a family has no page of its own: a section of its family's page
    for sid, sp in c.spaces.items():
        if sp.family is not None:
            assert not (built.out / "spaces" / f"{sid}.html").exists(), sid
            assert f'id="m-{sid}"' in (built.out / "families" / f"{sp.family}.html").read_text(encoding="utf-8")
    assert not any(s.in_progress for s in content.slices.values())
    assert len(c.spaces) == len(content.spaces)
    assert set(c.main_properties) == set(content.main_properties)
    assert (built.out / "spaces" / "omega-one.html").is_file()
    assert (built.out / "spaces" / "rationals.html").is_file()  # Lean-verified on the published grid
    assert (built.out / "problems" / "index.html").is_file()


#: each published monograph's diagram: (boxes, arrows, dashed arrows, properties in no implication,
#: implications also proved directly)
STUDY_DIAGRAMS = {
    SPARSE_STUDY: (30, 30, 0, 1, 5),
}


@pytest.mark.integration
def test_study_diagrams(built, content):
    """Each published monograph draws its implications between single properties: one box per
    property, one arrow per implication of its transitive reduction (dashed for a chain), each
    linking to a page or to its entry in the list beneath, which names every implication with its
    "See it in Lean" link."""
    published = list(built.site.c.slices)
    assert set(STUDY_DIAGRAMS) <= set(published)
    for sid in published:
        s = content.slices[sid]
        page = (built.out / built.site.page_path("slice", sid)).read_text(encoding="utf-8")
        hier = re.search(r'<section class="hierarchy".*?</section>', page, re.S).group(0)
        svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(s.properties), sid
        edges = re.findall(r'<a class="dag-edge([^"]*)" href="([^"]*)" aria-label="([^"]*)"', svg)
        h = built.site.hierarchy(sid, "../")
        shape = (len(nodes), len(edges), sum("dag-chain" in c for c, _, _ in edges), len(h.isolated), len(h.redundant))
        if sid in STUDY_DIAGRAMS:
            assert shape == STUDY_DIAGRAMS[sid], sid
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
    assert appearances.count("t2") > 1
    assert all(len(d.properties) <= 18 for d in ov.diagrams)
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


@pytest.mark.integration
def test_front_page_lists(built, content):
    """The front page introduces the site (from content/home.md), features its chosen items, and
    lists published volumes and companions. The full list is on the monographs index. The front page
    carries no study's lists or decide control. Each study's page lists exactly the combinations
    that occur and its minimal impossible combinations, each example linking the spaces of the
    package's answer (a basic example: the space itself)."""
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert built.site.front_studies == PUBLISHED_MONOS
    assert 'id="wip-monographs-h"' not in html
    monos_html = (built.out / "monographs/index.html").read_text(encoding="utf-8")
    assert re.findall(r'<li class="study-card" id="monograph-([a-z0-9-]+)"', monos_html) == [
        "01-separation-connectedness-covering", "02-compact-hausdorff", "03-finite-t0-spaces",
        "set-theory-by-example",
        "biconnected-polish-spaces", "cardinal-invariants", "compact-connected-cw-complexes",
        "homeomorphism-groups", "lipham-spaces", "non-hausdorff-domain-theory", "other-properties",
        "polish-spaces", "weak-separation",
    ]
    assert 'id="monograph-cardinal-invariants"' in monos_html
    assert 'id="monograph-set-theory-by-example"' in monos_html
    assert "decide-data" not in html and 'id="x-' not in html and 'id="c-' not in html
    for sid in built.site.front_studies:
        s = content.slices[sid]
        mono = built.site.monograph_by_slice[sid]
        block = re.search(rf'<li class="study-card" id="monograph-{mono.id}">.*?</li>', monos_html, re.S).group(0)
        assert f'href="../{mono.page_href}"' in block
        assert (f'id="monograph-{mono.id}"' in html) == (mono.status != "wip")
        page = (built.out / mono.page_href).read_text(encoding="utf-8")
        occ = re.findall(rf'<li id="c-{sid}-([01]+)" data-combo="\1"', page)
        if sid == SPARSE_STUDY:
            assert "1448 combinations have examples in ZFC" in block
            assert "19 further combinations have conditional examples" in block
            assert "0 candidates remain unresolved" in block
            assert "Incomplete classification" not in block
        elif sid == COMPACT_HAUSDORFF_STUDY:
            assert "179 combinations have examples in ZFC" in block
            assert "259 further combinations have conditional examples" in block
            assert "160 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == POLISH_SPACES_STUDY:
            assert "262 combinations have examples in ZFC" in block
            assert "2398 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == HOMEO_GROUPS_STUDY:
            assert "203 combinations have examples in ZFC" in block
            assert "3054 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == BICONNECTED_POLISH_STUDY:
            assert "1 combinations have examples in ZFC" in block
            assert "0 further combinations have conditional examples" in block
            assert "124 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == COMPACT_CW_STUDY:
            assert "16 combinations have examples in ZFC" in block
            assert "1098 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == LIPHAM_SPACES_STUDY:
            assert "24 combinations have examples in ZFC" in block
            assert "5 further combinations have conditional examples" in block
            assert "842 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == DOMAIN_THEORY_STUDY:
            assert "1426 combinations have examples in ZFC" in block
            assert "0 further combinations have conditional examples" in block
            assert "84 candidates remain unresolved" in block
            assert "Incomplete classification" in block
        elif sid == WEAK_STUDY:
            assert "218 combinations have examples in ZFC" in block
            assert "21 further combinations have conditional examples" in block
            assert "0 candidates remain unresolved" in block
            assert "Incomplete classification" not in block
            assert "10 combinations have opposite answers under different axioms" in block
        else:
            assert "3171 combinations have examples in ZFC" in block
            assert "51 further combinations have conditional examples" in block
            assert "2004 candidates remain unresolved" in block
            assert "Incomplete classification" in block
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
    site = built.site
    summary = site.study_summary(SPARSE_STUDY)
    assert {key: summary[key] for key in (
        'n', 'total', 'candidates', 'outside', 'occurring', 'conditional_only',
        'checked_resolved', 'without_checked_resolution', 'unresolved',
        'researched_open', 'independent', 'coverage_verified', 'incomplete', 'realised',
    )} == {
        'n': 30, 'total': 2 ** 30, 'candidates': 1467, 'outside': 2 ** 30 - 1467,
        'occurring': 1448, 'conditional_only': 19, 'checked_resolved': 1467,
        'without_checked_resolution': 0, 'unresolved': 19,
        'researched_open': 0, 'independent': 0, 'coverage_verified': True,
        'incomplete': False, 'realised': {'min': 1448, 'max': 1467},
    }
    assert {tuple(x['axioms']): (x['witness_patterns'], x['conditional_only'])
            for x in summary['conditional_contexts']} == {
        ('diamond',): (67, 0), ('binary-souslin-tree',): (13, 9), ('ch',): (28, 10),
    }
    page = (built.out / site.page_path('slice', SPARSE_STUDY)).read_text(encoding='utf-8')
    conditional = set(re.findall(rf'<li id="conditional-{SPARSE_STUDY}-([01]+)"', page))
    unresolved = set(re.findall(rf'<li id="o-{SPARSE_STUDY}-([01]+)"', page))
    unconditional = {w['pattern'] for w in site.c.slices[SPARSE_STUDY].sparse.manifest['witnesses']}
    assert len(conditional) == 19 and len(unresolved) == 0
    assert conditional == {v.row for v in site.sparse_conditional_rows(SPARSE_STUDY)}
    assert unresolved == {v.row for v in site.sparse_unresolved_rows(SPARSE_STUDY)}
    assert not (conditional & unresolved or conditional & unconditional or unresolved & unconditional)
    assert conditional | unresolved | unconditional == set(site.c.slices[SPARSE_STUDY].sparse.candidates.values())
    assert 'occurring in ZFC lies between 1448 and 1467' in page
    assert 'do not establish existence in ZFC or independence from ZFC' in page
    assert 'Incomplete classification' not in page

    wip_summary = site.study_summary(WIP_STUDY)
    assert {key: wip_summary[key] for key in (
        'n', 'candidates', 'occurring', 'conditional_only', 'without_checked_resolution',
        'coverage_verified', 'incomplete',
    )} == {
        'n': 26, 'candidates': 5226, 'occurring': 3171, 'conditional_only': 51,
        'without_checked_resolution': 2004, 'coverage_verified': True, 'incomplete': True,
    }


@pytest.mark.integration
def test_sparse_recipe_proof_links_and_exact_certificate_downloads(built):
    """Each selected recipe reaches its own proof, with all certificate anchors preserved.

    Read each large output and raw source once, never once per linked witness.
    """
    site = built.site
    sparse = site.c.slices[SPARSE_STUDY].sparse
    manifest = sparse.manifest
    prefix, declarations = manifest['module_prefix'], manifest['declarations']
    import hashlib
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
        assert raw == mod.raw_source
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
    ordinal_facts = _facts_listed(space_html(built, "discrete-ordinal-limit-successors"))
    # Cardinality properties now belong to the main grid, rather than auxiliary Facts.
    assert not {"cardinality-c", "cardinality-less-than-c"} & set(ordinal_facts)
    ordinal = space_html(built, "discrete-ordinal-limit-successors")
    assert all(f'id="p-{p}"' in ordinal for p in ("cardinality-c", "cardinality-less-than-c"))
    lex = (built.out / "spaces" / "lexicographic-square.html").read_text(encoding="utf-8")
    assert "complete-linearly-orderable" in _facts_listed(lex)
    assert "compact" not in _facts_listed(lex)  # a main property (of a published study), not a fact
    assert "countable-chain-condition" not in _facts_listed(lex)  # a main property of the grid
    assert "countable-extent" in _facts_listed(lex) and "finite" not in _facts_listed(lex)


def _lean_pages(built):
    return {rel: html for rel, html in built.site.pages.items() if rel.startswith("lean/")}


@pytest.mark.integration
def test_every_lean_field_resolves(built, content):
    """Every lean-status theorem and value, every space with a Lean type and every slice's Lean
    theorems has a "See it in Lean" target: an anchor of a declaration block on a Lean page."""
    site = built.site
    content = site.c
    pages = _lean_pages(built)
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
    page, anchor = site.lean_links[("theorem", "compact-implies-sigma-compact")]
    assert page.startswith("lean/Generated/ContentCheck") and anchor == "check-compact-implies-sigma-compact"
    # a general theorem proved by a Mathlib declaration lands on its check, ours on the declaration
    page, anchor = site.lean_links[("theorem", "tychonoff")]
    assert page.startswith("lean/Generated/ContentCheck") and anchor == "check-tychonoff"
    assert site.lean_links[("theorem", "first-countable-linear-order-criterion")][1] == \
        "TopologyByExample.firstCountableTopology_of_countable_cofinal"
    page, anchor = site.lean_links[("axiom", "ch")]
    assert page.startswith("lean/Generated/ContentCheck") and anchor == "check-ch"
    assert site.lean_links[("space", "k-topology")][1] == "TopologyByExample.KTopology"


@pytest.mark.integration
def test_see_it_in_lean_links_resolve(built):
    import posixpath

    n = 0
    pages = built.site.pages
    for rel, html in pages.items():
        if 'class="see-lean"' not in html:
            continue
        parent = posixpath.dirname(rel)
        for href in re.findall(r'class="see-lean" href="([^"]+)"', html):
            path, _, frag = href.partition("#")
            target_rel = posixpath.normpath(posixpath.join(parent, path)) if path else rel
            assert target_rel in pages, (rel, href)
            if frag:
                assert f'<section class="lean-decl" id="{unquote(frag)}"' in pages[target_rel], (rel, href)
            n += 1
    assert n > 80
    for rel in ("spaces/k-topology.html", "spaces/lexicographic-square.html", "theorems/compact-implies-sigma-compact.html",
                "theorems/tychonoff.html", "axioms/ch.html",
                "monographs/01-separation-connectedness-covering.html",
                "monographs/other-properties.html", "properties/lindelof.html"):
        assert 'class="see-lean"' in pages[rel], rel


@pytest.mark.integration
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


@pytest.mark.integration
def test_references_sections_match_record_references(built, content):
    ctx = load_reference_context()
    kinds = {"Property": "properties", "Space": "spaces", "Theorem": "theorems", "Operator": "constructions",
             "Axiom": "axioms", "Slice": "studies", "Problem": "problems", "Family": "families"}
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


@pytest.mark.integration
def test_pibase_names_are_typeset(built):
    html = (built.out / "spaces" / "lexicographic-square.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="references".*?</section>', html, re.S).group(0)
    assert 'bibliography.html#bib-pi-base">π-Base</a>, <a href=' in sec and '<span class="math">' in sec and "$" not in sec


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


def _substring_pattern(words):
    """Match any exact substring, factoring shared prefixes instead of rescanning per name."""
    words = sorted(words)
    trie = {}
    for word in words:
        node = trie
        for char in word:
            node = node.setdefault(char, {})
        node[None] = {}

    def pattern(node):
        alternatives = [re.escape(char) + pattern(child) for char, child in node.items() if char is not None]
        if None in node:
            alternatives.append("")
        if not alternatives:
            return r"(?!)"
        return alternatives[0] if len(alternatives) == 1 else "(?:" + "|".join(alternatives) + ")"

    try:
        return re.compile(pattern(trie))
    except RecursionError:
        # An unusually long literal can exceed the recursive trie's depth. Flat
        # alternatives retain exact substring semantics without recursive encoding.
        return re.compile("|".join(map(re.escape, words)))


@pytest.mark.parametrize("names", [set(), {""}, {"Foo", "Foo.bar", "foo?", "(ℕ → X)", "α.β", "x+y"}])
def test_substring_pattern_preserves_literal_substrings(names):
    pattern = _substring_pattern(names)
    texts = ["", "plain prose", "prefixFoo.barsuffix", "foo!", "foo?", "xxyzz", "xx+yzz",
             "before (ℕ → X) after", "αxβ", "before α.β after",
             _reader_text('<main id="main" tabindex="-1">prefix(&#8469; &rarr; X)suffix &#945;.&#946;</main>')]
    for text in texts:
        match = pattern.search(text)
        assert (match is not None) == any(name in text for name in names)
        if match is not None:
            assert match.group(0) in names


def test_substring_pattern_preserves_long_literals():
    name = "Foo." + "a" * 1100
    pattern = _substring_pattern({name})
    assert pattern.search("prefix" + name + "suffix").group(0) == name
    assert pattern.search(name[:-1]) is None


_USES_LIST_UL = re.compile(r'(<details class="uses-list"><summary>.*?</summary>\s*<ul>)(.*?)(</ul>\s*</details>)', re.S)
_LI_ITEM = re.compile(r"<li>.*?</li>", re.S)
_IDENT_TRIGGER = re.compile(r"[a-z][A-Z]|[A-Z][0-9]")
_IDENT_TRIGGER_ALL = re.compile(r"(?=[a-z][A-Z]|[A-Z][0-9])")


@pytest.fixture(scope="module")
def _reader_pages(built):
    """All reader-facing HTML pages (excluding lean/ and exempt pages), with visible main text
    extracted once for the Lean-identifier check. Repeated witness ``<li>`` entries
    inside theorem ``uses-list`` blocks are kept on the first page where each distinct item
    appears and elided on later duplicates (cutting ~125 MB of repeated witness lists to <1 MB
    while checking every distinct witness item and every page's own prose/summary)."""
    seen_uses_items: set[str] = set()

    def dedup_uses(m: re.Match) -> str:
        kept = []
        for item in _LI_ITEM.findall(m.group(2)):
            if item not in seen_uses_items:
                seen_uses_items.add(item)
                kept.append(item)
        return m.group(1) + "".join(kept) + m.group(3)

    out = []
    for rel, html in built.site.pages.items():
        if (rel.startswith("lean/") or rel.rsplit("/", 1)[-1] in _EXEMPT
                or _is_open_problems_desk_page(Path(rel))):
            continue
        trimmed = _USES_LIST_UL.sub(dedup_uses, html) if 'class="uses-list"' in html else html
        out.append((Path(rel), html, _reader_text(trimmed)))
    return out


@pytest.mark.integration
def test_no_lean_identifiers_on_reader_pages(built, content, _reader_pages):
    site = built.site
    names = set(site.lean_decl) | set(site.mathlib_decls)
    names |= {p.lean for p in content.properties.values() if p.lean}
    names |= {o.lean for o in content.operators.values() if o.lean}
    names |= {sp.lean["type"] for sp in content.spaces.values() if sp.lean}
    # identifiers, not English words ("Countable", "Finite"): qualified or camel-case names
    names = {n for n in names if "." in n or _IDENT_TRIGGER.search(n)}
    # Index every name by a mandatory 3-character anchor around its first '.' (for qualified names)
    # or its first camel-case / uppercase-digit transition (for unqualified names). Checking every
    # '.' and every overlapping trigger position in each page's text preserves exact substring
    # semantics while avoiding thousands of trie matches per page.
    dotted_by_3gram: dict[str, list[str]] = {}
    dotted_edge: list[str] = []
    nodot_len2: set[str] = set()
    nodot_by_right3: dict[str, list[str]] = {}
    nodot_by_left3: dict[str, list[str]] = {}
    for n in names:
        dot = n.find(".")
        if dot >= 0:
            if 0 < dot < len(n) - 1:
                dotted_by_3gram.setdefault(n[dot - 1:dot + 2], []).append(n)
            else:
                dotted_edge.append(n)
        else:
            m = _IDENT_TRIGGER.search(n)
            start = m.start()
            if start + 3 <= len(n):
                nodot_by_right3.setdefault(n[start:start + 3], []).append(n)
            elif start > 0:
                nodot_by_left3.setdefault(n[start - 1:start + 2], []).append(n)
            else:
                nodot_len2.add(n)
    dotted_edge_pattern = _substring_pattern(dotted_edge) if dotted_edge else None
    # The interface links to Lean, and code spans are checked as HTML above the text scan.
    rules = [re.compile(r"\bTopologyByExample\.|\bCounterexamples\.[A-Z]"), re.compile(r"×ₗ")]
    assert len(_reader_pages) > 50
    for p, html, text in _reader_pages:
        main = html.split('<main id="main" tabindex="-1">', 1)[1]
        assert "<code>" not in main, p
        for r in rules:
            m = r.search(text)
            assert m is None, (p.name, r.pattern, m and text[max(0, m.start() - 60):m.end() + 60])
        if "." in text:
            if dotted_edge_pattern is not None:
                identifier = dotted_edge_pattern.search(text)
                assert identifier is None, (p.name, identifier and identifier.group(0))
            pos = text.find(".")
            end = len(text) - 1
            seen_3: set[str] = set()
            while pos >= 0:
                if 0 < pos < end:
                    key = text[pos - 1:pos + 2]
                    if key not in seen_3:
                        seen_3.add(key)
                        bucket = dotted_by_3gram.get(key)
                        if bucket is not None:
                            for cand in bucket:
                                assert cand not in text, (p.name, cand)
                pos = text.find(".", pos + 1)
        if _IDENT_TRIGGER.search(text):
            seen_r: set[str] = set()
            seen_l: set[str] = set()
            tlen = len(text)
            for m in _IDENT_TRIGGER_ALL.finditer(text):
                s = m.start()
                if nodot_len2:
                    two = text[s:s + 2]
                    assert two not in nodot_len2, (p.name, two)
                if s + 3 <= tlen:
                    rkey = text[s:s + 3]
                    if rkey not in seen_r:
                        seen_r.add(rkey)
                        bucket = nodot_by_right3.get(rkey)
                        if bucket is not None:
                            for cand in bucket:
                                assert cand not in text, (p.name, cand)
                if s > 0:
                    lkey = text[s - 1:s + 2]
                    if lkey not in seen_l:
                        seen_l.add(lkey)
                        bucket = nodot_by_left3.get(lkey)
                        if bucket is not None:
                            for cand in bucket:
                                assert cand not in text, (p.name, cand)


@pytest.mark.integration
def test_slice_name_has_no_id(built, content):
    for s in content.slices.values():
        assert not re.match(r"S[0-9]+\b", s.name)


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
    # Only the second edition of the book is a source: nothing on the page refers to the first.
    for s in ("first edition", "First edition", "1970", "1st ed.", "both editions"):
        assert s not in html, s
    assert 'href="errata.html"' in (built.out / "index.html").read_text(encoding="utf-8")


@pytest.mark.integration
def test_no_source_comparison_outside_errata(built):
    pages = [built.out / "index.html", built.out / "grid.html"]
    pages += sorted((built.out / "spaces").glob("*.html")) + sorted((built.out / "properties").glob("*.html"))
    for p in pages:
        text = html_lib.unescape(re.sub(r"<[^>]+>", "", p.read_text(encoding="utf-8")))
        # Words can disagree at a coordinate in a proof; only source-specific
        # comparison wording belongs exclusively on the errata page.
        for marker in ("What the sources say", "Chart", "sources disagree", "source disagreement",
                       "≠", "deduced", "π-Base:"):
            assert marker not in text, (p.name, marker)


@pytest.mark.integration
def test_general_theorems_and_conditions_on_pages(built):
    index = (built.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert '>General results <span class="group-count">' in index and "theorems/tychonoff.html" in index.replace("../", "")
    page = (built.out / "theorems" / "compact-linearly-orderable-implies-complete-linearly-orderable.html")
    assert "is nonempty, " in page.read_text(encoding="utf-8")  # the side condition joins the hypotheses
    # the forward direction needs no side condition (forward_lean): only the converse names it
    product = (built.out / "theorems" / "product-compact.html").read_text(encoding="utf-8")
    assert "Assume that" not in product and "Conversely, if" in product and "are nonempty" in product
    second = (built.out / "theorems" / "open-extension-second-category.html").read_text(encoding="utf-8")
    # its forward direction needs no condition either (forward_lean): only the converse names it
    assert "Assume that" not in second and "Conversely, if" in second and "is nonempty" in second
    # a derived value gives its reason; the side condition its step uses is implied by "not compact"
    plane = (built.out / "spaces" / "sorgenfrey-plane.html").read_text(encoding="utf-8")
    assert '<a href="#p-compact">Because the Sorgenfrey line is not compact</a>' in plane
    line = (built.out / "spaces" / "sorgenfrey-line.html").read_text(encoding="utf-8")
    assert '<a href="#p-countable-chain-condition">Because it is separable</a>' in line
    for p in [*built.out.glob("spaces/*.html"), *built.out.glob("properties/*.html"), built.out / "errata.html"]:
        assert "ollows from theorems" not in p.read_text(encoding="utf-8"), p.name
    nyikos = (built.out / "problems" / "nyikos-problem-1.html").read_text(encoding="utf-8")
    assert "Open" in nyikos and 'href="../axioms/ch.html"' in nyikos


@pytest.mark.integration
def test_real_site_is_fully_verified(built):
    """S1 is fully formalised: no row or cell is expected or open, nothing is excluded."""
    ex = built.exclusions
    assert not ex.unverified, "\n".join(ex.lines())


@pytest.mark.integration
def test_sorgenfrey_line_results(built):
    """A result about one space sits on that space's page; the σ-compactness proof cites it."""
    html = (built.out / "spaces" / "sorgenfrey-line.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="result-detail" id="r-compact-subsets-countable".*?</section>', html, re.S).group(0)
    assert "Compact subsets are countable" in sec
    assert 'href="../lean/Spaces/SorgenfreyLine.html#TopologyByExample.SorgenfreyLine.countable_of_isCompact"' in sec
    proof = re.search(r'<section class="cell-detail" id="p-sigma-compact".*?</section>', html, re.S).group(0)
    assert 'href="../spaces/sorgenfrey-line.html#r-compact-subsets-countable"' in proof


@pytest.mark.integration
def test_general_theorem_lists_where_it_is_cited(built):
    """A general theorem's page lists the proofs that cite it, linking to each proof's section."""
    html = (built.out / "theorems" / "bounded-countable-sets-omega-bounded.html").read_text(encoding="utf-8")
    sec = re.search(r'<section aria-labelledby="uses-h">.*?</section>', html, re.S).group(0)
    assert "Cited on space pages" in sec and "A general result" not in html
    assert '<a href="../spaces/omega-one.html#p-omega-bounded">' in sec
    # and the result about the Sorgenfrey line says which proof uses it
    line = (built.out / "spaces" / "sorgenfrey-line.html").read_text(encoding="utf-8")
    sec = re.search(r'<section class="result-detail" id="r-compact-subsets-countable".*?</section>', line, re.S).group(0)
    assert re.search(r'<p class="how used-in">Used in: <a href="\.\./spaces/sorgenfrey-line\.html#p-sigma-compact">'
                     r'the proof that it is not σ-compact</a>', sec)


@pytest.mark.integration
def test_merged_study_beyond_zfc(built, content):
    """The open problem page lists the Lean results it relies on; a negated axiom reads in its
    recorded wording; the axiom page lists the WIP monograph that uses it."""
    site = built.site
    # the problem page
    nyikos = content.open_problems["nyikos-problem-1"]
    html = (built.out / "problems" / "nyikos-problem-1.html").read_text(encoding="utf-8")
    proved = re.search(r'<section id="proved".*?</section>', html, re.S).group(0)
    assert proved.count('class="see-lean"') == len(nyikos.lean) >= 5
    for k, x in enumerate(nyikos.lean, start=1):
        assert site.lean_links[("problem-lean", f"nyikos-problem-1/{k}")][1] == x.declaration
    # negations of axioms in their recorded wording, never with ¬
    fr = (built.out / "spaces" / "franklin-rajagopalan-space.html").read_text(encoding="utf-8")
    assert (" false</span> assuming <a href=\"../axioms/tower-number-aleph-one.html\">"
            '<span class="math">\\(\\mathfrak{t} &gt; \\aleph_1\\)</span></a>') in fr
    for rel, page_html in built.site.pages.items():
        if not rel.startswith("lean/") and not _is_open_problems_desk_page(Path(rel)):
            assert "¬𝔱" not in page_html and "¬<span" not in page_html, rel
    # the axiom page lists the WIP monograph that uses it
    ax = (built.out / "axioms" / "tower-number-aleph-one.html").read_text(encoding="utf-8")
    assert "\\(\\mathfrak{t} &gt; \\aleph_1\\)" in ax
    assert 'href="../monographs/other-properties.html' in ax


@pytest.mark.integration
def test_holding_directory_is_not_presented(built):
    """Lean files in the holding directory (work for a later study) are not part of the library's pages."""
    pages = _lean_pages(built)
    assert not any(p.startswith("lean/Wip/") for p in pages)
    assert not any(m.name.startswith("TopologyByExample.Wip.") for m in built.site.lean_modules)
    assert "Wip" not in pages["lean/index.html"]


@pytest.mark.integration
def test_reasons_prefer_short_derivations_through_main_properties(built):
    """A value's reason is the last step of its preferred derivation (shallowest, then through main
    properties, then through the most basic properties), not of whichever theorem happens to come
    first."""
    lex = (built.out / "spaces" / "lexicographic-square.html").read_text(encoding="utf-8")
    assert '<a href="#p-second-countable">Because it is not separable</a>' in lex
    for sid in ("omega-one-closed-extension", "omega-one-power-closed-extension"):
        page = (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
        # not Hausdorff and not perfectly normal are both proved directly; Hausdorff is more basic
        assert '<a href="#p-metrizable">Because it is not Hausdorff</a>' in page, sid
    one = (built.out / "spaces" / "one-point-space.html").read_text(encoding="utf-8")
    assert '<a href="#p-first-countable">Because it is second countable</a>' in one


@pytest.mark.integration
def test_transfer_statements_state_the_conclusion_about_the_result(built):
    """A clause whose hypotheses are about the argument and whose one negated literal about the
    result comes last reads "If ..., then ... is not ...", with the side conditions among the
    hypotheses."""
    def statement(tid):
        page = (built.out / "theorems" / f"{tid}.html").read_text(encoding="utf-8")
        st = re.search(r'<p class="statement">(.*?)</p>', page).group(1)
        return html_lib.unescape(re.sub(r"<[^>]+>", "", st)).replace("\\(", "").replace("\\)", "")
    assert statement("closed-extension-not-normal") == "If X is T₁ and has at least two points, then X^{+} is not normal."
    assert statement("one-point-compactification-not-completely-normal") == \
        "If X is not normal, then X^{*} is not completely normal."
    assert statement("product-normal-first-factor") == "If X \\times Y is normal and Y is nonempty, then X is normal."
    assert statement("closed-extension-not-t2") == "If X is nonempty, then X^{+} is not Hausdorff."
    # clauses that amount to an equivalence read as one, with a hypothesis that only one direction needs
    assert statement("one-point-compactification-t2") == \
        "X^{*} is Hausdorff if and only if X is Hausdorff and weakly locally compact."
    assert statement("countable-power-sigma-compact") == "X^{\\mathbb{N}} is σ-compact if and only if X is compact."
    assert statement("one-point-compactification-regular-iff") == (
        "If X is Hausdorff and weakly locally compact, then X^{*} is regular. Conversely, if X is T₁ and X^{*} "
        "is regular, then X is Hausdorff and weakly locally compact.")


@pytest.mark.integration
def test_grid_columns_are_grouped_by_study(built):
    """The grid's columns come in groups: Volume 1 (30 properties), the additional properties of
    WIP Compact Hausdorff, WIP Non-Hausdorff Domain Theory, and WIP Other Properties, then the named
    groups of content/property-groups.yaml."""
    groups = built.site.property_groups
    assert [g.id for g, _ in groups] == [
        SPARSE_STUDY, COMPACT_HAUSDORFF_STUDY, LIPHAM_SPACES_STUDY, DOMAIN_THEORY_STUDY, WIP_STUDY,
        WEAK_STUDY, "further-separation", "further-countability", "further-compactness",
        "category-and-completeness", "extreme-connectedness", "cardinality"]
    assert len(groups[0][1]) == 30
    assert len(groups[1][1]) == 9
    assert len(groups[2][1]) == 4
    assert len(groups[3][1]) == 3
    assert len(groups[4][1]) == 2
    assert groups[5][1] == ["unique-sequential-limits", "kc-square", "anticompact", "sequentially-discrete"]
    gdata = json.loads((built.out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert len(gdata["props"]) == len(built.site.grid_all_properties)
    assert sum(1 for p in gdata["props"] if p["m"] == 1) == len(built.site.property_order)
    assert len(gdata["spaces"]) == len(built.site.space_order)
    assert len(gdata["defaults"]["cols"]) == 6
    assert len(gdata["theorems"]) >= 100
    html = (built.out / "grid.html").read_text(encoding="utf-8")
    assert 'id="grid-panel"' in html and 'id="grid-suggest-bar"' in html and 'src="static/grid-data.js"' in html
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
    assert "10.1090/S0002-9939-1981-0601748-4" in bib_html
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
    assert len(re.findall(r"<li>", feat)) == 4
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
    assert "families/cofinite-topology.html#m-cofinite-reals" in {x["h"] for x in index}


@pytest.mark.integration
def test_spaces_most_like_this_one(built):
    html = (built.out / "spaces" / "sorgenfrey-plane.html").read_text(encoding="utf-8")
    sec = re.search(r'<section aria-labelledby="similar-h">.*?</section>', html, re.S).group(0)
    items = re.findall(r"<li>.*?</li>", sec, re.S)
    assert 1 <= len(items) <= site_build.SIMILAR_MAX
    assert all("the same" in x for x in items)


@pytest.mark.integration
def test_study_page_order(built, content):
    """On every monograph page the results combining several properties come right after the diagram
    (and its collapsed list), before the decide control and the combinations that occur."""
    for sid in built.site.c.slices:
        page = (built.out / built.site.page_path("slice", sid)).read_text(encoding="utf-8")
        positions = [page.index(m) for m in ('id="props-h"', f'id="implications-{sid}"', f'id="imp-{sid}"',
                                              f'id="decide-{sid}"', f'id="occ-{sid}"')]
        assert positions == sorted(positions), sid


@pytest.mark.integration
def test_monograph_series_and_wip_pages(built):
    """Monographs index separates numbered series volumes, companion works, and WIP monographs."""
    idx = (built.out / "monographs" / "index.html").read_text(encoding="utf-8")
    assert "Series volumes" in idx and "Companion works" in idx and "Work-in-progress monographs" in idx
    assert "Topology by Example 1: Separation, Connectedness, and Covering" in idx
    assert "Topology by Example 2: Compact Hausdorff Spaces" in idx
    assert "Set Theory by Example" in idx
    assert "Topology by Example WIP: Other Properties" in idx
    assert idx.index("Series volumes") < idx.index("Companion works") < idx.index("Work-in-progress monographs")
    ch = (built.out / "monographs" / "02-compact-hausdorff.html").read_text(encoding="utf-8")
    assert "work in progress" not in ch
    assert "Incomplete classification" in ch
    wip = (built.out / "monographs" / "other-properties.html").read_text(encoding="utf-8")
    assert "work in progress" in wip
    assert "Incomplete classification" in wip
    # Standalone (non-slice) monographs have HTML companion pages, sidebar links, outlines, and Lean links
    stbe = (built.out / "monographs" / "set-theory-by-example.html").read_text(encoding="utf-8")
    assert "Set Theory by Example" in stbe
    assert "Contents of the PDF edition" in stbe
    assert "Forcing and set-theoretic models" in stbe
    card = (built.out / "monographs" / "cardinal-invariants.html").read_text(encoding="utf-8")
    assert "Cardinal Functions of Topological Spaces" in card
    assert "Cardinal functions" in card
    nav = re.search(r'<nav id="site-nav".*?</nav>', idx, re.S).group(0)
    assert 'href="../monographs/set-theory-by-example.html"' in nav
    assert 'href="../monographs/cardinal-invariants.html"' in nav
    # Lean index gives Forcing, Cardinals, Axioms, and Formalised textbooks dedicated sections
    lean_idx = (built.out / "lean" / "index.html").read_text(encoding="utf-8")
    for anchor in ('id="role-forcing"', 'id="role-cardinals"', 'id="role-axioms"', 'id="role-textbooks"'):
        assert anchor in lean_idx
    assert "Engelking" in lean_idx and "Halbeisen" in lean_idx
    # Keep extended highlights on the theorem and monograph pages.
    thms = (built.out / "theorems" / "index.html").read_text(encoding="utf-8")
    assert 'id="notable-h"' in thms and "Arhangel’skiĭ’s cardinality theorem" in thms
    assert "Hofmann–Mislove theorem" in thms and "Dow–Juhász cardinality bound" in thms
    front = (built.out / "index.html").read_text(encoding="utf-8")
    assert 'id="notable-front-h"' not in front
    assert "Notable theorems in this monograph" in ch and "Arhangel’skiĭ’s cardinality theorem" in ch
    assert "Fifteen countable transitive forcing models" in stbe
    assert "The Classic Six classification" in card
    assert "Highlights:" in idx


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
    for rel, html_text in built.site.pages.items():
        if "#" not in html_text:
            continue
        parent = os.path.dirname(rel)
        for href in re.findall(r'href="([^"#:]*)#([^"]+)"', html_text):
            target = os.path.normpath(os.path.join(parent, href[0])) if href[0] else rel
            frag = unquote(href[1])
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
