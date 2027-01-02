"""Vendoring invariants without a Lean installation, external checkout or cache."""

import hashlib
import importlib.util
import json
from pathlib import Path
import shutil

import pytest

ROOT = Path(__file__).parents[1]
SPEC = importlib.util.spec_from_file_location("vendor_mathlib", ROOT / "tools/vendor_mathlib.py")
vendor = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(vendor)


def test_project_and_textbooks_share_the_pinned_sources():
    package = ROOT / "lean/vendor/mathlib"
    files = {name: (package / name).read_bytes() for name in vendor.SUPPORT}
    vendor.check_packages(ROOT / "lean", files)
    assert not (package / "Mathlib.lean").exists()
    assert json.loads((package / vendor.SNAPSHOT).read_bytes())["commit"] == vendor.COMMIT
    modules = vendor.crosswalk_modules(ROOT / "data/crosswalks/steen-seebach--mathlib")
    assert "Counterexamples.SorgenfreyLine" in modules
    for module in modules:
        assert (package / (module.replace(".", "/") + ".lean")).is_file()


def test_cache_hashes_the_original_lake_configuration():
    package = ROOT / "lean/vendor/mathlib"
    lake = (package / "lakefile.lean").read_text()
    (line,) = [s for s in lake.splitlines(keepends=True) if "globs := #[`Mathlib.+]" in s]
    assert json.dumps(line) in (package / "Cache/Hashing.lean").read_text()
    # SHA-256 of the upstream lakefile.lean at the pinned revision.
    assert hashlib.sha256(lake.replace(line, "").encode()).hexdigest() == (
        "a5504531c25f8914a70594a13ed300cc7314d6d63fce4ecacf25b8101da4c065"
    )


def test_umbrella_and_missing_transitive_imports_are_errors():
    with pytest.raises(ValueError, match="umbrella"):
        vendor.closure({"Mathlib.X": {"Mathlib"}}, {"Mathlib.X"})
    with pytest.raises(ValueError, match="Mathlib.Y"):
        vendor.closure({"Mathlib.X": {"Mathlib.Y"}}, {"Mathlib.X"})


@pytest.fixture
def example(tmp_path, monkeypatch):
    """Use a tiny import graph. Each fixture source lists its direct imports."""
    root, source = tmp_path / "project", tmp_path / "source"

    def put(path, contents):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(contents)

    for rel in ["lean-toolchain", "lakefile.toml", "lake-manifest.json",
                "Textbooks/lakefile.toml", "Textbooks/lake-manifest.json"]:
        put(root / "lean" / rel, (ROOT / "lean" / rel).read_text())
    for name in vendor.SUPPORT:
        path = source / name
        path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / "lean/vendor/mathlib" / name, path)
    put(root / "lean/A.lean", "Mathlib.X\n")
    put(root / "lean/Textbooks/B.lean", "Mathlib.Book\n")
    put(root / "tools/tool.lean", "Mathlib.Tool\n")
    put(root / "lean/.lake/Ignored.lean", "Mathlib.NoSuchModule\n")
    put(root / "data/crosswalks/steen-seebach--mathlib/refs.yaml",
        "# module: Mathlib.NotAReference\nrefs: [{module: Counterexamples.Example}]\n")
    put(source / "Cache/Main.lean", "")
    put(source / "Counterexamples/Example.lean", "Mathlib.Common\n")
    for name in ("X", "Book", "Tool"):
        put(source / f"Mathlib/{name}.lean", "Mathlib.Common\n")
    put(source / "Mathlib/Common.lean", "")
    put(source / "Mathlib/Unused.lean", "")

    def imports(lean, paths):
        for path in paths:
            yield path, set(path.read_text().splitlines())

    monkeypatch.setattr(vendor, "imports", imports)
    monkeypatch.setattr(vendor, "verify_origin", lambda *_: None)
    monkeypatch.setattr(vendor, "adapt_package", lambda *_: None)
    return root, source, root / "lean/vendor/mathlib"


def test_sync_tracks_closure_preserves_builds_and_prunes_stale_modules(example):
    root, source, package = example
    stamp = vendor.run(root, source, sync=True)
    assert stamp["modules"] == {"Mathlib": 4, "Counterexamples": 1, "Cache": 1}
    assert not (package / "Mathlib/Unused.lean").exists()
    assert stamp == vendor.run(root, None, sync=False)
    built = package / ".lake/build/old.olean"
    built.parent.mkdir(parents=True)
    built.write_bytes(b"artifact")
    (root / "tools/tool.lean").write_text("")
    with pytest.raises(ValueError, match="selection differs"):
        vendor.run(root, None, sync=False)
    assert vendor.run(root, None, sync=True)["modules"]["Mathlib"] == 3
    assert not (package / "Mathlib/Tool.lean").exists()
    assert built.read_bytes() == b"artifact"
    vendor.run(root, None, sync=False)
    (root / "tools/tool.lean").write_text("Mathlib.Tool\n")
    with pytest.raises(ValueError, match="missing Mathlib.Tool"):
        vendor.run(root, None, sync=True)
    assert vendor.run(root, source, sync=True) == stamp


def test_sync_does_not_overwrite_local_changes(example):
    root, source, package = example
    vendor.run(root, source, sync=True)
    edit = package / "Mathlib/X.lean"
    edit.write_text("edited")
    with pytest.raises(ValueError, match="recorded snapshot"):
        vendor.run(root, None, sync=False)
    with pytest.raises(ValueError, match="recorded snapshot"):
        vendor.run(root, source, sync=True)
    assert edit.read_text() == "edited"


def test_dirty_or_untracked_source_is_not_accepted(tmp_path, monkeypatch):
    content = b"original"
    oid = hashlib.sha1(b"blob 8\0" + content, usedforsecurity=False).hexdigest()

    def git(args, cwd):
        assert cwd == tmp_path
        if args == ["git", "rev-parse", "HEAD"]:
            return vendor.COMMIT.encode()
        assert args == ["git", "ls-tree", "-r", "-z", "HEAD"]
        return f"100644 blob {oid}\tMathlib/A.lean\0".encode()

    monkeypatch.setattr(vendor.subprocess, "check_output", git)
    vendor.verify_origin(tmp_path, {"Mathlib/A.lean": content})
    for path in ("Mathlib/A.lean", "Mathlib/Untracked.lean"):
        with pytest.raises(ValueError, match="pinned Git blob"):
            vendor.verify_origin(tmp_path, {path: b"changed"})


@pytest.mark.parametrize("error", ["extra", "parent", "unshared", "external"])
def test_manifest_cannot_add_or_redirect_dependencies(example, error):
    root, source, _ = example
    path = root / "lean/Textbooks/lake-manifest.json"
    manifest = json.loads(path.read_bytes())
    packages = {p["name"]: p for p in manifest["packages"]}
    if error == "extra":
        manifest["packages"].append({"name": "unexpected"})
    elif error == "parent":
        packages["TopologyByExample"]["dir"] = "../elsewhere"
    elif error == "unshared":
        manifest["packagesDir"] = ".lake/packages"
    else:
        packages["mathlib"]["type"] = "git"
    path.write_text(json.dumps(manifest))
    with pytest.raises(ValueError, match="Textbooks"):
        vendor.run(root, source, sync=True)


def test_changed_dependency_pins_are_detected(example):
    root, source, _ = example
    manifest = root / "lean/Textbooks/lake-manifest.json"
    changed = json.loads(manifest.read_bytes())
    next(p for p in changed["packages"] if p["name"] == "batteries")["rev"] = "stale"
    manifest.write_text(json.dumps(changed))
    with pytest.raises(ValueError, match="dependency mismatch for batteries"):
        vendor.run(root, source, sync=True)
