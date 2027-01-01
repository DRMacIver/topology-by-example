"""Check each installed study directly against the catalogue and SAT."""

import re
from pathlib import Path
import pytest
import yaml
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.sparse_studies import selected_inventory, word
from topology_by_example.study_replay import no_collection, replay


pytestmark = pytest.mark.integration
ROOT = Path(__file__).parents[1]
STUDY = "connectedness-separation-covering"


@pytest.fixture(scope="module")
def sparse_content(real_content):
    return real_content


def _check_sparse_study_replay(
    sparse_content,
    theory,
    study,
    candidates: frozenset[int] | None = None,
    *,
    prefetched: dict | None = None,
    base_catalogue=None,
) -> None:
    table = study.sparse.manifest
    assert not study.lean and table["external_sat"]
    report = replay(
        sparse_content,
        study,
        theory=theory,
        candidates=candidates,
        prefetched=prefetched,
        base_catalogue=base_catalogue,
    )
    assert report.candidates == set(study.sparse.candidates)
    assert report.unconditional == set(study.sparse.witnesses)
    assert report.conditional.isdisjoint(report.unconditional)
    assert len(report.missing | report.conditional) == table["unresolved_candidate_count"]
    inventory = selected_inventory(table)
    assert [word(row["pattern"]) for row in inventory["rows"]] == sorted(report.unconditional)


def test_selected_witnesses_match_exact_candidate_projection(sparse_content, real_candidate_theory):
    import threading

    from topology_by_example.catalogue_recipes import solution_ids
    from topology_by_example.content import _theory_table, prefetch_space_rows
    from topology_by_example.reconstruction import catalogue_rows
    from topology_by_example.sparse_studies import (
        candidate_projector,
        enumerate_candidates_batch,
        load_witnesses_config,
        prefetch_recipes,
    )

    theory = real_candidate_theory  # the same for every study: made once
    sparse_studies = [st for st in sparse_content.slices.values() if st.sparse]

    # Overlap Rust SAT candidate projections (which release the GIL) with space-row prefetch
    # and solution-catalogue construction, then run ONE shared multi-threaded Rust recipe batch
    # across all 10 sparse studies (sharing every subexpression and avoiding 4x fork duplication).
    cand_box: dict[str, frozenset[int]] = {}
    cand_err: list[BaseException] = []
    cand_proj = candidate_projector(theory)

    def _run_cands() -> None:
        try:
            raw = enumerate_candidates_batch(
                sparse_content, sparse_studies, theory=theory, projector=cand_proj
            )
            for sid, pats in raw.items():
                cand_box[sid] = frozenset(map(word, pats))
        except BaseException as exc:  # noqa: BLE001
            cand_err.append(exc)

    cand_thread = threading.Thread(target=_run_cands, name="sparse-cands")
    cand_thread.start()
    try:
        prefetch_space_rows(sparse_content, sparse_content.spaces)
        _theory_table(sparse_content, True)
        base_cat = catalogue_rows(sparse_content)
        all_recipes: list[tuple[str, tuple[str, ...]]] = []
        for st in sparse_studies:
            cfg = load_witnesses_config(st.sparse.witnesses_path, st.properties)
            for w in cfg["witnesses"]:
                if not solution_ids(w["recipe"]):
                    all_recipes.append((w["recipe"], ()))
            for entry in st.sparse.conditional_recipes:
                all_recipes.append((entry.recipe, entry.axioms))
    finally:
        cand_thread.join()
    if cand_err:
        raise cand_err[0]

    with no_collection():  # (the replays keep millions of objects: see its docstring)
        shared_checked = prefetch_recipes(sparse_content, all_recipes)
        for study in sparse_studies:
            _check_sparse_study_replay(
                sparse_content,
                theory,
                study,
                cand_box.get(study.id),
                prefetched=shared_checked,
                base_catalogue=base_cat,
            )
    spec = yaml.safe_load((ROOT / "notes/connectedness-separation-study/study.yaml").read_text())
    assert spec["properties"] == list(sparse_content.slices[STUDY].properties)


def test_domain_quasi_polish_extension(sparse_content):
    """Every old profile extends in ZFC. Each exception has both conditional proofs."""
    from collections import Counter

    from topology_by_example.sparse_studies import conditional_refutations, conditional_witnesses

    study = sparse_content.slices["non-hausdorff-domain-theory"]
    spec = yaml.safe_load((ROOT / "notes/non-hausdorff-domain-study/study.yaml").read_text())
    assert spec["properties"] == list(study.properties)
    assert list(study.properties[23:]) == [
        "quasi-metrizable", "completely-quasi-metrizable",
        "convergently-strongly-choquet", "quasi-polish",
    ]
    assert all(not sparse_content.properties[p].counted for p in study.properties[23:])
    zfc = study.sparse.witnesses.keys()
    original = (1 << 23) - 1
    extensions = Counter(r & original for r in study.sparse.candidates)
    assert len(extensions) == 1494
    assert extensions.keys() == {r & original for r in zfc}
    assert Counter(extensions.values()) == {1: 1113, 2: 298, 3: 68, 4: 15}
    assert Counter(r >> 23 for r in zfc) == {
        word("0000"): 885, word("1000"): 756, word("0010"): 174,
        word("1110"): 56, word("1111"): 98,
    }

    exceptions = set(study.sparse.candidates) - zfc
    realised = conditional_witnesses(sparse_content, study)
    excluded = conditional_refutations(sparse_content, study)
    assert len(exceptions) == 4
    assert exceptions == realised.keys() == excluded.keys()
    for row in exceptions:
        assert any(w.requires == ("exists-luzin-set",) for w in realised[row])
        assert any(r.axioms == ("martins-axiom-aleph-one",) for r in excluded[row])


def test_domain_extension_implications(sparse_content):
    """The guide's sixteen implications suffice, and omitting any line changes the answer."""
    study = sparse_content.slices["non-hausdorff-domain-theory"]
    guide = (ROOT / "notes/non-hausdorff-domain-study/quasi-polish.md").read_text()
    table = guide.split("Extra profiles if omitted |", 1)[1].split("\n\n", 1)[0]
    proofs, extra = [], []
    for line in table.splitlines():
        links = re.findall(r"\(\.\./\.\./content/theorems/([a-z0-9-]+)\.md\)", line)
        if not links:
            continue
        proof = [sparse_content.theorems[k] for k in links]
        for th in proof:
            assert th.kind == "implication" and th.status == "lean" and th.conclusion
            assert not th.axioms and not th.conditions
        proofs.append(proof)
        extra.append(int(line.split("|")[-2]))
    assert len(proofs) == 16 and min(extra) > 0

    def excludes(proof, given, forbidden):
        # Each line may use auxiliary properties, independently of the other lines.
        known = given.copy()
        for th in proof:
            if known.issuperset(th.hypotheses):
                if th.conclusion in forbidden:
                    return True
                known.add(th.conclusion)
        return False

    old = {r & ((1 << 23) - 1) for r in study.sparse.witnesses}
    tails = [word(s) << 23 for s in ("0000", "1000", "0010", "1110", "1111")]
    assert len(old) * len(tails) == 7470
    survivors, sole_failures = set(), [0] * len(proofs)
    for row in (prefix | tail for prefix in old for tail in tails):
        given = {(p, bool(row >> i & 1)) for i, p in enumerate(study.properties)}
        given.update((p, True) for p in study.ambient)
        forbidden = {(p, not v) for p, v in given}
        failures = [i for i, proof in enumerate(proofs) if excludes(proof, given, forbidden)]
        if not failures:
            survivors.add(row)
        elif len(failures) == 1:
            sole_failures[failures[0]] += 1
    assert survivors == set(study.sparse.candidates)
    assert sole_failures == extra


def test_compact_construction_premises(sparse_content):
    """Check the hypotheses of the four hand-written compact Hausdorff arguments."""
    from topology_by_example.compact_profiles import construction_words
    from topology_by_example.profile_dag import _collect_study_witness_bits

    study = sparse_content.slices["compact-hausdorff"]
    directory = LEAN_DIR / "TopologyByExample/StudyCertificates"
    source = (directory / "CompactLaws.lean").read_text()
    flags = source.split("def studyProperty", 1)[1].split("![", 1)[1].split("]", 1)[0]

    def normal(s):
        return "".join(s.replace("TopologyByExample.", "").replace("TopologicalSpace.", "")
                       .replace("Cardinal.continuum", "𝔠").split())

    assert normal(flags) == normal(",".join(sparse_content.properties[p].lean for p in study.properties))
    partners = re.findall(r"^  \| \.\w+ => (\d+)$", source, re.M)
    assert len(partners) == 12
    assert set(map(int, partners)) <= set(study.sparse.witnesses)

    with pytest.raises(ValueError, match="partners"):
        construction_words(study.sparse.candidates, set())
    with pytest.raises(ValueError, match="violates Compatible"):
        construction_words({1: "1" + "0" * 27}, set(study.sparse.witnesses))

    # The four construction theorems provide ten more profiles. Count them
    # against the current witnesses, independently of inventory order.
    extra = (directory / "CompactExtraProfiles.lean").read_text()
    statements = [extra.split("theorem " + name + " :", 1)[1].split(":=", 1)[0]
                  for name in ("ray_profiles", "cone_profiles", "tree_profiles", "product_profile")]
    words = {int(n) for s in statements for n in re.findall(r"bits (\d+) ∈ realisedRows", s)}
    assert len(words) == 10 and words <= set(study.sparse.candidates)
    assert construction_words(study.sparse.candidates, set(study.sparse.witnesses)) == words
    zfc, guarded = _collect_study_witness_bits(sparse_content, study.properties, study.ambient)
    assert zfc == words | set(study.sparse.witnesses)
    assert {12364, 1060940, 134230092} <= set(study.sparse.witnesses)
    assert len(zfc) >= 192 and zfc.isdisjoint(guarded)


def test_homeomorphism_questions_are_minimal_and_cover_the_gap(sparse_content):
    """Every unanswered profile has a necessary subproblem with all deletions witnessed."""
    import json
    from types import SimpleNamespace

    from topology_by_example.open_problems import read_catalogue_json
    from topology_by_example.reconstruction import catalogue_rows
    from topology_by_example.slices import slice_problems
    from topology_by_example.sparse_studies import check_solution, check_witness, solution_catalogue

    study = sparse_content.slices["homeomorphism-groups"]
    sp = study.sparse
    assert tuple(study.ambient) == ("t0",)
    assert not (sp.allow_unresolved or study.in_progress)
    records = json.loads((ROOT / "notes/homeomorphism-groups-study/obstructions.json").read_text())
    followups = json.loads((ROOT / "notes/homeomorphism-groups-study/refinements.json").read_text())
    questions = set(slice_problems(sparse_content, study))
    catalogue = read_catalogue_json(ROOT / "notes/open-problems-survey/catalogue.json")
    problems = {p["id"]: p for p in catalogue["problems"]}
    ids = [q["id"] for q in records + followups if "id" in q]
    assert len(set(ids)) == len(ids)
    assert all("id" in q for q in records)
    smaller = [d for q in records + followups for d in q["deletions"] if isinstance(d, dict)]
    batch = solution_catalogue(sparse_content, smaller)
    rows, settled = batch.catalogue if batch else catalogue_rows(sparse_content)

    def matching(literals):
        mask = sum(1 << study.properties.index(p) for p, _ in literals)
        value = sum(1 << study.properties.index(p) for p, v in literals if v)
        return {r for r in sp.candidates if r & mask == value}

    # Follow-up questions share a single study page. Those in the catalogue have individual bounties.
    # Check their minimality and coverage against the same verified examples.
    covered = set()

    def check_combination(q, page):
        pattern = q["pattern"]
        assert len(pattern) == len(study.properties) and set(pattern) <= set("01?")
        signed = tuple((p, b == "1") for p, b in zip(study.properties, pattern) if b != "?")
        questions.remove((page, signed))
        hit = matching(signed)
        assert hit and hit.isdisjoint(sp.witnesses), (page, pattern)
        # A witness for a subproblem can leave the full profiles undecided.
        # Replay its signed conditions without counting it as a full witness.
        if q.get("id") in settled:
            check_solution(sparse_content, q["id"], [p for p, _ in signed],
                           pattern.replace("?", ""), study.ambient, catalogue=(rows, settled))
        covered.update(hit)
        assert len(signed) == len(q["deletions"])
        for i, example in enumerate(q["deletions"]):
            rest = signed[:i] + signed[i + 1:]
            if isinstance(example, str):
                assert word(example) in sp.witnesses and word(example) in matching(rest), (page, i)
            else:
                sub = SimpleNamespace(ambient=study.ambient, properties=[p for p, _ in rest])
                check_witness(sparse_content, sub, {
                    "recipe": example["recipe"],
                    "pattern": "".join("1" if v else "0" for _, v in rest),
                }, catalogue=batch)
        return signed

    for q in records:
        pid = q["id"]
        assert pid in problems
        signed = check_combination(q, q["page"])
        # This equivalence, explained in the study note, may change the space.
        if pid == "TBE-OP-5793":
            assert dict(signed) == {"strongly-locally-homogeneous": False,
                                    "countable-dense-homogeneous": True,
                                    "compact": True, "metrizable": True}
        else:
            assert set(rows[pid]) == {("t0", True), *signed}
        if pid not in {"TBE-OP-5110", "TBE-OP-5793"}:
            assert problems[pid]["bounty"] >= 10

    for q in followups:
        signed = check_combination(q, "homeomorphism-groups-after-punctures")
        row = {("t0", True), *signed}
        if pid := q.get("id"):
            assert problems[pid]["bounty"] > 0
            assert set(rows[pid]) == row
        else:
            # A question of the catalogue must be listed with its identifier, so that it is checked above.
            assert [pid for pid, r in rows.items() if set(r) == row] == [], q["pattern"]

    assert not questions
    assert covered == sp.candidates.keys() - sp.witnesses.keys()


def test_other_properties_conditional_chains(sparse_content):
    """Count each profile once even when several assumptions give a witness."""
    from topology_by_example.sparse_studies import conditional_refutations, conditional_witnesses
    from topology_by_example.slices import slice_chains

    study = sparse_content.slices["other-properties"]
    clauses = slice_chains(sparse_content, study)
    assert len(clauses) == 2
    assert all(set(c.axioms) == {"martins-axiom-aleph-one"} for c in clauses)
    excluded = conditional_refutations(sparse_content, study)
    # PFA makes countably compact, completely normal spaces ω-bounded.
    # This excludes 60 further profiles through this secondary property.
    assert len(excluded) == 296
    assert any(
        r.axioms == ("pfa",) and r.theorem == "pfa-countably-compact-completely-normal-implies-omega-bounded"
        for reasons in excluded.values()
        for r in reasons
    )
    assert not excluded.keys() & study.sparse.witnesses.keys()
    assert len(excluded.keys() & conditional_witnesses(sparse_content, study).keys()) >= 113
