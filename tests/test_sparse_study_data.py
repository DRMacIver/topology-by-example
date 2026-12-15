"""Reproduce every installed sparse study from its selected recipes.

The generator checks the tracked data and Lean sources together. The library
build separately checks the resulting proofs.
"""

import hashlib
import subprocess
import sys
from pathlib import Path

import pytest
import yaml

from topology_by_example.content import CONTENT_DIR, load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.sparse_studies import (
    bundle_source_names, selected_inventory, word,
)


pytestmark = pytest.mark.integration
ROOT = Path(__file__).parents[1]
STUDY = 'connectedness-separation-covering'


@pytest.fixture(scope='module')
def sparse_content():
    return load_content(CONTENT_DIR)


def test_canonical_sparse_bundles_are_current():
    """Compile the catalogue once for all unconditional and conditional programs."""
    subprocess.run(
        [sys.executable, ROOT / "tools/gen_study_bundles.py", "--check"],
        cwd=ROOT, check=True,
    )


def test_shared_study_theory_is_current(sparse_content):
    shared_records = [s.sparse.manifest['shared_theory'] for s in sparse_content.slices.values() if s.sparse]
    assert shared_records
    assert all(record == shared_records[0] for record in shared_records)
    record = shared_records[0]
    path = LEAN_DIR.joinpath(*record['module'].split('.')).with_suffix('.lean')
    assert record['source_sha256'] == hashlib.sha256(path.read_bytes()).hexdigest()


def test_canonical_sparse_selected_inventory_and_property_order(sparse_content):
    study = sparse_content.slices[STUDY]
    manifest = study.sparse.manifest
    spec = yaml.safe_load((ROOT / 'notes/connectedness-separation-study/study.yaml').read_text())
    assert list(study.properties) == manifest['properties'] == spec['properties']
    assert manifest['candidate_count'] == manifest['witness_count'] + manifest['unresolved_candidate_count']
    inventory = selected_inventory(manifest)
    assert inventory['properties'] == list(study.properties)
    witnesses = sorted(manifest['witnesses'], key=lambda w: w['proof_index'])
    assert [w['proof_index'] for w in witnesses] == list(range(manifest['witness_count']))
    assert inventory['rows'] == [{'pattern': w['pattern'], 'verified_witnesses': [w['recipe']]}
                                 for w in witnesses]
    # The Lean row table is sorted by word value; the proof-index order remains
    # the selected generator order, so the two orders must not be conflated.
    assert [word(w['pattern']) for w in manifest['witnesses']] == sorted(word(w['pattern']) for w in witnesses)


def test_studies_use_one_indexed_verifier_per_context(sparse_content):
    for study in sparse_content.slices.values():
        if not study.sparse:
            continue
        manifest = study.sparse.manifest
        assert manifest["external_sat"]
        assert bundle_source_names(manifest) == ("AllWitnessRows.lean",)
        path = LEAN_DIR.joinpath(*manifest["module_prefix"].split("."), "AllWitnessRows.lean")
        source = path.read_bytes()
        assert hashlib.sha256(source).hexdigest() == manifest["source_sha256"][path.name]
        contexts = {entry.axioms for entry in study.sparse.conditional_recipes}
        rows = source.decode()
        assert rows.count("read_recipes%") == rows.count("read_words%") == 1 + len(contexts)
        assert rows.count("theorem profile") == 1 + len(contexts)
        assert rows.count("theorem realises") == 1
        assert "check_sound library.valid" in rows
        assert "conditionalWitness" not in rows
        assert len(source) < 100_000
