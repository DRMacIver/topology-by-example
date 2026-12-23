"""The outcomes of the candidate theorems in ``notes/baire`` follow from ``content/``."""

from collections import Counter

import pytest
import yaml
from pysat.solvers import Glucose4

from topology_by_example import REPO_ROOT
from topology_by_example.content import load_content, space_row

pytestmark = pytest.mark.integration

CANDIDATES = yaml.safe_load((REPO_ROOT / "notes/baire/candidates.yaml").read_text())
SPLITS = {
    "countable-dense-homogeneous": ("ch", "fitzpatrick-zhou-cdh-non-polish-metric", ("~ch",)),
    "locally-path-connected": (
        "martins-axiom-sigma-centred", "cofinite-rows-omega-one", ("interval-aleph-one-closed-partition", "~ch")),
}


def test_baire_candidates():
    c = load_content()
    number = {p: i + 1 for i, p in enumerate(sorted(c.properties))}

    def implied(hypotheses, axioms):
        """Whether the implications under the given axioms derive the Baire property."""
        clauses = [
            [-number[p] if v else number[p] for p, v in t.hypotheses]
            + [number[t.conclusion[0]] if t.conclusion[1] else -number[t.conclusion[0]]]
            for t in c.theorems.values()
            if t.kind == "implication" and t.status == "lean" and t.conclusion and not t.conditions
            and set(map(str, t.axioms)) <= axioms
        ]
        with Glucose4(bootstrap_with=clauses) as solver:
            return not solver.solve(assumptions=[number[p] for p in hypotheses] + [-number["baire"]])

    def refutes(space, hypotheses, axioms=()):
        row = space_row(c, space, axioms=axioms)
        return row.values.get("baire") is False and all(row.values.get(p) is True for p in hypotheses)

    counts = Counter()
    for candidate in CANDIDATES:
        hypotheses, outcome = candidate["hypotheses"], candidate["outcome"]
        if outcome == "proved":
            assert implied(hypotheses, set()), hypotheses
        elif outcome == "dependent":
            axiom, space, axioms = next(v for p, v in SPLITS.items() if p in hypotheses)
            assert implied(hypotheses, {axiom}), hypotheses
            assert refutes(space, hypotheses, axioms), hypotheses
        else:
            assert refutes(outcome, hypotheses), hypotheses
        counts[outcome if outcome in ("proved", "dependent") else "false"] += 1
    assert counts == {"false": 79, "proved": 4, "dependent": 2}
