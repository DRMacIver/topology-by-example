"""Unit tests for open-problem candidate batch mining, ambient/probe conjecture mining, and admission."""

from __future__ import annotations

from dataclasses import replace
import json
from pathlib import Path

import pytest

from topology_by_example.content import load_content
from topology_by_example.expand_open_problems import (
    ExistingOpenProblemsIndex,
    ADMISSIONS_MODULE,
    FRONTIER_NAMESPACE,
    admit_triaged_batch,
    find_partial_profile_suspects,
    format_triage_prompt,
    mine_candidate_batch,
    synthesize_existence_prop,
    synthesize_implication_prop,
    synthesize_transfer_prop,
)
from topology_by_example.mine_conjectures import (
    mine_implication_conjectures,
    mine_transfer_conjectures,
)
from topology_by_example.open_problems import is_frontier_module, load_open_problems_catalogue

FIXTURE = Path(__file__).parent / "fixtures" / "content"


@pytest.fixture
def toy_content():
    c = load_content(FIXTURE)
    for sp in c.spaces.values():
        for pid, val in list(sp.values.items()):
            if val.value in ("true", "false"):
                sp.values[pid] = replace(val, status="lean")
    for tid, thm in list(c.theorems.items()):
        c.theorems[tid] = replace(thm, status="lean")
    return c


def test_mine_implications_respects_ambient(toy_content):
    # Without ambient, `alpha` does not imply `gamma` (s110 has alpha=T, beta=T, gamma=F).
    # Make `beta` our ambient property and remove s110 so every beta-space has gamma=T,
    # while a non-beta space still has gamma=F.
    c = toy_content
    del c.spaces["s110"]
    # Ensure at least one beta-space has alpha=T, gamma=T (s011 has alpha=F, beta=T, gamma=T;
    # set alpha=T on s011 so beta => alpha & beta => gamma both hold on beta-spaces).
    tpl = next(iter(c.spaces["s011"].values.values()))
    c.spaces["s011"].values["alpha"] = replace(tpl, space="s011", property="alpha", value="true", status="lean")
    # Also add a non-beta space with alpha=T, gamma=F so without ambient `alpha => gamma` fails!
    c.spaces["s100"] = replace(
        c.spaces["s001"],
        id="s100",
        name="s100",
        values={
            "alpha": replace(tpl, space="s100", property="alpha", value="true", status="lean"),
            "beta": replace(tpl, space="s100", property="beta", value="false", status="lean"),
            "gamma": replace(tpl, space="s100", property="gamma", value="false", status="lean"),
        },
    )
    res_no_amb = mine_implication_conjectures(
        c, properties=("alpha", "gamma"), max_premises=1, min_support=1, include_negated_conclusions=False
    )
    stmts_no_amb = {x["statement"] for x in res_no_amb["candidates"]}
    assert "alpha => gamma" not in stmts_no_amb

    res_amb = mine_implication_conjectures(
        c,
        properties=("alpha", "gamma"),
        ambient=("beta",),
        max_premises=1,
        min_support=1,
        include_negated_conclusions=False,
    )
    assert res_amb["ambient"] == ["beta"]
    stmts_amb = {x["statement"] for x in res_amb["candidates"]}
    assert "beta => gamma" in stmts_amb


def test_mine_transfers_probe_fallback_for_unrecorded_operator(toy_content):
    # Remove all recorded `sum` spaces so recorded_instances == 0, and verify probe fallback runs.
    c = toy_content
    for sp in c.spaces.values():
        if sp.operator == "sum":
            sp.operator = None
    res = mine_transfer_conjectures(
        c,
        operators=["sum"],
        properties=["alpha", "beta", "gamma"],
        min_support=1,
        same_property_only=True,
        use_probes_when_unrecorded=True,
    )
    assert res["by_operator"]["sum"]["recorded_instances"] == 0
    assert res["by_operator"]["sum"]["probe_instances"] > 0


def test_partial_profile_suspects_flags_one_missing_literal(toy_content):
    # Remove `gamma` from s110 so s110 matches alpha=T, beta=T and is missing ~gamma!
    del toy_content.spaces["s110"].values["gamma"]
    profiles = {
        "s110": {"alpha": True, "beta": True},
        "s001": {"alpha": False, "beta": False, "gamma": True},
        "s011": {"alpha": False, "beta": True, "gamma": True},
    }
    suspects = find_partial_profile_suspects(
        toy_content,
        profiles,
        {sid: set() for sid in profiles},
        [("alpha", True), ("beta", True), ("gamma", False)],
    )
    assert len(suspects) == 1
    assert suspects[0]["space"] == "s110"
    assert suspects[0]["missing"] == ["~gamma"]


def test_compound_properties_do_not_shadow_their_first_predicate(toy_content, tmp_path):
    props = toy_content.properties
    props["alpha"] = replace(props["alpha"], lean="ToyBeta X ∧ ToyGamma X")
    props["beta"] = replace(props["beta"], lean="ToyBeta X")
    props["gamma"] = replace(props["gamma"], lean="IsEmpty X ∨ ToyGamma X")
    query = synthesize_existence_prop(toy_content, [("alpha", True), ("gamma", True)])
    assert "(IsEmpty X ∨ ToyGamma X)" in query
    frontier = tmp_path / "FrontierMined" / "Admissions.lean"
    frontier.parent.mkdir()
    frontier.write_text(
        f"def Both : Prop := {query}\n"
        "def Single : Prop := ∃ (X : Type) (_ : TopologicalSpace X), ToyBeta X\n"
    )
    index = ExistingOpenProblemsIndex(toy_content, tmp_path / "catalogue.json", frontier)
    assert index.existing_queries == [
        ("Both", (("alpha", True), ("gamma", True))),
        ("Single", (("beta", True),)),
    ]


def test_frontier_submodule_index_and_reconstruction(toy_content, tmp_path):
    from topology_by_example.reconstruction import generated_targets

    frontier = tmp_path / "FrontierMined" / "Admissions.lean"
    frontier.parent.mkdir()
    frontier.write_text("")
    part = tmp_path / "FrontierMined" / "Polish.lean"
    name = "PolishSpacesRowMUAExample"
    prop = synthesize_existence_prop(toy_content, [("alpha", True)])
    part.write_text(f"def {name} : Prop := {prop}\n")
    index = ExistingOpenProblemsIndex(toy_content, tmp_path / "catalogue.json", frontier)
    assert index.existing_queries == [(name, (("alpha", True),))]
    item = {"id": "toy", "lean_module": f"{FRONTIER_NAMESPACE}.Polish",
            "lean_name": f"{FRONTIER_NAMESPACE}.{name}", "locator": ""}
    rows, cells, skipped = generated_targets(toy_content, [item], tmp_path)
    assert list(rows["toy"]) == [("alpha", True)]
    assert not cells and not skipped


def _run_catalogue_locations() -> None:
    catalogue = load_open_problems_catalogue()
    root = Path(__file__).resolve().parents[1]
    entries = [p for p in catalogue.problems if is_frontier_module(p.lean_module)]
    assert entries and {p.id for p in entries} == {
        p.id for p in catalogue.problems if p.lean_name.startswith(FRONTIER_NAMESPACE + ".")
    }
    sources = {}
    for entry in catalogue.problems:
        path = Path("lean", *entry.lean_module.split(".")).with_suffix(".lean")
        assert path.as_posix() == entry.lean_file
        if path not in sources:
            sources[path] = (root / path).read_text().splitlines()
        assert entry.short_lean_name in sources[path][entry.lean_line - 1]


def _run_frontier_skips_partial(content) -> None:
    from topology_by_example.expand_open_problems import mine_candidate_batch

    batch = mine_candidate_batch(
        content,
        sources=("frontier",),
        studies=("polish-spaces",),
        frontier_size=2,
        limit_per_source=50,
        limit=50,
        use_search=False,
    )
    queries = {
        frozenset(tuple(x) for x in c["logical_signature"].get("query", ()))
        for c in batch["candidates"]
    }
    # clopen-dispersion-tree is Polish, biconnected, and not compact (partial Polish profile)
    assert frozenset({
        ("completely-metrizable", True),
        ("separable", True),
        ("biconnected", True),
        ("compact", False),
    }) not in queries


def _run_monograph_rows(tmp_path: Path, content) -> None:
    from topology_by_example.expand_open_problems import (
        _lower_prose_preserving_math,
        mine_monograph_rows,
        synthesize_existence_prop,
    )

    assert _lower_prose_preserving_math(r"Contains a copy of $\beta\mathbb{N}$") == (
        r"contains a copy of $\beta\mathbb{N}$"
    )

    # countable-chain-condition expands to a ∀-expression and must be parenthesized in ∃ conjuncts
    prop_str = synthesize_existence_prop(
        content,
        [("compact", True), ("countable-chain-condition", True), ("t2", True)],
    )
    assert "(∀ S : Set (Set X)," in prop_str

    # Test the coverage of the admitted batch with its original unsolved status.
    # Later resolutions deliberately make rows eligible for further questions.
    solutions = tmp_path / "solutions"
    solutions.mkdir()
    res = mine_monograph_rows(
        content,
        studies=("compact-hausdorff",),
        solutions_path=solutions,
        include_partial_matches=False,
    )
    assert res["by_study"]["compact-hausdorff"]["uncovered_rows"] == 0
    assert res["mua_decisions"] == 0


@pytest.fixture(scope="module")
def _bg_expand_heavy(request, tmp_path_factory, real_content):
    import os
    import traceback as _tb

    names = {
        item.originalname
        for item in request.session.items
        if item.fspath.basename == "test_expand_open_problems.py"
    }
    wanted = (
        "test_catalogue_locations",
        "test_frontier_skips_canonical_partial_profile_witnesses",
        "test_monograph_rows_helpers_and_ambient_inclusion",
    )
    if (
        not all(w in names for w in wanted)
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 3
    ):
        return None
    m_dir = tmp_path_factory.mktemp("monograph_rows")
    tasks = [
        ("catalogue", _run_catalogue_locations),
        ("frontier", lambda: _run_frontier_skips_partial(real_content)),
        ("monograph", lambda: _run_monograph_rows(m_dir, real_content)),
    ]
    children = []
    for key, fn in tasks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            try:
                fn()
                payload = json.dumps([True, ""]).encode("utf-8")
            except BaseException:
                payload = json.dumps([False, _tb.format_exc()]).encode("utf-8")
            view = memoryview(payload)
            while view:
                n = os.write(w_fd, view)
                view = view[n:]
            os.close(w_fd)
            os._exit(0)
        os.close(w_fd)
        children.append((key, pid, r_fd))
    out: dict[str, tuple[bool, str]] = {}
    for key, pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            ok, err = json.loads(raw)
            out[key] = (ok, err)
        except Exception:
            out[key] = (False, raw or f"worker exited with status {status}")
    return out


@pytest.mark.integration
def test_catalogue_locations(_bg_expand_heavy):
    if _bg_expand_heavy is not None:
        ok, err = _bg_expand_heavy["catalogue"]
        if not ok:
            raise AssertionError(err)
        return
    _run_catalogue_locations()


def test_lean_prop_synthesizers(toy_content):
    ex = synthesize_existence_prop(toy_content, [("alpha", True), ("gamma", False)])
    assert "∃ (X : Type) (_ : TopologicalSpace X)," in ex
    assert "¬(" in ex

    assert "Nontrivial X" in synthesize_existence_prop(toy_content, [], ["nontrivial"])
    with pytest.raises(ValueError, match="Unknown condition"):
        synthesize_existence_prop(toy_content, [], ["unknown"])

    im = synthesize_implication_prop(toy_content, [("alpha", True)], ("gamma", True), ["nonempty"])
    assert "∀ (X : Type) [TopologicalSpace X]," in im
    assert "Nonempty X" in im

    tr = synthesize_transfer_prop(
        toy_content,
        "sum",
        [("arg1", "alpha", True), ("arg2", "alpha", True)],
        ("result", "alpha", True),
    )
    assert "∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]," in tr


def test_mine_and_admit_roundtrip(tmp_path, toy_content):
    # Create minimal fake catalogue.json and FrontierMined/Admissions.lean
    cat_path = tmp_path / "catalogue.json"
    cat_path.write_text(
        json.dumps(
            {
                "schema_version": "2.0",
                "generated": "2026-12-08",
                "total_problems": 1,
                "total_modules": 1,
                "total_new_definitions": 0,
                "summary": {},
                "coverage_ledger": [],
                "problems": [
                    {
                        "id": "TBE-OP-0010",
                        "rank": 1,
                        "title": "Existing problem",
                        "domain": "frontier-mined",
                        "domain_label": "Project Frontier & Dataset-Mined Conjectures",
                        "wave": "Core",
                        "provenance": "frontier-mined",
                        "logical_type": "Type A (ZFC)",
                        "importance_score": 70,
                        "tier": "C",
                        "statement_prose": "Existing statement.",
                        "standing_assumptions": ["Arbitrary topological space"],
                        "origin_authors": ["Topology by Example Frontier"],
                        "source_id": "steen-seebach-2e",
                        "locator": "Existing",
                        "axioms_or_forcing_note": "",
                        "status_notes": "",
                        "lean_name": f"{FRONTIER_NAMESPACE}.ExistingDef",
                        "lean_module": ADMISSIONS_MODULE,
                        "lean_file": "lean/TopologyByExample/OpenProblems/FrontierMined/Admissions.lean",
                        "lean_line": 10,
                    }
                ],
            },
            indent=2,
        ),
        encoding="utf-8",
    )
    lean_path = tmp_path / "FrontierMined" / "Admissions.lean"
    lean_path.parent.mkdir()
    lean_path.write_text(
        "module\n\npublic import TopologyByExample.OpenProblems.Definitions\n\n"
        f"namespace {FRONTIER_NAMESPACE}\n\n"
        "/-- Existing def. -/\ndef ExistingDef : Prop := True\n\n"
        f"end {FRONTIER_NAMESPACE}\n",
        encoding="utf-8",
    )
    sol_dir = tmp_path / "solutions"
    sol_dir.mkdir()

    # Add a 2-hypothesis theorem whose weakening is a candidate sharpening
    base_thm = toy_content.theorems["alpha-implies-beta"]
    toy_content.theorems["alpha-gamma-implies-gamma2"] = replace(
        base_thm,
        id="alpha-gamma-implies-gamma2",
        name="Alpha and not-gamma imply beta",
        hypotheses=(("alpha", True), ("gamma", False)),
        conclusion=("beta", True),
    )

    batch = mine_candidate_batch(
        toy_content,
        sources=("sharpness",),
        use_search=False,
        catalogue_path=cat_path,
        frontier_lean_path=lean_path,
        lean_dir=tmp_path,
    )
    assert batch["format"] == "topology-by-example.open-problem-candidates.v1"
    prompt = format_triage_prompt(batch)
    assert "Open-Problem Candidate Triage Batch" in prompt

    # Test validation failure on mismatched tier/score band
    with pytest.raises(ValueError, match="outside tier C band"):
        admit_triaged_batch(
            {
                "decisions": [
                    {
                        "candidate_id": "CAND-test-1",
                        "decision": "admit",
                        "tier": "C",
                        "importance_score": 95,
                        "logical_type": "Type A (ZFC)",
                        "domain": "frontier-mined",
                        "provenance": "frontier-mined",
                        "title": "Bad tier score",
                        "statement_prose": "Statement?",
                        "lean_name": "BadTierScore",
                        "lean_prop": "True",
                    }
                ]
            },
            catalogue_path=cat_path,
            frontier_lean_path=lean_path,
            lean_dir=tmp_path,
        )

    # Test dry run leaves files untouched
    decisions = {
        "decisions": [
            {"candidate_id": "CAND-easy", "decision": "knocked_out", "reason": "Proved in content/"},
            {
                "candidate_id": "CAND-hard",
                "decision": "admit",
                "tier": "B",
                "importance_score": 78,
                "difficulty": "D2",
                "difficulty_reason": "A concrete construction is available.",
                "literature_search": "Test search.",
                "model_question": "consistent",
                "logical_type": "Type C (Consistency)",
                "domain": "general-ordered-topology",
                "provenance": "frontier-mined",
                "title": "Test hard frontier conjecture",
                "statement_prose": "Does there exist a test space with property P?",
                "standing_assumptions": ["T0 space"],
                "origin_authors": ["Topology by Example Frontier"],
                "source_id": "steen-seebach-2e",
                "locator": "Pilot triage batch",
                "axioms_or_forcing_note": "",
                "status_notes": "Survived initial triage.",
                "lean_name": "TestHardConjecture",
                "lean_prop": "∃ (X : Type) (_ : TopologicalSpace X), True",
                "extra_imports": ["TopologyByExample.Theorems.CustomMod"],
            },
        ]
    }
    invalid = dict(decisions["decisions"][1], model_question="both")
    with pytest.raises(ValueError, match="model_question"):
        admit_triaged_batch([invalid], catalogue_path=cat_path, frontier_lean_path=lean_path,
                            lean_dir=tmp_path, dry_run=True)

    dry = admit_triaged_batch(
        decisions,
        catalogue_path=cat_path,
        frontier_lean_path=lean_path,
        lean_dir=tmp_path,
        dry_run=True,
    )
    assert dry["admitted_count"] == 1
    assert dry["admitted"][0]["id"] == "TBE-OP-0011"
    assert "TestHardConjecture" not in lean_path.read_text(encoding="utf-8")

    # Actual admission updates both files and loads cleanly via open_problems.py
    res = admit_triaged_batch(
        decisions,
        catalogue_path=cat_path,
        frontier_lean_path=lean_path,
        lean_dir=tmp_path,
        dry_run=False,
    )
    assert res["admitted_count"] == 1
    assert res["new_total_problems"] == 2
    assert "TopologyByExample.Theorems.CustomMod" in res["new_imports"]

    updated_lean = lean_path.read_text(encoding="utf-8")
    assert "public import TopologyByExample.Theorems.CustomMod" in updated_lean
    assert "def TestHardConjecture : Prop :=" in updated_lean
    # Exact line number matches!
    lean_line = res["admitted"][0]["lean_line"]
    assert updated_lean.splitlines()[lean_line - 1].startswith("def TestHardConjecture : Prop :=")

    loaded = load_open_problems_catalogue(cat_path, sol_dir)
    assert loaded.by_id["TBE-OP-0011"].lean_module == ADMISSIONS_MODULE
    assert loaded.by_id["TBE-OP-0011"].model_question == "consistent"
    assert loaded.by_id["TBE-OP-0011"].literature_search == "Test search."
    assert loaded.total == 2
    assert "TBE-OP-0011" in loaded.by_id
    assert loaded.by_id["TBE-OP-0011"].tier == "B"
    assert loaded.by_id["TBE-OP-0011"].importance_score == 78
    assert loaded.by_id["TBE-OP-0011"].points == 30

    # A later admission must preserve edits to an earlier statement.
    edited = updated_lean.replace("TopologicalSpace X), True", "TopologicalSpace X), (True)")
    assert edited != updated_lean
    lean_path.write_text(edited, encoding="utf-8")
    # Re-admitting the same lean_name is rejected
    with pytest.raises(ValueError, match="already exists"):
        admit_triaged_batch(
            decisions,
            catalogue_path=cat_path,
            frontier_lean_path=lean_path,
            lean_dir=tmp_path,
        )

    # Admitting a follow-up problem validates and persists follow_up_to
    fu_bad = {
        "decisions": [
            {
                **decisions["decisions"][1],
                "candidate_id": "CAND-fu-bad",
                "lean_name": "FollowUpBadParent",
                "follow_up_to": "TBE-OP-9999",
            }
        ]
    }
    with pytest.raises(ValueError, match="follow_up_to 'TBE-OP-9999' not found"):
        admit_triaged_batch(
            fu_bad,
            catalogue_path=cat_path,
            frontier_lean_path=lean_path,
            lean_dir=tmp_path,
        )

    fu_ok = {
        "decisions": [
            {
                **decisions["decisions"][1],
                "candidate_id": "CAND-fu-ok",
                "lean_name": "FollowUpGoodParent",
                "follow_up_to": "TBE-OP-0010",
            }
        ]
    }
    del fu_ok["decisions"][0]["importance_score"]  # Tier alone suffices.
    fu_res = admit_triaged_batch(
        fu_ok,
        catalogue_path=cat_path,
        frontier_lean_path=lean_path,
        lean_dir=tmp_path,
    )
    assert fu_res["admitted_count"] == 1
    assert edited.split(f"end {FRONTIER_NAMESPACE}")[0] in lean_path.read_text()
    loaded_fu = load_open_problems_catalogue(cat_path, sol_dir)
    fu_id = fu_res["admitted"][0]["id"]
    assert loaded_fu.by_id[fu_id].follow_up_to == "TBE-OP-0010"
    assert [e.id for e in loaded_fu.follow_ups("TBE-OP-0010")] == [fu_id]


def test_frontier_skips_canonical_partial_profile_witnesses(real_content, _bg_expand_heavy) -> None:
    """Frontier mining must skip tuples already witnessed by a canonical space with a partial profile."""
    if _bg_expand_heavy is not None:
        ok, err = _bg_expand_heavy["frontier"]
        if not ok:
            raise AssertionError(err)
        return
    _run_frontier_skips_partial(real_content)


def test_monograph_rows_helpers_and_ambient_inclusion(tmp_path: Path, real_content, _bg_expand_heavy) -> None:
    """Verify math-preserving lowercasing, quantified conjunct parenthesization, and idempotent coverage."""
    if _bg_expand_heavy is not None:
        ok, err = _bg_expand_heavy["monograph"]
        if not ok:
            raise AssertionError(err)
        return
    _run_monograph_rows(tmp_path, real_content)
