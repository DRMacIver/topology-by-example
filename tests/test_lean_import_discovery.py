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


def test_explicit_solution_reference_only_imports_the_named_module(tmp_path):
    folder = tmp_path / 'TopologyByExample' / 'OpenProblems' / 'Solutions'
    folder.mkdir(parents=True)
    (folder / 'TbeOp0001.lean').touch()
    (folder / 'Unrelated.lean').touch()
    module = 'TopologyByExample.OpenProblems.Solutions.TbeOp0001'
    assert needed_hand_written_modules(f'{module}.first {module}.second', tmp_path) == [module]
    assert needed_hand_written_modules('TopologyByExample.OpenProblems.Solutions', tmp_path) == []
