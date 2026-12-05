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


@pytest.mark.integration
def test_condition_polarity_is_not_lost_in_shared_origin():
    from copy import copy
    from dataclasses import replace
    from topology_by_example.content import load_content

    content = copy(load_content())
    content.conditions = dict(content.conditions)
    condition = content.conditions["nonempty"]
    content.conditions["nonempty"] = replace(
        condition, implied_by=(("t0", True), ("t0", False))
    )
    data = dict(
        variables=["t0", "?nonempty"],
        clauses=[[-1, 2], [1, 2]],
        origins=["condition:nonempty:t0"] * 2,
    )
    rendered = module.render_topology(content, data)
    assert "theorem rule0 (X : Type u) [TopologicalSpace X] : ((T0Space X))" in rendered
    assert (
        "theorem rule1 (X : Type u) [TopologicalSpace X] : (¬(T0Space X))" in rendered
    )


def test_large_unconstrained_projection_has_an_explicit_bound():
    with pytest.raises(ValueError, match='candidate limit exceeded'):
        module.build_certificate([f'p{i}' for i in range(28)], list(range(28)), [], [], candidate_limit=8)


def test_structured_candidate_render_keeps_expected_default_bytes(monkeypatch):
    import hashlib

    monkeypatch.setattr(module, "hand_written_modules", lambda: ["Synthetic.A", "Synthetic.B"])
    monkeypatch.setattr(module, "render_topology", lambda *_: "theorem synthetic : True := True.intro\n")
    data = module.build_certificate(["a", "hidden"], [0], [[1, 2]], ["rule"])
    # Exact output after documenting definitions and matching package lint policy.
    # The structured and convenience interfaces must still emit identical bytes.
    expected = {False: "651ba8b3cff8c354c9cf7cf097fec23804fd521664685df4c29eb371dce05e18",
                True: "5476953ef46af269b303c939b2d4193a520be4ffc28730fc60f0d3b2d564db48"}
    for topology, digest in expected.items():
        parts = module.render_complete_parts(None, data, topology=topology)
        rendered = module.render_complete(None, data, topology=topology)
        assert parts.render() == rendered
        assert hashlib.sha256(rendered.encode()).hexdigest() == digest


def test_candidate_import_plan_retains_context_and_invalidates_changed_body(monkeypatch):
    from study_import_plan import imports_from_plan, select_import_plan

    modules = ["Synthetic.A"]
    monkeypatch.setattr(module, "hand_written_modules", lambda: list(modules))
    monkeypatch.setattr(module, "render_topology", lambda *_: "theorem synthetic : True := True.intro\n")
    data = module.build_certificate(["a", "hidden"], [0], [[1, 2]], ["rule"])
    parts = module.render_complete_parts(None, data, topology=True)
    plan = select_import_plan(parts.non_import_source, parts.imports, module_prefix="Synthetic.Bundle")
    modules.append("Synthetic.UnrelatedConditionalSpace")
    current = module.render_complete_parts(None, data, topology=True)
    retained = select_import_plan(current.non_import_source, current.imports,
                                 module_prefix="Synthetic.Bundle", previous_plan=plan)
    assert current.non_import_source == parts.non_import_source
    assert current.render() != parts.render()
    assert module.render_complete(None, data, topology=True, imports=imports_from_plan(retained)) == parts.render()
    changed = module.build_certificate(["a", "hidden"], [1], [[1, 2]], ["rule"])
    new_parts = module.render_complete_parts(None, changed, topology=True)
    fresh = select_import_plan(new_parts.non_import_source, new_parts.imports,
                              module_prefix="Synthetic.Bundle", previous_plan=plan)
    assert fresh["body_sha256"] != plan["body_sha256"]
    assert imports_from_plan(fresh) == new_parts.imports


def test_candidate_explicit_import_flags_and_required_framework(monkeypatch):
    from study_import_plan import ImportSpec

    monkeypatch.setattr(module, "hand_written_modules", lambda: ["Synthetic.A"])
    monkeypatch.setattr(module, "render_topology", lambda *_: "")
    data = module.build_certificate(["a"], [0], [[1]], ["rule"])
    imports = [ImportSpec("public meta import", "Synthetic.Provider"),
               ImportSpec("public import", "Mathlib"),
               ImportSpec("import", "TopologyByExample.Crosswalk.AssertDecl"),
               ImportSpec("import all", "TopologyByExample.Slices.Sparse")]
    source = module.render_complete(None, data, topology=True, imports=imports)
    assert "public meta import Synthetic.Provider\npublic import Mathlib\n" in source
    assert "import all TopologyByExample.Slices.Sparse\n" in source
    assert "import Synthetic.A\n" not in source
    with pytest.raises(ValueError, match="missing required imports"):
        module.render_complete(None, data, topology=True, imports=imports[1:2])
    with pytest.raises(ValueError, match="missing required imports"):
        module.render(data, imports=[])
