"""Fresh elaboration must reject semantic drift in otherwise unchanged proofs."""

from copy import deepcopy
from dataclasses import replace
import importlib.util
import os
from pathlib import Path
import shutil
import subprocess

import pytest

from topology_by_example.content import Condition, Content, Property, Space
from topology_by_example.mathlib_crosswalk import LEAN_DIR


spec = importlib.util.spec_from_file_location(
    "study_interface_check", Path(__file__).parents[1] / "tools/study_interface_check.py"
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def _content(expressions=("P X", "Q X", "R X", "Hidden X")):
    content = Content(Path("/synthetic"))
    for i, expression in enumerate(expressions):
        pid = f"p{i}"
        content.properties[pid] = Property(pid, pid, (), {}, expression, "", content.root)
    content.spaces["seed"] = Space(
        "seed", "seed", (), {}, None, (), (), {"type": "InterfaceFixture.Carrier"}, "", content.root
    )
    return content


def _manifest(properties=None, patterns=None, witnesses=None):
    properties = ["p0", "p1", "p2"] if properties is None else properties
    patterns = ["001", "110"] if patterns is None else patterns
    witnesses = ([{"pattern": "110", "recipe": "seed", "proof_index": 1},
                  {"pattern": "001", "recipe": "seed", "proof_index": 0}]
                 if witnesses is None else witnesses)
    prefix = "InterfaceFixture.Bundle"
    return {
        "module_prefix": prefix,
        "properties": properties,
        "candidate_patterns": patterns,
        "witnesses": witnesses,
        "candidate_count": len(patterns),
        "witness_count": len(witnesses),
        "unresolved_candidate_count": len(patterns) - len(witnesses),
        "declarations": {
            "row": prefix + ".Witnesses.studyRow",
            "realised": prefix + ".Witnesses.realisedRows",
            "candidates": prefix + ".Candidates.candidates",
            "witness_rows": prefix + ".Witnesses.witnessRows",
            "classify": prefix + ".Classification.classify",
        },
        "lean": {
            "module": prefix + ".StudyClassification",
            "correctness": prefix + ".Classification.classify_correct",
            "coverage": prefix + ".Classification.topology_cover",
            "bounds": prefix + ".Classification.bounds",
        },
    }


def test_guard_covers_hidden_conditions_signed_witnesses_and_interfaces(monkeypatch):
    content = _content()
    content.conditions["hidden-condition"] = Condition(
        "hidden-condition", None, "Nonempty X", (("p0", True),)
    )
    monkeypatch.setattr(module, "hand_written_modules", lambda: ["Catalogue.Old", "Catalogue.New"])
    before = deepcopy(content)
    source = module.render(content, _manifest())
    assert source.index("import InterfaceFixture.Bundle.StudyClassification") < source.index("import Catalogue.New")
    assert "@InterfaceFixture.Bundle.Candidates.proposition X t ⟨3, by decide⟩ = (Hidden X) := rfl" in source
    assert "@InterfaceFixture.Bundle.Candidates.proposition X t ⟨4, by decide⟩ = (Nonempty X) := rfl" in source
    assert "projection ⟨2, by decide⟩ = (⟨2, by decide⟩ : Fin 5) := rfl" in source
    assert "(P InterfaceFixture.Carrier) ∧ (Q InterfaceFixture.Carrier) ∧ (¬(R InterfaceFixture.Carrier))" in source
    assert "Witnesses.witness1" in source and "Witnesses.existsRow0" in source
    assert "studyRow (InterfaceFixture.Carrier) = (fun i : Fin 3 ↦ (3 : Nat).testBit i.val) := InterfaceFixture.Bundle.Witnesses.realises1" in source
    assert "Witnesses.witnessRows ⟨1, by decide⟩ = (fun i : Fin 3 ↦ (4 : Nat).testBit i.val) := rfl" in source
    assert "Classification.cover r hr" in source
    assert "Classification.classify_correct r" in source
    assert "Candidates.topology_coverage X" in source
    assert "assert_standard_axioms bounds" in source
    assert "decide +kernel" not in source and "simp" not in source and "infer_instance" not in source
    assert content == before and content._induced is None
    assert source == module.render(content, _manifest())


@pytest.mark.parametrize("change, message", [
    (lambda m: m.update(properties=["p0", "p0", "p2"]), "distinct"),
    (lambda m: m.update(properties=["p0", "unknown", "p2"]), "unknown study property"),
    (lambda m: m["witnesses"][0].update(proof_index=0), "permutation"),
    (lambda m: m["witnesses"].reverse(), "word order"),
    (lambda m: m.update(witness_count=3), "witness_count"),
    (lambda m: m["candidate_patterns"].reverse(), "sorted"),
    (lambda m: m["declarations"].update(row="Forged.row"), "declaration interface"),
    (lambda m: m.update(module_prefix="Bad\nimport Evil"), "module_prefix"),
])
def test_malformed_interfaces_fail_closed(change, message):
    manifest = _manifest()
    change(manifest)
    with pytest.raises(ValueError, match=message):
        module.render(_content(), manifest, current_imports=[])


def test_invalid_and_conditional_recipes_cannot_be_attested():
    content, manifest = _content(), _manifest()
    manifest["witnesses"][0]["recipe"] = "missing"
    with pytest.raises(ValueError, match="unknown space"):
        module.render(content, manifest, current_imports=[])
    manifest["witnesses"][0]["recipe"] = "seed"
    content.spaces["seed"] = replace(content.spaces["seed"], requires=("unproved-axiom",))
    with pytest.raises(ValueError, match="conditional seed"):
        module.render(content, manifest, current_imports=[])
    with pytest.raises(ValueError, match="current_imports"):
        module.render(content, manifest, current_imports=["import Arbitrary"])


def _exported_fixture(source):
    """Use the same module/export boundary as a real retained bundle."""
    lines = source.splitlines()
    imports = [i for i, line in enumerate(lines) if line.startswith("import ")]
    for i in imports:
        lines[i] = "public " + lines[i]
    lines.insert(imports[-1] + 1, "@[expose] public section")
    lines.insert(imports[0], "module")
    return "\n".join(lines) + "\n"


def _fixture_sources():
    """A tiny real retained bundle, with one quoted instance-backed witness."""
    from study_certificate_bundle import render_classification
    from study_witness_certificate import counting_declarations

    prefix = "InterfaceFixture.Bundle"
    base = """import Mathlib
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.SparseDecision
namespace InterfaceFixture
def Carrier := Bool
instance : TopologicalSpace Carrier := ⊥
instance : DiscreteTopology Carrier := ⟨rfl⟩
end InterfaceFixture
notation "fixturePred" => DiscreteTopology
"""
    candidates = f"""import InterfaceFixture.Base
namespace {prefix}.Candidates
universe u
def proposition (X : Type u) [TopologicalSpace X] (_i : Fin 1) : Prop := fixturePred X
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Fin 1 → Bool :=
  fun i ↦ @decide (proposition X i) (Classical.propDecidable _)
def projection (_i : Fin 1) : Fin 1 := 0
def rowValue (i : Fin 2) : Nat := if i.val < 1 then 0 else 1
def candidates (i : Fin 2) (j : Fin 1) : Bool := (rowValue i).testBit j.val
theorem topology_coverage (X : Type u) [TopologicalSpace X] :
    ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j := by
  classical
  by_cases h : fixturePred X
  · exact ⟨1, by funext i; fin_cases i; simp [topologyRow, proposition, candidates, rowValue, h]⟩
  · exact ⟨0, by funext i; fin_cases i; simp [topologyRow, proposition, candidates, rowValue, h]⟩
end {prefix}.Candidates
"""
    witnesses = f"""import InterfaceFixture.Base
namespace {prefix}.Witnesses
universe u
def studyProperty (X : Type u) [TopologicalSpace X] (_i : Fin 1) : Prop := fixturePred X
noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin 1 → Bool :=
  fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)
theorem witness0 : fixturePred InterfaceFixture.Carrier := by infer_instance
theorem realises0 : studyRow InterfaceFixture.Carrier = (fun i ↦ (1 : Nat).testBit i.val) := by
  funext i
  fin_cases i
  simp [studyRow, studyProperty, witness0]
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X,
    @studyRow X t = (fun i : Fin 1 ↦ (1 : Nat).testBit i.val) :=
  ⟨InterfaceFixture.Carrier, inferInstance, realises0⟩
"""
    witnesses += "\n".join(counting_declarations([{"pattern": "1"}], 1))
    witnesses += f"\nend {prefix}.Witnesses\n"
    classification = render_classification(1, 1, 2)
    classification = classification.replace("import AllWitnessRows", f"import {prefix}.AllWitnessRows")
    classification = classification.replace("import CandidateCoverage", f"import {prefix}.CandidateCoverage")
    for old, new in (("StudyWitnessCertificate", prefix + ".Witnesses"),
                     ("SparseStudyCertificate", prefix + ".Candidates"),
                     ("StudyClassification", prefix + ".Classification")):
        classification = classification.replace(old, new)
    return {name: _exported_fixture(source) for name, source in {
        "InterfaceFixture.Base": base,
        prefix + ".CandidateCoverage": candidates,
        prefix + ".AllWitnessRows": witnesses,
        prefix + ".StudyClassification": classification,
    }.items()}


@pytest.mark.integration
def test_real_lean_rejects_new_notation_and_inferred_topology(tmp_path):
    """No library build: compile only tiny fixtures against the already warm cache."""
    if shutil.which("lake") is None:
        pytest.skip("the pinned Lean toolchain is unavailable")
    if not (LEAN_DIR / ".lake/build/lib/lean/TopologyByExample/Slices/SparseDecision.olean").is_file():
        pytest.skip("prepare the warm Lean cache before the semantic-interface fixture")
    proc = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=LEAN_DIR,
                          capture_output=True, text=True, check=True)
    env = dict(os.environ, LEAN_PATH=str(tmp_path) + os.pathsep + proc.stdout.strip())

    def compile_source(name, source, *, success=True):
        path = tmp_path.joinpath(*name.split(".")).with_suffix(".lean")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(source, encoding="utf-8")
        result = subprocess.run(
            ["lake", "env", "env", "LEAN_PATH=" + env["LEAN_PATH"], "lean", "--root=" + str(tmp_path),
             "-o", str(path.with_suffix(".olean")), str(path)],
            cwd=LEAN_DIR, capture_output=True, text=True, timeout=60, check=False,
        )
        assert (result.returncode == 0) == success, result.stdout + result.stderr
        return result.stdout + result.stderr

    sources = _fixture_sources()
    for name, source in sources.items():
        compile_source(name, source)
    content = _content(("fixturePred X",))
    manifest = _manifest(["p0"], ["0", "1"], [{"pattern": "1", "recipe": "seed", "proof_index": 0}])
    baseline = module.render(content, manifest, current_imports=["InterfaceFixture.Base"])
    compile_source("InterfaceFixture.BaselineCheck", baseline)
    # The metadata expressions and all three retained proof sources stay identical.
    compile_source("InterfaceFixture.NewNotation", _exported_fixture("""import InterfaceFixture.Base
notation (priority := high) "fixturePred" => IndiscreteTopology
"""))
    notation_guard = module.render(content, manifest, current_imports=["InterfaceFixture.Base", "InterfaceFixture.NewNotation"])
    output = compile_source("InterfaceFixture.NotationCheck", notation_guard, success=False)
    assert "proposition" in output or "studyProperty" in output
    compile_source("InterfaceFixture.NewTopology", _exported_fixture("""import InterfaceFixture.Base
instance (priority := 2000) : TopologicalSpace InterfaceFixture.Carrier := ⊤
"""))
    topology_guard = module.render(content, manifest, current_imports=["InterfaceFixture.Base", "InterfaceFixture.NewTopology"])
    output = compile_source("InterfaceFixture.TopologyCheck", topology_guard, success=False)
    assert "witness0" in output or "realises0" in output
    assert content.properties["p0"].lean == "fixturePred X"
    for name, source in sources.items():
        assert tmp_path.joinpath(*name.split(".")).with_suffix(".lean").read_text() == source
