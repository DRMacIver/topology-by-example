"""Classification of upper-set topologies on countable chains (notes/countable-chains/).

The classification extends to every property except the countability
of the topology. Check all coordinates, including the outstanding signs.
"""

import csv
from pathlib import Path

import pytest

from topology_by_example.content import space_row
from topology_by_example.frontier import Theory

BASE = ("hereditarily-connected", "t0", "alexandrov", "countable")
CUTS = "countably-many-open-sets"
FRONTIER = Path(__file__).parents[1] / "notes/countable-chains/cut-gaps.csv"


@pytest.mark.integration
def test_countable_chain_profiles_are_realised(real_content):
    properties = list(real_content.properties)
    examples = {}
    for sid in real_content.spaces:
        row = space_row(real_content, sid)
        if all(row.get(p) is True for p in BASE) and all(row.get(p) is not None for p in properties):
            examples[sid] = frozenset(p for p in properties if row.get(p))
    realised = set(examples.values())

    # Enumerate the full assignments that the theorems allow, forbidding each one found. The
    # continuum hypothesis is assumed so that the conditional theorems form one theory. The limit
    # keeps a missing theorem from starting a long enumeration.
    theory = Theory(real_content, assume=("ch",))
    active = max(theory.var.values()) + 1
    assumptions = [active, *(theory.var[p] for p in BASE)]
    allowed = set()
    while len(allowed) < 1000 and theory.solver.solve(assumptions):
        model = set(theory.solver.get_model())
        allowed.add(frozenset(p for p in properties if theory.var[p] in model))
        theory.solver.add_clause(
            [-active, *(-v if v in model else v for v in map(theory.var.get, properties))])

    assert len(allowed) < 1000
    assert realised <= allowed
    classified = {row - {CUTS} for row in allowed}
    assert len(classified) == 85
    assert classified == {row - {CUTS} for row in realised}

    # Every unaccounted-for profile must be an explicit change of one
    # sign on a fully known example. Resolving such a case shrinks this list.
    with FRONTIER.open(newline="") as f:
        gaps = set()
        for entry in csv.DictReader(f):
            row = examples[entry["match_all_other_properties_of"]]
            assert entry[CUTS] == "false" and CUTS in row
            gaps.add(row - {CUTS})
    assert allowed - realised == gaps
