"""Independent checks of projection enumeration and certificate leaf semantics."""

from itertools import product
import importlib.util
from pathlib import Path
import random

import pytest

spec = importlib.util.spec_from_file_location(
    "study_certificate", Path(__file__).parents[1] / "tools/study_certificate.py"
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def check_tree(data, node, assignments):
    kind, index, *children = node
    if kind == "accept":
        row = data["patterns"][index]
        assert all(
            assignments.get(v) == (bit == "1")
            for v, bit in zip(data["coordinates"], row)
        )
    elif kind == "reject":
        assert all(
            abs(l) - 1 in assignments and assignments[abs(l) - 1] != (l > 0)
            for l in data["clauses"][index]
        )
    else:
        assert kind == "split"
        for value, child in zip((False, True), children):
            check_tree(data, child, {**assignments, index: value})


def test_random_projected_certificates():
    rng = random.Random(8417)
    for _ in range(80):
        n = rng.randrange(1, 7)
        coordinates = rng.sample(range(n), rng.randrange(1, n + 1))
        clauses = [
            [
                rng.choice((-1, 1)) * rng.randrange(1, n + 1)
                for _ in range(rng.randrange(0, 4))
            ]
            for _ in range(rng.randrange(0, 10))
        ]
        data = module.build_certificate(
            list(range(n)), coordinates, clauses, list(range(len(clauses)))
        )
        expected = set()
        for row in product((False, True), repeat=n):
            if all(any(row[abs(l) - 1] == (l > 0) for l in cl) for cl in clauses):
                expected.add("".join("1" if row[v] else "0" for v in coordinates))
        assert data["patterns"] == sorted(expected)
        check_tree(data, data["certificate"], {})


def test_invalid_inputs_and_budget():
    with pytest.raises(ValueError, match="distinct"):
        module.build_certificate(["a"], [0, 0], [], [])
    with pytest.raises(ValueError, match="out of range"):
        module.build_certificate(["a"], [0], [[2]], ["bad"])
    with pytest.raises(ValueError, match="node limit"):
        module.build_certificate(["a"], [0], [], [], node_limit=1)


def test_render_has_no_external_table_dependency():
    data = module.build_certificate(["a", "hidden"], [0], [[1, 2]], ["rule"])
    source = module.render(data)
    assert "namespace SparseStudyCertificate" in source
    assert "Certificate.covers" in source
    assert "decide +kernel" in source
    assert "Prototype" not in source
