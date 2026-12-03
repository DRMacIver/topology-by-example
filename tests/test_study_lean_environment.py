"""Dependency identity tests, with synthetic filesystem/compiler boundaries."""

import copy
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
from types import SimpleNamespace

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
import study_lean_environment as environment

REAL_WHICH = shutil.which


class Fixture:
    def __init__(self, tmp_path, monkeypatch):
        self.lean = tmp_path / "lean"
        self.source = self.lean / "source"
        self.lib = self.lean / ".lake/build/lib/lean"
        self.sysroot = tmp_path / "toolchain"
        self.declarations = {}
        self.calls = []
        self.transform = lambda payload: payload
        self.write(self.lean / "lean-toolchain", "leanprover/lean4:test\n")
        self.write(self.lean / "lakefile.toml", 'name = "Fixture"\n')
        self.write(self.lean / "lake-manifest.json", json.dumps({"packages": []}))
        self.write(self.sysroot / "bin/lean", "compiler")
        self.write(self.sysroot / "bin/lake", "lake")
        self.launcher = self.write(tmp_path / "bin/lake", "elan launcher")
        self.write(self.sysroot / "lib/libleanshared.so", "native runtime")
        monkeypatch.setattr(environment.shutil, "which", lambda *args, **kwargs: str(self.launcher))
        for name in environment.HELPER_ROOTS:
            self.module(name)
        self.module("Toy.Dependency")
        self.module("Toy.Root", imports=["Toy.Dependency"])

    @staticmethod
    def write(path, value):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(value)
        return path

    def module(self, name, imports=(), *, is_module=True, body="def result := 1\n"):
        relative = Path(*name.split("."))
        source = self.source / relative.with_suffix(".lean")
        artifact = self.lib / relative.with_suffix(".olean")
        header = ("module\n" if is_module else "") + "prelude\n"
        header += "".join(f"{'public ' if is_module else ''}import {i}\n" for i in imports)
        self.write(source, header + body)
        self.write(artifact, "compiled " + name)
        if is_module:
            self.write(artifact.with_suffix(".olean.server"), "server " + name)
            self.write(artifact.with_suffix(".olean.private"), "private " + name)
        self.write(artifact.with_suffix(".ir"), "IR " + name)
        self.write(artifact.with_suffix(".ir.sig"), "IR signature " + name)
        self.declarations[name] = {"name": name, "source": str(source), "olean": str(artifact),
            "sourceCandidates": [str(source)], "oleanCandidates": [str(artifact)],
            "header": {"isModule": is_module, "imports": [
                {"module": i, "isMeta": False, "isExported": True, "importAll": False}
                for i in imports]}}
        return source, artifact

    @property
    def lean_path(self):
        return str(self.lib)

    def payload(self, roots):
        modules = []
        seen = set()
        pending = list(roots) + environment.HELPER_ROOTS
        while pending:
            name = pending.pop(0)
            if name in seen:
                continue
            seen.add(name)
            module = copy.deepcopy(self.declarations[name])
            data = Path(module["source"]).read_bytes()
            # Fixtures provide parser results explicitly; this is not a second
            # import parser. Real header syntax is exercised by the Lean smoke run.
            module["sourceHeader"] = data.decode()
            module["sourceSize"] = len(data)
            modules.append(module)
            pending.extend(i["module"] for i in module["header"]["imports"])
        return {"format": 1, "roots": roots, "helperRoots": environment.HELPER_ROOTS,
            "compiler": str(self.sysroot / "bin/lean"), "sysroot": str(self.sysroot),
            "searchPath": [str(self.lib)], "sourcePath": [str(self.source)],
            "environment": {"LEAN_PATH": self.lean_path, "LEAN_SRC_PATH": str(self.source)},
            "modules": modules}

    def runner(self, command, **kwargs):
        self.calls.append((command, kwargs))
        assert command[:3] == [str(self.launcher), "env", "env"]
        assert kwargs["cwd"] == self.lean
        assert kwargs["capture_output"] and kwargs["text"] and not kwargs["check"]
        roots = command[command.index(str(environment.HELPER)) + 1:]
        payload = self.transform(self.payload(roots))
        return SimpleNamespace(returncode=0, stdout=json.dumps(payload), stderr="")

    def snapshot(self, roots=("Toy.Root",)):
        return environment.resolved_snapshot(self.lean, roots, self.lean_path, runner=self.runner)


@pytest.fixture
def fixture(tmp_path, monkeypatch):
    return Fixture(tmp_path, monkeypatch)


def test_snapshot_is_serializable_deterministic_and_recomputed(fixture):
    first = fixture.snapshot()
    assert first == fixture.snapshot()
    assert len(fixture.calls) == 2
    assert {m["name"] for m in first["modules"]} == {
        "Toy.Root", "Toy.Dependency", *environment.HELPER_ROOTS}
    assert first["sha256"] == environment._digest({k: v for k, v in first.items() if k != "sha256"})
    assert json.loads(json.dumps(first)) == first
    assert all("build" not in call[0] for call in fixture.calls)


def test_unrelated_source_and_artifact_do_not_invalidate(fixture):
    first = fixture.snapshot()
    fixture.module("Toy.Unrelated", body="def unrelated := False\n")
    assert fixture.snapshot() == first


@pytest.mark.parametrize("suffix", [".lean", ".olean", ".olean.server", ".olean.private", ".ir", ".ir.sig"])
def test_transitive_bytes_invalidate_even_if_mtime_restored(fixture, suffix):
    import os
    first = fixture.snapshot()["sha256"]
    mod = fixture.declarations["Toy.Dependency"]
    path = Path(mod["source"] if suffix == ".lean" else mod["olean"]).with_suffix(suffix)
    stamp = path.stat()
    path.write_bytes(path.read_bytes() + b"\nchanged")
    os.utime(path, ns=(stamp.st_atime_ns, stamp.st_mtime_ns))
    assert fixture.snapshot()["sha256"] != first


def test_new_transitive_import_is_discovered(fixture):
    first = fixture.snapshot()["sha256"]
    fixture.module("Toy.New")
    fixture.module("Toy.Dependency", imports=["Toy.New"])
    second = fixture.snapshot()
    assert second["sha256"] != first
    assert "Toy.New" in {m["name"] for m in second["modules"]}


@pytest.mark.parametrize("suffix", [".olean", ".olean.server", ".olean.private", ".ir", ".ir.sig"])
def test_missing_companions_fail_closed(fixture, suffix):
    artifact = Path(fixture.declarations["Toy.Dependency"]["olean"])
    artifact.with_suffix(suffix).unlink()
    with pytest.raises(ValueError, match="missing|incomplete IR"):
        fixture.snapshot()


def test_legacy_module_can_omit_module_system_and_ir_companions(fixture):
    fixture.module("Toy.Legacy", is_module=False)
    artifact = Path(fixture.declarations["Toy.Legacy"]["olean"])
    artifact.with_suffix(".ir").unlink()
    artifact.with_suffix(".ir.sig").unlink()
    snapshot = fixture.snapshot(["Toy.Legacy"])
    legacy = next(m for m in snapshot["modules"] if m["name"] == "Toy.Legacy")
    assert legacy["artifacts"][".olean.private"]["sha256"] is None
    artifact.with_suffix(".olean.private").write_bytes(b"new companion")
    assert fixture.snapshot(["Toy.Legacy"])["sha256"] != snapshot["sha256"]


@pytest.mark.parametrize("kind", ["source", "olean"])
def test_ambiguous_resolution_rejected_but_same_file_alias_allowed(fixture, kind, tmp_path):
    record = fixture.declarations["Toy.Dependency"]
    other = tmp_path / ("shadow.lean" if kind == "source" else "shadow.olean")
    other.write_bytes(Path(record[kind]).read_bytes())
    record[kind + "Candidates"].append(str(other))
    with pytest.raises(ValueError, match="ambiguous"):
        fixture.snapshot()
    other.unlink()
    other.symlink_to(record[kind])
    fixture.snapshot()


def test_changed_resolution_to_same_bytes_changes_identity(fixture, tmp_path):
    first = fixture.snapshot()["sha256"]
    record = fixture.declarations["Toy.Dependency"]
    original = Path(record["source"])
    other = tmp_path / "moved.lean"
    other.write_bytes(original.read_bytes())
    record["source"] = str(other)
    record["sourceCandidates"] = [str(other)]
    assert fixture.snapshot()["sha256"] != first


@pytest.mark.parametrize("target", ["lean-toolchain", "lakefile.toml", "lake-manifest.json", "compiler", "lake", "launcher", "native"])
def test_compiler_configuration_and_native_bytes_bound(fixture, target):
    first = fixture.snapshot()["sha256"]
    paths = {"compiler": fixture.sysroot / "bin/lean", "lake": fixture.sysroot / "bin/lake",
             "launcher": fixture.launcher, "native": fixture.sysroot / "lib/libleanshared.so"}
    path = paths.get(target, fixture.lean / target)
    if target == "lake-manifest.json":
        path.write_text(json.dumps({"packages": [], "name": "Changed"}))
    else:
        path.write_bytes(path.read_bytes() + b"\nchanged")
    assert fixture.snapshot()["sha256"] != first


def test_package_configuration_and_setup_native_inputs_bound(fixture):
    package = fixture.lean / ".lake/packages/pkg"
    config = fixture.write(package / "lakefile.toml", 'name = "pkg"\n')
    (fixture.lean / "lake-manifest.json").write_text(json.dumps({"packages": [
        {"name": "pkg", "type": "git", "configFile": "lakefile.toml"}]}))
    setup_path = fixture.lean / ".lake/build/ir/Toy/Dependency.setup.json"
    plugin = fixture.write(package / "plugin.dylib", "native plugin")
    fixture.write(setup_path, json.dumps({"name": "Toy.Dependency", "options": {"autoImplicit": False},
                                        "plugins": [str(plugin)]}))
    first = fixture.snapshot()["sha256"]
    config.write_text('name = "pkg"\n[leanOptions]\nmaxRecDepth = 1000\n')
    second = fixture.snapshot()["sha256"]
    assert second != first
    plugin.write_text("changed native plugin")
    assert fixture.snapshot()["sha256"] != second
    plugin.unlink()
    with pytest.raises(ValueError, match="missing environment file"):
        fixture.snapshot()


def test_path_package_configuration_bound(fixture):
    package = fixture.lean / "local-pkg"
    fixture.write(package / "custom.toml", 'name = "local"\n')
    (fixture.lean / "lake-manifest.json").write_text(json.dumps({"packages": [
        {"name": "local", "type": "path", "dir": "local-pkg", "configFile": "custom.toml"}]}))
    first = fixture.snapshot()["sha256"]
    (package / "custom.toml").write_text('name = "different"\n')
    assert fixture.snapshot()["sha256"] != first


def test_options_setup_and_compiled_configuration_cache_bound(fixture):
    cache = fixture.write(fixture.lean / ".lake/config/0/lakefile.olean", "compiled config")
    setup = fixture.write(fixture.lean / ".lake/build/ir/Toy/Dependency.setup.json",
                          json.dumps({"name": "Toy.Dependency", "options": {"maxRecDepth": 100}}))
    first = fixture.snapshot()["sha256"]
    setup.write_text(json.dumps({"name": "Toy.Dependency", "options": {"maxRecDepth": 200}}))
    second = fixture.snapshot()["sha256"]
    assert first != second
    cache.write_text("different compiled config")
    assert fixture.snapshot()["sha256"] != second


def test_native_library_added_and_removed_changes_identity(fixture):
    first = fixture.snapshot()["sha256"]
    library = fixture.write(fixture.sysroot / "lib/new.so.1", "new runtime")
    assert fixture.snapshot()["sha256"] != first
    library.unlink()
    assert fixture.snapshot()["sha256"] == first


def test_root_order_import_flags_and_source_path_bound(fixture):
    first = fixture.snapshot(["Toy.Root", "Toy.Dependency"])["sha256"]
    assert fixture.snapshot(["Toy.Dependency", "Toy.Root"])["sha256"] != first
    fixture.declarations["Toy.Root"]["header"]["imports"][0]["isMeta"] = True
    assert fixture.snapshot(["Toy.Root", "Toy.Dependency"])["sha256"] != first
    first = fixture.snapshot()["sha256"]
    fixture.transform = lambda p: {**p, "sourcePath": [*p["sourcePath"], "/extra/source"]}
    assert fixture.snapshot()["sha256"] != first


@pytest.mark.parametrize("mutation", [
    lambda p: {**p, "format": 99},
    lambda p: {**p, "roots": ["Other"]},
    lambda p: {**p, "modules": p["modules"][:-1]},
    lambda p: {**p, "modules": p["modules"] + [p["modules"][0]]},
    lambda p: {**p, "environment": {"LEAN_PATH": "/different/path"}},
    lambda p: {**p, "sourcePath": []},
])
def test_inconsistent_resolver_output_fails_closed(fixture, mutation):
    fixture.transform = mutation
    with pytest.raises(ValueError):
        fixture.snapshot()


def test_parser_failure_not_treated_as_empty_closure(fixture):
    def failed(*args, **kwargs):
        return SimpleNamespace(returncode=1, stdout="", stderr="unterminated comment")
    with pytest.raises(ValueError, match="unterminated comment"):
        environment.resolved_snapshot(fixture.lean, ["Toy.Root"], fixture.lean_path, runner=failed)


@pytest.mark.parametrize("change", ["insert_import", "replace_body", "append_at_eof"])
def test_source_change_after_parser_is_rejected(fixture, change):
    def mutate(payload):
        mod = next(m for m in payload["modules"] if m["name"] == "Toy.Root")
        path = Path(mod["source"])
        original = path.read_text()
        # The real helper includes decisive lookahead beyond the rolled-back
        # header boundary; here the fixture includes the complete tiny source.
        if change == "insert_import":
            path.write_text(original.replace("def result", "import Toy.New\ndef result"))
        elif change == "replace_body":
            path.write_text(original.replace("def result", "import New"))
        else:
            path.write_text(original + "\nimport Toy.New\n")
        return payload
    fixture.transform = mutate
    with pytest.raises(ValueError, match="source (header|size) changed"):
        fixture.snapshot()


def test_later_mutation_of_an_already_hashed_input_rejected(fixture, monkeypatch):
    original = environment._native
    def mutate(*args, **kwargs):
        result = original(*args, **kwargs)
        (fixture.lean / "lakefile.toml").write_text('name = "ChangedDuringSnapshot"\n')
        return result
    monkeypatch.setattr(environment, "_native", mutate)
    with pytest.raises(ValueError, match="environment changed during snapshot"):
        fixture.snapshot()


@pytest.mark.parametrize("roots", [["../Toy"], ["Toy; rm"], ["Toy.\nRoot"], [123]])
def test_invalid_root_names_fail_before_running(fixture, roots):
    with pytest.raises(ValueError, match="root module name"):
        fixture.snapshot(roots)
    assert not fixture.calls


def test_relative_launcher_path_is_resolved_against_subprocess_cwd(fixture, monkeypatch):
    launcher = fixture.write(fixture.lean / "relative-bin/lake", "relative launcher")
    launcher.chmod(0o755)
    fixture.launcher = launcher
    monkeypatch.setenv("PATH", "relative-bin")
    monkeypatch.setattr(environment.shutil, "which", REAL_WHICH)
    result = fixture.snapshot()
    assert fixture.calls[0][0][0] == str(launcher)
    assert result["toolchain"][0]["path"] == str(launcher)


def test_project_fresh_union_ignores_unrelated_module_bytes(fixture):
    fixture.module("Toy.Unrelated")
    union = fixture.snapshot(["Toy.Root", "Toy.Unrelated"])
    projected = environment.project_snapshot(union, ["Toy.Root"])
    assert projected == fixture.snapshot(["Toy.Root"])
    path = Path(fixture.declarations["Toy.Unrelated"]["source"])
    path.write_text(path.read_text() + "\n-- changed unrelated source\n")
    changed_union = fixture.snapshot(["Toy.Root", "Toy.Unrelated"])
    assert union["sha256"] != changed_union["sha256"]
    assert environment.project_snapshot(changed_union, ["Toy.Root"]) == projected
    projected["modules"][0]["name"] = "mutated projection"
    assert union["modules"][0]["name"] != "mutated projection"


def test_project_fresh_union_includes_new_used_import_and_global_native(fixture):
    fixture.module("Toy.Extra")
    union = fixture.snapshot(["Toy.Root", "Toy.Extra"])
    first = environment.project_snapshot(union, ["Toy.Root"])
    fixture.module("Toy.Dependency", imports=["Toy.Extra"])
    second = environment.project_snapshot(fixture.snapshot(["Toy.Root", "Toy.Extra"]), ["Toy.Root"])
    assert second["sha256"] != first["sha256"]
    assert "Toy.Extra" in {m["name"] for m in second["modules"]}
    fixture.write(fixture.sysroot / "lib/global.so", "native addition")
    third = environment.project_snapshot(fixture.snapshot(["Toy.Root", "Toy.Extra"]), ["Toy.Root"])
    assert third["sha256"] != second["sha256"]
    assert third["native"] != second["native"]


def test_project_rejects_missing_roots_and_tampered_snapshots(fixture):
    snapshot = fixture.snapshot()
    with pytest.raises(ValueError, match="missing projection"):
        environment.project_snapshot(snapshot, ["Toy.Missing"])
    with pytest.raises(ValueError, match="projection root"):
        environment.project_snapshot(snapshot, ["../../Bad"])
    snapshot["modules"][0]["header"]["imports"].append({
        "module": "Missing", "isMeta": False, "isExported": False, "importAll": False})
    with pytest.raises(ValueError, match="invalid dependency snapshot"):
        environment.project_snapshot(snapshot, ["Toy.Root"])


@pytest.mark.integration
def test_real_lean_header_parser_and_namespace_resolution(tmp_path):
    """Use installed pinned Lean only; never install or build a dependency."""
    lean = Path(__file__).parents[1] / "lean"
    pin = (lean / "lean-toolchain").read_text().strip()
    compiler = Path.home() / ".elan/toolchains" / pin.replace("/", "--").replace(":", "---") / "bin/lean"
    if not compiler.is_file() or REAL_WHICH("lake") is None:
        pytest.skip("the pinned Lean toolchain is not already installed")
    src = tmp_path / "src"
    lib = tmp_path / "lib"
    root = src / "SnapshotProbe/Root.lean"
    dependency = src / "SnapshotProbe/Dependency.lean"
    source = ("/- outer /- nested -/ comment -/\nmodule\nprelude\n"
              "public meta import all SnapshotProbe.Dependency\n\n"
              "public\n/- lookahead crosses this comment -/\ndef answer := 1\n"
              'def text := "import Not.AnImport"\n')
    Fixture.write(root, source)
    Fixture.write(dependency, "module\nprelude\ndef dependency := 2\n")
    # The resolver only checks artifact existence; readiness is deliberately a
    # different verifier responsibility. These files are never loaded by Lean.
    Fixture.write(lib / "SnapshotProbe/Root.olean", "fixture artifact")
    Fixture.write(lib / "SnapshotProbe/Dependency.olean", "fixture artifact")
    base_path = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=lean,
                              capture_output=True, text=True, check=True).stdout.strip()
    source_path = subprocess.run(["lake", "env", "printenv", "LEAN_SRC_PATH"], cwd=lean,
                                capture_output=True, text=True, check=True).stdout.strip()

    def run(*, extra_source=None):
        sources = os.pathsep.join([str(extra_source)] if extra_source else [])
        sources = os.pathsep.join(p for p in [sources, str(src), source_path] if p)
        return subprocess.run(["lake", "env", "env", f"LEAN_PATH={lib}{os.pathsep}{base_path}",
            f"LEAN_SRC_PATH={sources}", str(compiler), "--run", str(environment.HELPER),
            "SnapshotProbe.Root"], cwd=lean, capture_output=True, text=True, check=False)

    result = run()
    assert result.returncode == 0, result.stdout + result.stderr
    payload = json.loads(result.stdout)
    record = next(m for m in payload["modules"] if m["name"] == "SnapshotProbe.Root")
    assert record["header"] == {"isModule": True, "imports": [{"module": "SnapshotProbe.Dependency",
        "isExported": True, "isMeta": True, "importAll": True}]}
    assert "Not.AnImport" not in {m["name"] for m in payload["modules"]}
    assert record["sourceHeader"].endswith("def an")
    assert source.startswith(record["sourceHeader"])
    assert record["sourceSize"] == len(source.encode())
    # Header parsing is fresh on the next invocation, not a saved edge list.
    Fixture.write(src / "SnapshotProbe/Extra.lean", "prelude\ndef extra := 3\n")
    Fixture.write(lib / "SnapshotProbe/Extra.olean", "fixture artifact")
    dependency.write_text("module\nprelude\nimport SnapshotProbe.Extra\ndef dependency := 2\n")
    result = run()
    assert result.returncode == 0, result.stdout + result.stderr
    assert "SnapshotProbe.Extra" in {m["name"] for m in json.loads(result.stdout)["modules"]}
    root.write_text("/- unterminated comment")
    result = run()
    assert result.returncode != 0 and "unterminated comment" in result.stderr + result.stdout
    root.write_text(source)
    # Lean selects the first namespace root. It must not fall through a partial
    # shadowing directory to a later source containing the requested module.
    shadow = tmp_path / "shadow"
    (shadow / "SnapshotProbe").mkdir(parents=True)
    result = run(extra_source=shadow)
    assert result.returncode != 0 and "missing source" in result.stderr + result.stdout
