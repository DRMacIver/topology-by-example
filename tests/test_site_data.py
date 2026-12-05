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
from topology_by_example.content_lint import RULES
from topology_by_example.content_references import load_reference_context, record_references
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.hierarchy import implication_of
from topology_by_example.site.jscheck import decide_in_node, node
from topology_by_example.slices import (Witness, base_rows, check_slice, decide, impossible_combinations, parse_row,
                                        pretty, row_str)

SPARSE_STUDY = "connectedness-separation-covering"


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    """The publishing build. The builder checks its links (failing on any problem) and, asked to,
    scans what its pages load from the same parse of each page."""
    return build_site(tmp_path_factory.mktemp("site") / "site", config=SiteConfig(strict=True),
                      scan_resources=True)


@pytest.fixture(scope="module")
def drafts_built(tmp_path_factory):
    """A complete drafts build of the real content: every page rendered and written, and every link
    and anchor checked (the builder fails on any problem)."""
    return build_site(tmp_path_factory.mktemp("drafts") / "site", config=SiteConfig(drafts=True))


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
    """Every listed record has a page; properties, constructions, axioms and problems are always
    listed; a study in progress and anything not Lean-verified is left out of a publishing build."""
    c = built.site.c
    spaces = {sid: sp for sid, sp in c.spaces.items() if sp.family is None}
    for d, table in (("properties", content.properties), ("spaces", spaces),
                     ("theorems", c.theorems), ("constructions", content.operators),
                     ("axioms", content.axioms), ("studies", c.slices), ("problems", content.open_problems),
                     ("families", c.families)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)
    # a member of a family has no page of its own: a section of its family's page
    for sid, sp in c.spaces.items():
        if sp.family is not None:
            assert not (built.out / "spaces" / f"{sid}.html").exists(), sid
            assert f'id="m-{sid}"' in (built.out / "families" / f"{sp.family}.html").read_text(encoding="utf-8")
    for sid, s in content.slices.items():
        assert (built.out / "studies" / f"{sid}.html").is_file() == (not s.in_progress), sid
    # every study is published, and so every space and every main property is on the site
    assert not any(s.in_progress for s in content.slices.values())
    assert len(c.slices) == len(content.slices) and len(c.spaces) == len(content.spaces)
    assert set(c.main_properties) == set(content.main_properties)
    assert (built.out / "spaces" / "omega-one.html").is_file()
    assert (built.out / "spaces" / "rationals.html").is_file()  # Lean-verified on the published grid
    assert (built.out / "problems" / "index.html").is_file()


#: each published study's diagram: (boxes, arrows, dashed arrows, properties in no implication,
#: implications also proved directly)
STUDY_DIAGRAMS = {
    "s1": (6, 5, 0, 0, 0),
    "compactness": (7, 5, 0, 1, 0),
    "countability-and-compactness": (11, 10, 0, 0, 0),
    "separation": (9, 7, 1, 0, 0),
    "metrizability-normality-compactness": (11, 10, 2, 0, 0),
    "connectedness": (10, 7, 0, 1, 0),
    SPARSE_STUDY: (30, 30, 0, 1, 5),
}


@pytest.mark.integration
def test_study_diagrams(built, content):
    """Each published study draws its implications between single properties: one box per
    property, one arrow per implication of its transitive reduction (dashed for a chain), each
    linking to a page or to its entry in the list beneath, which names every implication with its
    "See it in Lean" link."""
    published = [sid for sid, s in content.slices.items() if not s.in_progress]
    assert set(STUDY_DIAGRAMS) <= set(published)
    for sid in published:
        s = content.slices[sid]
        page = (built.out / "studies" / f"{sid}.html").read_text(encoding="utf-8")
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
def test_properties_index_diagram(built, content):
    """The properties index draws the implications between single main properties, one diagram per
    study's group of columns, the named groups joining the diagram their ``diagram`` field names, and
    lists the implications between properties of different diagrams."""
    page = (built.out / "properties" / "index.html").read_text(encoding="utf-8")
    svgs = re.findall(r'<svg class="dag-svg" id="dag-properties-([a-z0-9-]+)".*?</svg>', page, re.S)
    assert svgs == ["countability-and-compactness",
                    SPARSE_STUDY, "further-separation", "extreme-connectedness", "cardinality"]
    ov = built.site.property_overview("../")
    main = [p for _, ps in built.site.property_groups for p in ps]
    assert sorted(p for d in ov.diagrams for p in d.properties) == sorted(main)
    for d in ov.diagrams:
        rendered = re.search(rf'<svg class="dag-svg" id="dag-properties-{d.key}".*?</svg>', page, re.S)
        if not d.theorems:
            assert rendered is None
            assert d.isolated == d.properties
            continue
        assert rendered is not None
        svg = rendered.group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(d.properties)
        edges = re.findall(r'<a class="dag-edge[^"]*" href="\.\./theorems/([a-z0-9-]+)\.html"', svg)
        assert edges == d.theorems
    assert len(ov.theorems) >= 10 and ov.between
    theme = {p: d.key for d in ov.diagrams for p in d.properties}
    for t in ov.theorems:
        th = content.theorems[t]
        assert th.status == "lean" and len(th.hypotheses) == 1 and th.conclusion[1]
    for t in ov.between:
        th = content.theorems[t]
        assert theme[th.hypotheses[0][0]] != theme[th.conclusion[0]]
        assert f'href="../theorems/{t}.html"' in page


@pytest.mark.integration
def test_front_page_lists(built, content):
    """The front page introduces the site (from content/home.md), features its chosen items, and
    lists every published study, in order, with its one-line summary and a link to its page; it
    carries no study's lists or decide control. Each study's page lists exactly the combinations
    that occur and its minimal impossible combinations, each example linking the spaces of the
    package's answer (a basic example: the space itself)."""
    html = (built.out / "index.html").read_text(encoding="utf-8")
    published = [sid for sid, s in content.slices.items() if not s.in_progress]
    assert built.site.front_studies == built.site.study_order(published)
    assert re.findall(r'<li class="study-card" id="study-([a-z0-9-]+)"', html) == built.site.front_studies
    assert built.site.front_studies == ["s1", "compactness", "countability-and-compactness", "separation",
                                        "metrizability-normality-compactness", "connectedness",
                                        SPARSE_STUDY]  # by their order field
    assert "decide-data" not in html and 'id="x-' not in html and 'id="c-' not in html
    for sid in built.site.front_studies:
        s = content.slices[sid]
        n = len(s.properties)
        block = re.search(rf'<li class="study-card" id="study-{sid}">.*?</li>', html, re.S).group(0)
        ss = built.site.study_summary(sid)
        assert f'href="studies/{sid}.html"' in block
        page = (built.out / "studies" / f"{sid}.html").read_text(encoding="utf-8")
        occ = re.findall(rf'<li id="c-{sid}-([01]+)" data-combo="\1"', page)
        if s.sparse is not None:
            assert "1446 combinations have examples in ZFC" in block
            assert "21 further combinations have conditional examples" in block
            assert "0 candidates remain unresolved" in block
            assert "Incomplete classification" not in block
            assert sorted(occ) == sorted(w['pattern'] for w in s.sparse.manifest['witnesses'])
            assert 'class="decide' in page and "decide-data" in page
            assert built.site.decide_mode(sid) == "sparse"
            continue  # sparse candidate coverage is not a dense implication/meet table
        assert f"{ss['occurring']} of the {ss['total']} combinations occur" in block
        report = check_slice(content, s)
        witnesses = {row_str(r, n) for r, res in report.results.items() if isinstance(res, Witness)}
        assert sorted(occ) == sorted(witnesses), sid
        # the implications between single properties are listed beneath the diagram, the other
        # minimal impossible combinations in the impossible section, each in decide's order
        imp = re.search(r'<section class="impossible".*?</section>', page, re.S).group(0)
        hier = re.search(r'<section class="hierarchy".*?</section>', page, re.S).group(0)
        keys = [e.key for e in impossible_combinations(content, s)]
        single = [e.key for e in impossible_combinations(content, s) if implication_of(e.literals)]
        assert re.findall(rf'<li id="x-{sid}-([a-z0-9-]+)"', hier) == single
        assert re.findall(rf'<li id="x-{sid}-([a-z0-9-]+)"', imp) == [k for k in keys if k not in single]
        basic = {row_str(r, n): b for b, r in base_rows(content, s).items()}
        sec = re.search(r'<section class="occurring".*?</section>', page, re.S).group(0)
        for code in occ:
            item = re.search(rf'<li id="c-{sid}-{code}".*?</li>', sec, re.S).group(0)
            linked = [a or b for a, b in re.findall(
                r'href="\.\./(?:spaces/([a-z0-9-]+)\.html|families/[a-z0-9-]+\.html#m-([a-z0-9-]+))"', item)]
            want = [basic[code]] if code in basic else re.split(r" [+×] ", pretty(report.results[parse_row(s, code)].expression))
            assert linked == want, (sid, code)
        assert "<table" not in sec  # no wall of cells
        assert 'class="decide' in page and "decide-data" in page
        if sid == "s1":
            assert len(occ) == 20 and len(re.findall(r'<li id="x-', imp + hier)) == 7
        if sid == "countability-and-compactness":
            assert len(occ) == 86 and len(re.findall(r'<li id="x-', imp + hier)) == 17
            assert built.site.decide_mode(sid) == "computed"
            assert re.findall(r'<li class="open-row" data-combo="([01]+)"', page) == ["10100100111", "10100100110"]
        if sid == "separation":
            assert len(occ) == 19 and len(re.findall(r'<li id="x-', imp + hier)) == 10
            assert built.site.decide_mode(sid) == "computed"
            assert len(re.findall(r'<ol class="chain">', imp + hier)) == 3  # three refutations are chains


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
            assert len(codes) == 1470 and outside
            got = decide_in_node({sid: site.decide_model(sid, "", "computed")}, rows={sid: codes})[sid]
            assert got == {code: lookup['answers'].get(code, lookup['outside']) for code in codes}
            assert len(lookup['answers']) == 1467 and lookup['mode'] == 'sparse'
            for r, outcome in site._results[sid].items():
                actual = got[candidates[r]]['kind']
                if outcome.kind == 'unresolved':
                    conditional = any(cd.witness_kind == 'witness' for cd in
                                      site.studies[sid].sparse_conditionals.get(candidates[r], []))
                    assert actual == ('conditional' if conditional else 'unresolved')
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


@pytest.mark.skipif(node() is None, reason="node is not installed")
@pytest.mark.integration
def test_browser_decision_procedure_matches_decide_on_every_real_study_drafts(drafts_built):
    """The in-browser decide procedure agrees with the package in the drafts build. (Separate from
    the publishing-build test so that the two builds can be made by different test workers.)"""
    _check_browser_decisions(drafts_built.site)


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
        'occurring': 1446, 'conditional_only': 21, 'checked_resolved': 1467,
        'without_checked_resolution': 0, 'unresolved': 21,
        'researched_open': 0, 'independent': 0, 'coverage_verified': True,
        'incomplete': False, 'realised': {'min': 1446, 'max': 1467},
    }
    assert {tuple(x['axioms']): (x['witness_patterns'], x['conditional_only'])
            for x in summary['conditional_contexts']} == {
        ('diamond',): (67, 0), ('binary-souslin-tree',): (13, 10), ('ch',): (28, 11),
    }
    page = (built.out / 'studies' / f'{SPARSE_STUDY}.html').read_text(encoding='utf-8')
    conditional = set(re.findall(rf'<li id="conditional-{SPARSE_STUDY}-([01]+)"', page))
    unresolved = set(re.findall(rf'<li id="o-{SPARSE_STUDY}-([01]+)"', page))
    unconditional = {w['pattern'] for w in site.c.slices[SPARSE_STUDY].sparse.manifest['witnesses']}
    assert len(conditional) == 21 and len(unresolved) == 0
    assert conditional == {v.row for v in site.sparse_conditional_rows(SPARSE_STUDY)}
    assert unresolved == {v.row for v in site.sparse_unresolved_rows(SPARSE_STUDY)}
    assert not (conditional & unresolved or conditional & unconditional or unresolved & unconditional)
    assert conditional | unresolved | unconditional == set(site.c.slices[SPARSE_STUDY].sparse.candidates.values())
    assert 'occurring in ZFC lies between 1446 and 1467' in page
    assert 'do not establish existence in ZFC or independence from ZFC' in page
    assert 'Incomplete classification' not in page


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
        prefix + '.CandidateCoverage': {declarations['candidates']},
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
        for sf in shard_files:
            expected[prefix + '.' + Path(sf).stem] = set()
        for w in manifest['witnesses']:
            shard_idx = int(hashlib.sha256(w['pattern'].encode('utf-8')).hexdigest(), 16) % len(shard_files)
            expected[f"{prefix}.WitnessShard{shard_idx:02d}"].add(
                f"{prefix}.Witnesses.realises{w['proof_index']}"
            )
    for extra in manifest['source_sha256']:
        mod_name = prefix + '.' + Path(extra).stem
        expected.setdefault(mod_name, set())
    assert {m.name for m in site.lean_modules if m.certificate_mode and not m.compact} == set(expected)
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

    study_page = (built.out / 'studies' / f'{SPARSE_STUDY}.html').read_text(encoding='utf-8')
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
    assert {p for st in c.slices.values() for p in st.properties} <= set(c.main_properties)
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
    return {p.relative_to(built.out).as_posix(): p.read_text(encoding="utf-8")
            for p in (built.out / "lean").rglob("*.html")}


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
    n = 0
    targets = {}
    for p in built.out.rglob("*.html"):
        for href in re.findall(r'class="see-lean" href="([^"]+)"', p.read_text(encoding="utf-8")):
            path, _, frag = href.partition("#")
            target = (p.parent / path).resolve()
            assert target.is_file(), (p, href)
            if frag:
                if target not in targets:
                    targets[target] = target.read_text(encoding="utf-8")
                assert f'<section class="lean-decl" id="{unquote(frag)}"' in targets[target], (p, href)
            n += 1
    assert n > 80
    for rel in ("spaces/k-topology.html", "spaces/lexicographic-square.html", "theorems/compact-implies-sigma-compact.html",
                "theorems/tychonoff.html", "axioms/ch.html",
                "studies/s1.html", "properties/lindelof.html"):
        assert 'class="see-lean"' in (built.out / rel).read_text(encoding="utf-8"), rel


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
    assert "π-Base, <a href=" in sec and '<span class="math">' in sec and "$" not in sec


#: pages where Lean and the sources may be discussed: About, Errata, the Lean library
_EXEMPT = ("about.html", "errata.html")

#: lint rules that legitimately match the site's own interface: the word Lean ("See it in Lean")
#: and the word "slice" (the site's sections); code spans are checked as <code> elements instead
_UI_RULES = {"lean-word", "lean-code", "internal-slice"}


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


@pytest.mark.integration
def test_no_lean_identifiers_or_internal_vocabulary_on_reader_pages(built, content):
    site = built.site
    names = set(site.lean_decl) | set(site.mathlib_decls)
    names |= {p.lean for p in content.properties.values() if p.lean}
    names |= {o.lean for o in content.operators.values() if o.lean}
    names |= {sp.lean["type"] for sp in content.spaces.values() if sp.lean}
    # identifiers, not English words ("Countable", "Finite"): qualified or camel-case names
    names = {n for n in names if "." in n or re.search(r"[a-z][A-Z]|[A-Z][0-9]", n)}
    identifier_pattern = _substring_pattern(names)
    rules = [r for r in RULES if r.category in ("lean", "internal") and r.id not in _UI_RULES and r.scope is None]
    pages = [p for p in built.out.rglob("*.html")
             if p.relative_to(built.out).parts[0] != "lean" and p.name not in _EXEMPT]
    assert len(pages) > 50
    for p in pages:
        html = p.read_text(encoding="utf-8")
        main = html.split('<main id="main" tabindex="-1">', 1)[1]
        assert "<code>" not in main, p
        text = _reader_text(html)
        for r in rules:
            m = r.pattern.search(text)
            assert m is None, (p.name, r.id, m and text[max(0, m.start() - 60):m.end() + 60])
        identifier = identifier_pattern.search(text)
        assert identifier is None, (p.name, identifier and identifier.group(0))
        for word in ("asserted", "derived", "base space", "top space"):
            assert word not in text.lower(), (p.name, word)


@pytest.mark.integration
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
    assert 'href="https://topology.pi-base.org"' in hero and "about.html#pi-base-credit" in hero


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
def test_drafts_build(drafts_built, content):
    """A drafts build of the real content has every study and its banner. (Studies in progress are
    left out of publishing builds and shown in drafts builds; the fixture tests that mechanism.)"""
    res = drafts_built
    assert res.checked_pages == sum(1 for _ in res.out.rglob("*.html")) > 1000
    for sid in content.slices:
        assert (res.out / "studies" / f"{sid}.html").is_file()
    assert (res.out / "spaces" / "omega-one.html").is_file()
    assert all("drafts-banner" in html for html in res.site.pages.values())
    assert res.site.front_studies[0] == "s1"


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
    """The merged study's page states its results under 𝔱 = ℵ₁ and under CH, each linked to its Lean
    theorems; the problem page lists the Lean results it relies on; a negated axiom reads in its
    recorded wording."""
    site = built.site
    sid = "countability-and-compactness"
    page = (built.out / "studies" / f"{sid}.html").read_text(encoding="utf-8")
    sec = re.search(rf'<section class="conditional" id="conditional-{sid}".*?</section>', page, re.S).group(0)
    text = re.sub(r"\s+([,.])", r"\1", " ".join(_reader_text(f'<main id="main" tabindex="-1">{sec}</main>').split()))
    assert "Assuming \\(\\mathfrak{t} = \\aleph_1\\), both open combinations occur, so exactly the 88 combinations that contain none of the " \
           "impossible combinations occur." in text
    assert "Assuming CH, both open combinations occur" in text
    for k, cr in enumerate(content.slices[sid].conditional, start=1):
        for role, name in (("completeness", cr.completeness), ("count", cr.count)):
            assert site.lean_links[(f"slice-conditional-{role}", f"{sid}/{k}")][1] == name
    assert site.lean_links[("slice-count", sid)][1] == content.slices[sid].lean["count"]
    assert "So between 86 and 88 combinations occur." in " ".join(_reader_text(page).split())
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
    for p in built.out.rglob("*.html"):
        if p.relative_to(built.out).parts[0] != "lean":
            assert "¬𝔱" not in p.read_text(encoding="utf-8") and "¬<span" not in p.read_text(encoding="utf-8"), p
    # the axiom page lists the study that uses it
    ax = (built.out / "axioms" / "tower-number-aleph-one.html").read_text(encoding="utf-8")
    assert f'href="../studies/{sid}.html#conditional-{sid}"' in ax and "\\(\\mathfrak{t} &gt; \\aleph_1\\)" in ax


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
    """The grid's columns come in groups, each property in the first study (in the front page's
    order) that lists it, among the studies not contained in another. The 30-property study
    contains the earlier separation and connectedness studies, leaving regularity and normality
    to the earlier metrizability study. Properties no study lists follow in the named groups."""
    groups = built.site.property_groups
    assert [g.id for g, _ in groups] == [
        "countability-and-compactness", "metrizability-normality-compactness", SPARSE_STUDY, "further-separation",
        "further-countability", "further-compactness", "category-and-completeness",
        "extreme-connectedness", "cardinality"]
    assert groups[1][1] == ["regular", "normal"]
    assert groups[2][1][:2] == ["t0", "t1"] and "t2" in groups[0][1]
    expected = [p for p in built.site.c.slices[SPARSE_STUDY].properties
                if p not in groups[0][1] + groups[1][1]]
    assert groups[2][1] == expected
    html = (built.out / "grid.html").read_text(encoding="utf-8")
    assert re.findall(r'<th scope="colgroup" colspan="(\d+)"', html) == [
        "11", "2", "25", "3", "3", "6", "1", "4", "3"]


@pytest.mark.integration
def test_bibliography_states_each_year_once(built):
    """Each entry of the About page's bibliography gives its year once (a DOI aside), after the publisher."""
    about = (built.out / "about.html").read_text(encoding="utf-8")
    entries = re.findall(r'<li id="bib-([^"]+)">(.*?)</li>', about, re.S)
    assert entries
    years = {e["id"]: str(e["year"]) for e in built.site.src.bibliography if e.get("year")}
    for bid, text in entries:
        plain = re.sub(r"\. DOI \S+\.$", ".", html_lib.unescape(re.sub(r"<[^>]+>", "", text)))
        if bid in years:
            assert plain.count(years[bid]) == 1 and f", {years[bid]}." in plain, (bid, plain)
    assert "DOI 10.1090/S0002-9939-1981-0601748-4." in about


@pytest.mark.integration
def test_front_page_and_navigation(built, content):
    """The real front page: the introduction and every featured item of content/home.md (all
    published), counts from the content, ways in; the sidebar lists every published study."""
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert built.exclusions.featured == []
    feat = re.search(r'<ul class="featured-list">(.*?)</ul>', html, re.S).group(1)
    assert len(re.findall(r"<li>", feat)) == len(content.home.featured) >= 4
    n = built.site.counts
    assert f"<strong>{n['spaces']}</strong> rows of the grid" in html
    assert f"<strong>{n['space_pages']}</strong> pages of spaces" in html
    assert (f"<strong>{n['main_properties']}</strong> main properties and {n['supporting_properties']} supporting"
            in html)
    assert f"<strong>{len(built.site.c.theorems):,}</strong> theorems" in html
    nav = re.search(r'<nav id="site-nav".*?</nav>', html, re.S).group(0)
    for sid in built.site.front_studies:
        assert f'href="studies/{sid}.html"' in nav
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
    """On every study page the results combining several properties come right after the diagram
    (and its collapsed list), before the decide control and the combinations that occur."""
    for sid in content.slices:
        page = (built.out / "studies" / f"{sid}.html").read_text(encoding="utf-8")
        positions = [page.index(m) for m in ('id="props-h"', f'id="implications-{sid}"', f'id="imp-{sid}"',
                                              f'id="decide-{sid}"', f'id="occ-{sid}"')]
        assert positions == sorted(positions), sid


@pytest.mark.integration
def test_product_study_copy(built):
    """Copy about how examples are combined follows each study's ``combine``: the connectedness
    study speaks of products, the About page of sums and, for that study, of products."""
    page = (built.out / "studies" / "connectedness.html").read_text(encoding="utf-8")
    assert "binary products of them give the other" in page and "Products of 2 basic examples" in page
    assert "Sums of" not in page and "disjoint sums of them" not in page
    about = html_lib.unescape(re.sub(r"<[^>]+>", "", (built.out / "about.html").read_text(encoding="utf-8")))
    assert ("built from a few basic examples as their disjoint sum (as their binary product in Connectedness and "
            "disconnectedness)") in " ".join(about.split())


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
    for p in built.out.rglob("*.html"):
        rel = p.relative_to(built.out).as_posix()
        for href in re.findall(r'href="([^"#:]*)#([^"]+)"', p.read_text(encoding="utf-8")):
            target = os.path.normpath(os.path.join(os.path.dirname(rel), href[0])) if href[0] else rel
            frag = unquote(href[1])
            if target in compact and frag in anchors[target]:
                followed += 1
                if frag not in shown[target]:
                    missed.append((rel, target, frag))
    assert followed > 1000 and missed == []
