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
    render_content_files,
    render_slice_files,
)
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.slices import (
    check_slice,
    compare_pinned,
    load_pinned,
    pibase_crosscheck,
    source_differences,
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


def test_generated_lean_up_to_date(content, refs):
    expected, content_shards = render_content_files(content, refs.mathlib_crosswalk, pibase=refs.pibase)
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


def test_references_render(content):
    from topology_by_example.content_references import all_record_references, load_reference_context

    ctx = load_reference_context()
    rendered = dict((r.path, refs) for r, refs in all_record_references(content, ctx))
    for refs in rendered.values():
        for r in refs:
            assert r.title, f"{r.source} has no bibliography entry"


def test_pibase_theory(content, refs):
    from topology_by_example.pibase_theory import Replay, deduce, replays

    rules = replays(content, refs.pibase)
    by_id = {r.uid: r for r in rules}
    assert by_id.keys() == refs.pibase.theorems.keys()
    assert not [rule.uid for rule in rules if not rule.support]
    for rule in rules:
        facts, conflicts = deduce([rule], dict(rule.hypotheses))
        prop, sign = rule.conclusion
        assert not conflicts and facts[prop].value == sign, rule.uid
        assert facts[prop].theorem == rule.uid
    facts, conflicts = deduce(
        [by_id["T000685"]], {"topological-manifold": True, "compact": True, "subsingleton": False}
    )
    assert not conflicts and not facts["contractible"].value
    assert facts["contractible"].theorem == "T000685"
    facts, conflicts = deduce([by_id["T000771"]], {"ultrametrizable": True})
    assert not conflicts and facts["ultraparacompact"].theorem == "T000771"
    facts, conflicts = deduce(rules, {"ultraparacompact": True, "metrizable": True})
    assert not conflicts and facts["ultrametrizable"].value
    # A consequence of the chart and path rules, without a separate canonical theorem.
    facts, conflicts = deduce([by_id["T000082"]], {"locally-euclidean-half-space": True})
    assert not conflicts
    assert facts["locally-embedded-arc-connected"].theorem == "T000082"
    facts, conflicts = deduce(rules, {"locally-euclidean-half-space": True, "homogeneous": True})
    assert not conflicts and facts["locally-n-euclidean"].value
    assert by_id["T000134"].conclusion == ("second-category", True)
    assert by_id["T000315"].conclusion == ("second-category", False)
    assert by_id["T000630"].hypotheses == (("t1", True), ("empty-space-property", False))
    facts, conflicts = deduce(rules, {"locally-countable": True})
    assert not conflicts
    assert facts["countable-tightness"].value
    assert facts["countable-tightness"].theorem == "T000186"
    facts, conflicts = deduce([by_id["T000630"]], {"t1": True})
    assert not conflicts and "has-closed-point" not in facts
    facts, conflicts = deduce([by_id["T000630"]], {"t1": True, "has-closed-point": False})
    assert not conflicts and facts["empty-space-property"].value
    # A new, unsupported source claim must never become a usable rule.
    unproved = Replay("synthetic", (("compact", True),), ("finite", True), ())
    with pytest.raises(ValueError, match="no proof"):
        unproved.clause("X")
    facts, conflicts = deduce([unproved], {"compact": True})
    assert not conflicts and "finite" not in facts
