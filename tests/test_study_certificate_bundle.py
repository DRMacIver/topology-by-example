"""Bundle invariants linking generated sources and public row indices."""

import hashlib
import importlib.util
import json
from pathlib import Path

import pytest
from topology_by_example.content import load_content

spec = importlib.util.spec_from_file_location(
    "study_certificate_bundle",
    Path(__file__).parents[1] / "tools/study_certificate_bundle.py",
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


@pytest.mark.integration
def test_bundle_indices_and_digests():
    inventory = {
        "properties": ["t0"],
        "rows": [{"pattern": "1", "verified_witnesses": ["one-point-space"]}],
    }
    sources, manifest = module.generate(load_content(), ["t0"], inventory)
    assert manifest["status"] == "generated-unchecked"
    assert manifest["candidate_patterns"] == ["0", "1"]
    assert manifest["witness_count"] == 1
    assert manifest["unresolved_candidate_count"] == 1
    for name, source in sources.items():
        assert (
            manifest["source_sha256"][name]
            == hashlib.sha256(source.encode()).hexdigest()
        )
    assert "Outcome 1 2" in sources["StudyClassification.lean"]
    assert "Set.Icc 1 2" in sources["StudyClassification.lean"]
    assert (
        "assert_standard_axioms classify_correct" in sources["StudyClassification.lean"]
    )
    json.dumps(manifest)


@pytest.mark.integration
def test_property_order_mismatch_rejected():
    with pytest.raises(ValueError, match="property order"):
        module.generate(load_content(), ["t0", "t1"], {"properties": ["t1", "t0"]})


def test_written_bytes_match_hashes(tmp_path):
    source = "-- ∀ spaces\nexample : True := ⟨⟩\n"
    digest = hashlib.sha256(source.encode("utf-8")).hexdigest()
    manifest = {"source_sha256": {"Example.lean": digest}}
    module.write_bundle({"Example.lean": source}, manifest, tmp_path)
    written = (tmp_path / "Example.lean").read_bytes()
    assert written == source.encode("utf-8")
    assert hashlib.sha256(written).hexdigest() == digest
    assert json.loads((tmp_path / "manifest.json").read_bytes()) == manifest
