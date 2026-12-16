"""Dependency direction and incremental-build diagnostics."""

from pathlib import Path

import pytest

from topology_by_example.lean_dependencies import PROBLEMS, closure, graph, imports, rank


def test_header_imports():
    text = """
    /- import TopologyByExample.Ignore /- nested -/ -/
    module
    public import TopologyByExample.A
    import all TopologyByExample.B -- import TopologyByExample.C
    import Mathlib.Order.Basic
    public meta import TopologyByExample.D
    namespace Example
    """
    assert list(imports(text)) == ["TopologyByExample.A", "TopologyByExample.B", "TopologyByExample.D"]


def test_diamond_counts_one_rebuild_per_change():
    edges = {"A": set(), "B": {"A"}, "C": {"A"}, "D": {"B", "C"}}
    changes = [{"A", "B"}, {"B", "C"}]
    assert sorted(rank(edges, changes)) == [
        (0, "D", 0, 2, 0, 2),
        (2, "B", 2, 2, 1, 1),
        (2, "C", 1, 2, 1, 1),
        (3, "A", 1, 1, 3, 0),
    ]


@pytest.mark.integration
def test_main_library_does_not_import_problem_statements_or_solutions():
    edges = graph(Path(__file__).resolve().parents[1] / "lean")
    assert PROBLEMS in edges and edges["TopologyByExample"]
    # The optional monograph corollaries consume both the study and the solutions.
    studies = "TopologyByExample.StudyCertificates"
    default = closure(edges, ["TopologyByExample", *(m for m in edges if m.startswith(PROBLEMS + ".")), PROBLEMS])
    assert studies in edges
    assert not any(m.startswith((studies, "TopologyByExample.Generated.SliceCheckSparse"))
                   or m.endswith((".StudyClassification", ".AllWitnessRows", ".CandidateTable"))
                   for m in default)
    violations = [
        (module, dep)
        for module, deps in edges.items()
        if module != studies and not module.startswith(studies + ".")
        if module != PROBLEMS and not module.startswith(PROBLEMS + ".")
        for dep in deps if dep == PROBLEMS or dep.startswith(PROBLEMS + ".")
    ]
    assert not violations, "Move reusable mathematics into the library before importing it"


def test_check_no_wip_imports_catches_non_wip_only(tmp_path):
    import sys

    tools_dir = str(Path(__file__).resolve().parents[1] / "tools")
    if tools_dir not in sys.path:
        sys.path.insert(0, tools_dir)
    from check_no_wip_imports import find_wip_import_violations

    (tmp_path / "TopologyByExample" / "Wip").mkdir(parents=True)
    (tmp_path / "TopologyByExample" / "Theorems").mkdir(parents=True)
    (tmp_path / "TopologyByExample" / "Wip" / "A.lean").write_text("module\n")
    (tmp_path / "TopologyByExample" / "Wip" / "B.lean").write_text(
        "module\nimport TopologyByExample.Wip.A\n"
    )
    (tmp_path / "TopologyByExample" / "Theorems" / "Good.lean").write_text(
        "module\nimport Mathlib.Topology.Basic\n"
    )
    (tmp_path / "TopologyByExample" / "Theorems" / "Bad.lean").write_text(
        "module\npublic import TopologyByExample.Wip.A\n"
    )
    assert find_wip_import_violations(tmp_path) == [
        ("TopologyByExample/Theorems/Bad.lean", "TopologyByExample.Wip.A")
    ]


@pytest.mark.integration
def test_non_wip_modules_never_import_wip():
    import sys

    tools_dir = str(Path(__file__).resolve().parents[1] / "tools")
    if tools_dir not in sys.path:
        sys.path.insert(0, tools_dir)
    from check_no_wip_imports import find_wip_import_violations

    violations = find_wip_import_violations(Path(__file__).resolve().parents[1] / "lean")
    assert not violations, (
        "Non-Wip modules must never import TopologyByExample.Wip: "
        + ", ".join(f"{p} -> {imp}" for p, imp in violations[:10])
    )
