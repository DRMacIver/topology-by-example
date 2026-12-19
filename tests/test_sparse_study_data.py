"""Check each installed study directly against the catalogue and SAT."""

import re
from pathlib import Path
import pytest
import yaml
from topology_by_example.content import CONTENT_DIR, load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.sparse_studies import candidate_theory, selected_inventory, word
from topology_by_example.study_replay import no_collection, replay


pytestmark = pytest.mark.integration
ROOT = Path(__file__).parents[1]
STUDY = "connectedness-separation-covering"


@pytest.fixture(scope="module")
def sparse_content():
    return load_content(CONTENT_DIR)


def test_selected_witnesses_match_exact_candidate_projection(sparse_content):
    theory = candidate_theory(sparse_content)  # the same for every study: made once
    with no_collection():  # (the replays keep millions of objects: see its docstring)
        for study in sparse_content.slices.values():
            if not study.sparse:
                continue
            table = study.sparse.manifest
            assert not study.lean and table["external_sat"]
            report = replay(sparse_content, study, theory=theory)
            assert report.candidates == set(study.sparse.candidates)
            assert report.unconditional == set(study.sparse.witnesses)
            assert report.conditional.isdisjoint(report.unconditional)
            assert len(report.missing | report.conditional) == table["unresolved_candidate_count"]
            inventory = selected_inventory(table)
            assert [word(row["pattern"]) for row in inventory["rows"]] == sorted(report.unconditional)
    spec = yaml.safe_load((ROOT / "notes/connectedness-separation-study/study.yaml").read_text())
    assert spec["properties"] == list(sparse_content.slices[STUDY].properties)


def test_compact_construction_premises(sparse_content):
    """Check the hypotheses of the four hand-written compact Hausdorff arguments."""
    from pysat.solvers import Solver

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

    # Compatible is an existential conjunction of implications over the study
    # flags r and auxiliary flags a. Check extendability for every projected row.
    body = source.split("∃ a : Fin 24 → Prop,", 1)[1].split("/--", 1)[0]
    body = re.sub(r"--[^\n]*", "", body).strip()

    def literal(term):
        match = re.fullmatch(r"([ar]) (\d+)(?: = (true|false))?", term)
        assert match, term
        kind, index, sign = match.groups()
        i = int(index)
        assert 0 <= i < (28 if kind == "r" else 24)
        return (-1 if sign == "false" else 1) * (i + (1 if kind == "r" else 29))

    with Solver() as solver:
        for clause in body.split("∧"):
            parts = [literal(term) for term in clause.strip().removeprefix("(").removesuffix(")").split(" → ")]
            solver.add_clause([-i for i in parts[:-1]] + [parts[-1]])
        for pattern in study.sparse.candidates.values():
            assert solver.solve(assumptions=[i if b == "1" else -i for i, b in enumerate(pattern, 1)]), pattern

    # The four construction theorems provide ten more profiles. Count them
    # against the current witnesses, independently of inventory order.
    extra = (directory / "CompactExtraProfiles.lean").read_text()
    statements = [extra.split("theorem " + name + " :", 1)[1].split(":=", 1)[0]
                  for name in ("ray_profiles", "cone_profiles", "tree_profiles", "product_profile")]
    words = {int(n) for s in statements for n in re.findall(r"bits (\d+) ∈ realisedRows", s)}
    assert len(words) == 10 and words <= set(study.sparse.candidates)
    assert len(words | set(study.sparse.witnesses)) >= 189
