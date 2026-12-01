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


def _fake_environment(tmp_path):
    lean = tmp_path / 'lean'
    lean.mkdir()
    for name in ('lean-toolchain', 'lake-manifest.json', 'lakefile.toml'):
        (lean / name).write_text(name)
    return lean


def _fake_bundle(tmp_path):
    sources = {name: '-- synthetic compiler test\n' for name in module.SOURCE_NAMES}
    manifest = {'module_prefix': 'Synthetic.Proof', 'status': 'generated-unchecked',
                'source_sha256': {n: hashlib.sha256(s.encode()).hexdigest() for n, s in sources.items()}}
    output = tmp_path / 'bundle'
    module.write_bundle(sources, manifest, output)
    return sources, manifest, output


def test_verification_requires_compilation_and_exact_cached_artifacts(tmp_path):
    from types import SimpleNamespace
    sources, manifest, out = _fake_bundle(tmp_path)
    lean = _fake_environment(tmp_path)
    calls = []
    def compiler(command, **kwargs):
        calls.append(command)
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(('compiled:' + command[-1]).encode())
        return SimpleNamespace(returncode=0, stdout='/warm/library' if 'printenv' in command else '', stderr='')
    # Merely claiming success cannot avoid the compiler.
    (out / 'verification.json').write_text('{"status":"lean-verified"}')
    first = module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=compiler)
    assert not first['reused'] and len(calls) == 4
    assert [x['module'] for x in first['checks']] == ['CandidateCoverage', 'AllWitnessRows', 'StudyClassification']
    assert module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=compiler)['reused']
    assert len(calls) == 4
    artifact = out / next(iter(first['olean_sha256']))
    artifact.write_bytes(b'stale compiled object')
    assert not module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=compiler)['reused']
    assert len(calls) == 8
    (lean / 'lean-toolchain').write_text('different-pin')
    assert not module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=compiler)['reused']
    assert len(calls) == 12
    # Fresh imports are explicitly placed before the warm library, after Lake sets its env.
    assert all(any(x.startswith('LEAN_PATH=') and x.endswith(':/warm/library') for x in c) for c in calls if '-o' in c)


def test_verification_failure_and_stale_inputs_invalidate_success(tmp_path):
    from types import SimpleNamespace
    sources, manifest, out = _fake_bundle(tmp_path)
    lean = _fake_environment(tmp_path)
    def failed(command, **kwargs):
        return SimpleNamespace(returncode=1 if '-o' in command else 0, stdout='', stderr='compile error')
    (out / 'verification.json').write_text('{"status":"lean-verified"}')
    with pytest.raises(ValueError, match='CandidateCoverage'):
        module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=failed)
    assert not (out / 'verification.json').exists()
    assert 'compile error' in (out / 'CandidateCoverage.verify.log').read_text()
    (out / 'CandidateCoverage.lean').write_text('-- stale')
    with pytest.raises(ValueError, match='missing or stale'):
        module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=failed)


def test_stale_imports_stop_before_compilation_even_with_cached_success(tmp_path):
    from types import SimpleNamespace
    sources, manifest, out = _fake_bundle(tmp_path)
    sources['CandidateCoverage.lean'] = 'module\npublic import TopologyByExample.Slices.Sparse\n'
    module.write_bundle(sources, manifest, out)
    lean = _fake_environment(tmp_path)
    (out / 'verification.json').write_text('{"status":"lean-verified"}')
    calls = []
    def stale(command, **kwargs):
        calls.append(command)
        assert '--no-build' in command and '--rehash' in command
        return SimpleNamespace(returncode=1, stdout='', stderr='dependency requires rebuilding')
    with pytest.raises(ValueError, match='dependencies are stale'):
        module.verify_bundle(sources, manifest, out, lean_dir=lean, runner=stale)
    assert len(calls) == 1 and not (out / 'verification.json').exists()
    assert '+TopologyByExample.Slices.Sparse:olean' in calls[0]
