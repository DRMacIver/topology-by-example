"""The classification of the countable linear orders with their upper sets as open sets is complete
(notes/countable-chains/README.md): the theorems leave exactly the profiles of the recorded spaces."""

import pytest

from topology_by_example.content import space_row
from topology_by_example.frontier import Theory

BASE = ("hereditarily-connected", "t0", "alexandrov", "countable")


@pytest.mark.integration
def test_countable_chain_profiles_are_realised(real_content):
    properties = list(real_content.properties)
    rows = (space_row(real_content, sid) for sid in real_content.spaces)
    realised = {tuple(p for p in properties if row.get(p)) for row in rows
                if all(row.get(p) is True for p in BASE)
                and all(row.get(p) is not None for p in properties)}

    # Enumerate the full assignments that the theorems allow, forbidding each one found. The
    # continuum hypothesis is assumed so that the conditional theorems form one theory. The limit
    # keeps a missing theorem from starting a long enumeration.
    theory = Theory(real_content, assume=("ch",))
    active = max(theory.var.values()) + 1
    assumptions = [active, *(theory.var[p] for p in BASE)]
    allowed = set()
    while len(allowed) < 1000 and theory.solver.solve(assumptions):
        model = set(theory.solver.get_model())
        allowed.add(tuple(p for p in properties if theory.var[p] in model))
        theory.solver.add_clause(
            [-active, *(-v if v in model else v for v in map(theory.var.get, properties))])

    unrealised = sorted(allowed - realised, key=len)
    assert not unrealised, f"{len(unrealised)} profiles have no space, for example {unrealised[0]}"
    assert realised == allowed
    assert len(allowed) == 85
