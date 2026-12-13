"""Data-integrity tests for the real canonical layer, content/.

These never run Lean: `lake build` (from lean/) checks the generated ContentCheck.lean. Here we
check that the content is valid against the source layers and crosswalks, that the grid is
complete, that every slice passes its check, that the differences from the sources are exactly
the pinned ones, and that the generated Lean file is up to date.
"""

import pytest

from topology_by_example.content import (
    CONTENT_DIR,
    book_claims,
    grid,
    grid_problems,
    load_content,
    load_references,
    validate_content,
)
from topology_by_example.content_lean import (
    GENERATED,
    GENERATED_MODULE,
    GENERATOR,
    SLICE_GENERATED,
    SLICE_GENERATED_MODULE,
    render,
    render_content_files,
    render_slice_files,
    slice_module_path,
)
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.slices import (
    check_slice,
    compare_pinned,
    decide,
    load_pinned,
    parse_row,
    pibase_crosscheck,
    source_differences,
    status_rollup,
)

pytestmark = pytest.mark.integration


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def refs():
    return load_references()


def test_explicit_pibase_coverage(content, refs):
    """Every assertion must have a proof or a documented opposite result."""
    from topology_by_example.pibase_coverage import coverage

    report = coverage(content, refs.pibase)
    assert not report["missing_spaces"]
    assert not report["missing_properties"]
    exceptions = {
        (row["space"], row["property"]): row["status"]
        for row in report["claims"]
        if row["status"] not in {"matches", "conditional"}
    }
    assert exceptions == {
        ("S000118", "P000014"): "disagrees",
        ("S000137", "P000015"): "disagrees",
    }


@pytest.fixture(scope="module")
def cells(content, refs):
    return grid(content, refs, book_claims())


@pytest.fixture(scope="module")
def slice_files(content):
    """The rendered slice check and its conditional modules (rendering is slow; do it once)."""
    return render_slice_files(content)


def test_families_and_their_members(content):
    """Check provenance across all families without freezing the current deductive closure."""
    from topology_by_example.content import inherited_conditions, inherited_values, space_row, witness_only

    original_members = {"closed-ray-topologies": ["closed-ray-bounded-rationals", "closed-ray-omega-one"],
                       "cofinite-topology": ["cofinite-naturals", "cofinite-reals"],
                       "discrete-spaces": ["finite-discrete", "discrete-naturals", "discrete-reals",
                                           "discrete-power-set-reals", "discrete-ordinal-limit-successors"],
                       "indiscrete-spaces": ["indiscrete-pair", "indiscrete-three",
                                                  "indiscrete-naturals", "indiscrete-reals"],
                       "cocountable-topology": ["cocountable-reals"],
                       "countable-ordinal-spaces": ["countable-limit-ordinal", "countable-successor-ordinal"],
                       "excluded-point-topologies": ["excluded-point-countable", "excluded-point-uncountable"],
                       "fort-spaces": ["fort-uncountable"],
                       "fortissimo-spaces": ["fortissimo-uncountable", "fortissimo-aleph-one", "fortissimo-aleph-two"],
                       "lines-with-origins": ["line-two-origins", "line-countably-many-origins",
                                              "line-uncountably-many-origins", "line-power-set-many-origins"],
                       "particular-point-topologies": ["particular-point-finite", "particular-point-countable",
                                                       "particular-point-uncountable"],
                       "right-order-topologies": ["right-order-reverse-well-ordered", "right-order-naturals",
                                                  "right-order-reverse-naturals", "right-order-bounded-real",
                                                  "right-order-reals", "right-order-omega-one",
                                                      "right-order-unit-interval", "right-order-rational-unit-interval",
                                                      "right-order-omega-plus-one-plus-reverse-omega",
                                                      "left-ray-omega-plus-one"]}

    # Preserve existing members and their relative order while allowing additions.
    for fid, expected in original_members.items():
        assert [sid for sid in content.members(fid) if sid in expected] == expected

    for fid in content.families:
        for sid in content.members(fid):
            row = space_row(content, sid)
            specific = witness_only(content, sid)
            general_conditions = inherited_conditions(content, sid)
            assert specific.isdisjoint(inherited_values(content, sid)), sid
            for pid, proof in row.derivations.items():
                if proof.asserted:
                    assert (pid in specific) == (pid in content.spaces[sid].values), (sid, pid)
                    continue
                # A theorem application depends on the witness exactly when a premise
                # or side condition on this member does.
                theorem = content.theorems.get(proof.theorem)
                conditions = theorem.conditions if theorem else ()
                uses_witness = any(s == sid and q in specific for s, q, _ in proof.premises)
                uses_witness |= any(role is None and cid not in general_conditions for role, cid in conditions)
                assert (pid in specific) == uses_witness, (sid, pid, proof)

    # Compactness holds throughout the family. The upper cardinal bound uses the witness.
    assert content.spaces["cofinite-reals"].hypothesis == ("continuum",)
    assert content.spaces["cofinite-reals"].lean["type"] == "CofiniteTopology ℝ"
    specific = witness_only(content, "cofinite-reals")
    assert "cardinality-at-most-c" in specific
    assert "compact" in inherited_values(content, "cofinite-reals")


def test_content_valid(content, refs):
    problems = validate_content(content, refs)
    assert problems == [], "\n".join(problems)


def test_grid_complete(cells):
    problems = grid_problems(cells)
    assert problems == [], "\n".join(problems)


# Slice ids are their filenames; defer parsing canonical content until this test runs.
@pytest.mark.parametrize("slice_id", sorted(
    p.stem for p in (CONTENT_DIR / "slices").glob("*.md") if p.name != "README.md"
))
def test_slice_check(content, slice_id):
    s = content.slices[slice_id]
    rep = check_slice(content, s)
    assert rep.problems == [], "\n".join(rep.problems)
    if s.sparse is not None:
        assert set(rep.results) == set(s.sparse.candidates)
    else:
        assert len(rep.results) == 2 ** len(s.properties)


def test_differences_pinned(content, refs, cells):
    computed = []
    for s in content.slices.values():
        computed += pibase_crosscheck(content, s, refs)
    computed += source_differences(content, cells)
    problems = compare_pinned(computed, load_pinned())
    assert problems == [], "\n".join(problems)


def test_s1_shape(content):
    s = content.slices["s1"]
    r = status_rollup(content, s)
    assert r["rows"] == {"total": 64, "refuted": 44, "witness": 20, "independent": 0, "open": 0, "unresolved": 0}
    assert decide(content, s, parse_row(s, "101101")).expression == ("sum", ("k-topology", "sorgenfrey-line"))


def test_s1_basis_equivalent_not_equal_to_pibase_projection(content, refs):
    """Our S1 basis has "metrizable and Lindelöf => separable", where the projection of π-Base's
    theory has "... => second countable": syntactically different, logically equivalent."""
    from topology_by_example.enumerate import project
    from topology_by_example.pibase import Atom
    from topology_by_example.slices import consistent_rows, slice_theorems, unentailed_clauses

    s = content.slices["s1"]
    idx = {p: i for i, p in enumerate(s.properties)}
    ours = [frozenset((idx[p], v) for p, v in t.forbidden()) for t in slice_theorems(content, s)]
    proj = project(refs.pibase.theorem_list(),
                   [Atom(content.properties[p].cross_ids["pi-base"], True) for p in s.properties])
    theirs = [frozenset(cl.literals) for cl in proj.clauses]
    assert set(ours) != set(theirs)
    assert sorted(proj.consistent) == consistent_rows(content, s)
    assert unentailed_clauses(ours, consistent_rows(content, s), theirs, proj.consistent) == ([], [])


def test_generated_lean_up_to_date(content, refs):
    expected, content_shards = render_content_files(content, refs.mathlib_crosswalk)
    assert GENERATED.is_file(), f"{GENERATED} is missing; run `uv run {GENERATOR}`"
    assert GENERATED.read_text(encoding="utf-8") == expected, (
        f"{GENERATED} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
    )
    shard_dir = GENERATED.with_suffix("")
    expected_shard_paths = set()
    for mod, text in sorted(content_shards.items()):
        path = shard_dir / (mod.rsplit(".", 1)[-1] + ".lean")
        expected_shard_paths.add(path)
        assert path.is_file(), f"{path} is missing; run `uv run {GENERATOR}`"
        assert path.read_text(encoding="utf-8") == text, (
            f"{path} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
        )
    actual_shard_paths = set(shard_dir.glob("*.lean")) if shard_dir.is_dir() else set()
    assert actual_shard_paths == expected_shard_paths, (
        f"stale content check shard files; run `uv run {GENERATOR}`"
    )


def test_lean_root_imports_generated_check():
    root = (LEAN_DIR / "TopologyByExample.lean").read_text(encoding="utf-8")
    assert f"import {GENERATED_MODULE}" in root
    assert f"import {SLICE_GENERATED_MODULE}" in root
    assert f"import {SLICE_GENERATED_MODULE}Sparse" in root


def test_generated_slice_check_up_to_date(slice_files):
    expected, cond_sources = slice_files
    assert SLICE_GENERATED.is_file(), f"{SLICE_GENERATED} is missing; run `uv run {GENERATOR}`"
    assert SLICE_GENERATED.read_text(encoding="utf-8") == expected, (
        f"{SLICE_GENERATED} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
    )
    expected_cond_paths = set()
    for mod, text in sorted(cond_sources.items()):
        path = SLICE_GENERATED.parent / (mod.rsplit(".", 1)[-1] + ".lean")
        expected_cond_paths.add(path)
        assert path.is_file(), f"{path} is missing; run `uv run {GENERATOR}`"
        assert path.read_text(encoding="utf-8") == text, (
            f"{path} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
        )
    actual_cond_paths = (
        set(SLICE_GENERATED.parent.glob("SliceCheckConditional*.lean"))
        | set(SLICE_GENERATED.parent.glob("SliceCheckSparse*.lean"))
        | set(SLICE_GENERATED.parent.glob("SliceCheckDense*.lean"))
    )
    assert actual_cond_paths == expected_cond_paths, (
        f"stale conditional slice check files; run `uv run {GENERATOR}`"
    )


def test_s1_is_formalised(slice_files):
    """S1 has a Lean module, so the slice check covers its data and all 64 rows."""
    assert slice_module_path("s1").is_file()
    text, extra = slice_files
    s1_text = extra.get("TopologyByExample.Generated.SliceCheckDenseS1", text)
    assert ("example : s1Table.all (fun e ↦ TopologyByExample.Slices.S1.data.solve e.1 == e.2) = true := by\n"
            "  decide +kernel") in s1_text
    s1 = s1_text.split("section S1", 1)[1].split("end S1", 1)[0]
    assert s1.count("-- 0") >= 1 and s1.count(": refuted by ") == 44 and s1.count(": witness") == 20


def test_second_study(content, slice_files):
    """The compactness study: published, with its Lean module S2 checked against the content on
    all 128 rows (22 realised, 106 refuted by its seven implications), and eight examples."""
    from topology_by_example.slices import check_slice, slice_theorems

    s = content.slices["compactness"]
    assert not s.in_progress and s.lean_name == "S2" and slice_module_path(s).is_file()
    rep = check_slice(content, s)
    assert rep.ok, rep.problems
    kinds = [r.kind for r in rep.results.values()]
    assert len(kinds) == 128 and kinds.count("witness") == 22 and kinds.count("refuted") == 106
    assert len(slice_theorems(content, s)) == 7 and len(s.base_spaces) == 8
    text, extra = slice_files
    s2_text = extra.get("TopologyByExample.Generated.SliceCheckDenseS2", text)
    s2 = s2_text.split("section S2", 1)[1].split("end S2", 1)[0]
    assert s2.count(": refuted by ") == 106 and s2.count(": witness") == 22


def test_axioms_meet_the_criteria(content):
    """Every axiom states itself in Lean and cites the consistency of itself (and of its negation
    where that is used); nothing assumes several axioms without a joint-consistency record."""
    from topology_by_example.content import literal_consistency_cited

    assert content.axioms["ch"].lean
    assert literal_consistency_cited(content, "ch") and literal_consistency_cited(content, "~ch")


def test_open_problems(content):
    p = content.open_problems["nyikos-problem-1"]
    assert p.status == "open" and p.origin == "literature" and "ch" in p.axioms
    assert "tower-number-aleph-one" in p.axioms
    assert set(p.studies) == {"s1", "compactness", "countability-and-compactness",
                              "metrizability-normality-compactness", "other-properties"}
    q = content.open_problems["separable-countably-compact-non-normal"]
    assert q.status == "open" and q.origin == "literature"
    assert set(q.studies) == {"metrizability-normality-compactness", "other-properties"}


def test_prose_lint_clean(content):
    from topology_by_example.content_lint import lint_content

    problems = lint_content(content)
    assert problems == [], "\n".join(problems)


def test_references_render(content):
    from topology_by_example.content_references import all_record_references, load_reference_context

    ctx = load_reference_context()
    rendered = dict((r.path, refs) for r, refs in all_record_references(content, ctx))
    for refs in rendered.values():
        for r in refs:
            assert r.title, f"{r.source} has no bibliography entry"
    sq = [(r.source, r.locator) for r in rendered[content.spaces["lexicographic-square"].path]]
    assert sq == [("steen-seebach-2e", "Example 48"), ("pi-base", "S000041")]
    lind = rendered[content.properties["lindelof"].path]
    assert ("engelking", "Section 3.8, p. 192") in [(r.source, r.locator) for r in lind]
    assert lind[0].citation() == "Steen and Seebach, *Counterexamples in Topology*, 2nd ed. (1978), p. 19"
    assert any(r.url == "https://topology.pi-base.org/properties/P000018" for r in lind)


def test_space_cli_shows_independent_and_open_cells(capsys):
    """The ``space`` command prints a value independent of ZFC as independent, as the grid does,
    and an open cell with the problem that asks it."""
    from topology_by_example.slices import main

    assert main(["space", "franklin-rajagopalan-space"]) == 0
    lines = {ln.split()[0]: ln.split()[1:] for ln in capsys.readouterr().out.splitlines() if ln.startswith("  ")}
    assert lines["first-countable"][0] == "independent"
    assert lines["completely-normal"] == ["unknown", "(problem", "franklin-rajagopalan-complete-normality)"]


def test_polish_existential_witness_replays_alongside_named_example(content):
    from topology_by_example.sparse_studies import check_solution

    study = content.slices['polish-spaces']
    pattern = '0010000000001000110100100111111'
    check_solution(content, 'TBE-OP-5490', study.properties, pattern, study.ambient)
