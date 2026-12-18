"""Generated proofs retain indirect instance providers for their named carriers."""

from topology_by_example.content_lean import needed_hand_written_modules


def test_instance_companion_can_import_an_intermediate_proof_module(tmp_path):
    folder = tmp_path / 'TopologyByExample' / 'Spaces'
    folder.mkdir(parents=True)
    (folder / 'Carrier.lean').write_text(
        'namespace TopologyByExample\ndef Carrier := Nat\n'
        'instance : TopologicalSpace Carrier := inferInstance\nend TopologyByExample\n')
    (folder / 'Intermediate.lean').write_text(
        'public import TopologyByExample.Spaces.Carrier\n')
    (folder / 'Property.lean').write_text(
        'public import TopologyByExample.Spaces.Intermediate\n'
        'instance : CompactSpace TopologyByExample.Carrier := by assumption\n')
    modules = needed_hand_written_modules('TopologyByExample.Carrier', tmp_path)
    assert 'TopologyByExample.Spaces.Carrier' in modules
    assert 'TopologyByExample.Spaces.Property' in modules


def test_solution_namespace_does_not_import_a_submission(tmp_path):
    folder = tmp_path / 'TopologyByExample' / 'OpenProblems' / 'Solutions'
    folder.mkdir(parents=True)
    (folder / 'TbeOp0001.lean').touch()
    (folder / 'Unrelated.lean').touch()
    module = 'TopologyByExample.OpenProblems.Solutions.TbeOp0001'
    assert needed_hand_written_modules(f'{module}.first {module}.second', tmp_path) == []
    assert needed_hand_written_modules('TopologyByExample.OpenProblems.Solutions', tmp_path) == []


def test_local_instances_do_not_become_global_dependencies(tmp_path):
    folder = tmp_path / "TopologyByExample" / "Theorems"
    folder.mkdir(parents=True)
    (folder / "Aux.lean").write_text("local instance : Inhabited Nat := ⟨0⟩\n")
    (folder / "Shared.lean").write_text("instance : Inhabited Nat := ⟨0⟩\n")
    assert needed_hand_written_modules("", tmp_path) == ["TopologyByExample.Theorems.Shared"]


def test_named_instance_with_priority_can_be_imported_directly(tmp_path):
    folder = tmp_path / "TopologyByExample" / "Theorems"
    folder.mkdir(parents=True)
    (folder / "Aux.lean").write_text(
        "namespace TopologyByExample\ninstance (priority := 100) exampleNat : Inhabited Nat := ⟨0⟩\n"
    )
    assert needed_hand_written_modules(
        "TopologyByExample.exampleNat", tmp_path, include_core_instances=False,
    ) == ["TopologyByExample.Theorems.Aux"]


def test_forbidden_triple_sharpness_is_imported_only_when_referenced(tmp_path):
    folder = tmp_path / "TopologyByExample" / "ForbiddenTriples"
    generated = folder / "Generated"
    generated.mkdir(parents=True)
    (folder / "Games.lean").write_text(
        "namespace TopologyByExample.ForbiddenTriples\ntheorem k1_1 : True := trivial\n"
    )
    (generated / "Sharpness.lean").write_text(
        "namespace TopologyByExample.ForbiddenTriples\ntheorem T001_pairs : True := trivial\n"
    )
    ns = "TopologyByExample.ForbiddenTriples"
    # Sharpness pulls in all witness modules. A reference to a game lemma
    # alone must not bring the entire certificate into the generated check.
    assert needed_hand_written_modules(f"{ns}.k1_1", tmp_path) == [f"{ns}.Games"]
    assert needed_hand_written_modules(f"{ns}.k1_1 {ns}.T001_pairs", tmp_path) == [
        f"{ns}.Games", f"{ns}.Generated.Sharpness",
    ]
