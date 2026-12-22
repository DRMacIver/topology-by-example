"""Data-integrity checks for the Topology by Example monograph series (monographs/).

Runs without TeX installed so the Python CI job validates every monograph
(both numbered volumes under monographs/<id>/ and WIP monographs under
monographs/wip/<id>/):
  1. monograph.yaml metadata conforms to series/WIP rules (SemVer, ISO date,
     unique positive integer volume numbers for series, no volume for wip).
  2. All generated LaTeX/BibTeX files in <monograph>/generated/ are up to date.
  3. Every .tex and .bib source file under monographs/ is pure ASCII.
  4. Every space in appendix_spaces.tex and theorem in appendix_theorems.tex has
     a unique label in chapters/, and every \\cite{...} key resolves.
"""
from __future__ import annotations

import datetime as dt
import importlib.util
import re
from collections import Counter
from pathlib import Path

import pytest

from topology_by_example import REPO_ROOT
from topology_by_example.monograph_bib import bib_keys as bib_keys_of, cited_keys
from topology_by_example.yaml_load import safe_load_yaml

MONOGRAPHS_DIR = REPO_ROOT / "monographs"
SEMVER_RE = re.compile(r"^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$")


def _discover_monographs() -> list[tuple[dict, Path]]:
    manifests = sorted(MONOGRAPHS_DIR.glob("*/monograph.yaml")) + sorted(
        (MONOGRAPHS_DIR / "wip").glob("*/monograph.yaml")
    )
    out = []
    for yml in manifests:
        meta = safe_load_yaml(yml.read_text(encoding="utf-8"))
        out.append((meta, yml.parent))
    return out


def _load_generator(gen_path: Path):
    spec = importlib.util.spec_from_file_location(f"monograph_gen_{gen_path.parent.name}", gen_path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_monograph_manifests_valid():
    monographs = _discover_monographs()
    assert monographs, "Expected at least one monograph under monographs/"
    seen_ids: set[str] = set()
    seen_volumes: set[int] = set()
    for meta, mdir in monographs:
        mid = meta.get("id")
        assert isinstance(mid, str) and mid == mdir.name, f"id must match directory name in {mdir}"
        assert mid not in seen_ids, f"Duplicate monograph id: {mid}"
        seen_ids.add(mid)

        status = meta.get("status")
        assert status in {"series", "wip"}, f"Invalid status {status!r} in {mdir}"
        in_wip_dir = mdir.parent.name == "wip"
        assert (status == "wip") == in_wip_dir, f"status={status!r} disagrees with directory {mdir}"

        vol = meta.get("volume")
        if status == "series":
            assert isinstance(vol, int) and vol >= 1, f"Series monograph {mid} must have positive integer volume"
            assert vol not in seen_volumes, f"Duplicate series volume number: {vol}"
            seen_volumes.add(vol)
        else:
            assert vol is None, f"WIP monograph {mid} must not have a volume number"

        assert isinstance(meta.get("title"), str) and meta["title"].strip()
        version = str(meta.get("version", ""))
        assert SEMVER_RE.match(version), f"Invalid SemVer version {version!r} in {mid}"
        date_str = str(meta.get("date", ""))
        dt.date.fromisoformat(date_str)


def _run_check_monograph_versions(tmp_path: Path) -> None:
    import os
    import subprocess

    build_mod = _load_generator(MONOGRAPHS_DIR / "build.py")

    def git(*args: str) -> str:
        res = subprocess.run(
            ["git", *args], cwd=tmp_path, capture_output=True, text=True, check=True,
            env={
                "GIT_AUTHOR_NAME": "Test", "GIT_AUTHOR_EMAIL": "t@example.com",
                "GIT_COMMITTER_NAME": "Test", "GIT_COMMITTER_EMAIL": "t@example.com",
                "GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_GLOBAL": "/dev/null",
                "PATH": os.environ.get("PATH", ""),
            },
        )
        return res.stdout.strip()

    git("init")
    vol1 = tmp_path / "monographs" / "01-toy"
    (vol1 / "chapters").mkdir(parents=True)
    (vol1 / "monograph.yaml").write_text("id: 01-toy\nstatus: series\nvolume: 1\nversion: '0.1.0'\ndate: '2026-12-05'\n")
    (vol1 / "chapters" / "01.tex").write_text("Initial text.\n")
    (tmp_path / "monographs" / "build.py").write_text("# helper\n")
    git("add", ".")
    git("commit", "-m", "base")
    base = git("rev-parse", "HEAD")

    # 1. Unchanged monograph passes; touching monographs/build.py or generate.py alone also passes.
    (tmp_path / "monographs" / "build.py").write_text("# helper updated\n")
    (vol1 / "generate.py").write_text("# generator speed refactor\n")
    git("add", ".")
    git("commit", "-m", "tool only")
    assert build_mod.check_monograph_versions(base, root=tmp_path) == []

    # 2. Brand-new WIP monograph passes at initial version 0.1.0 without bumping.
    wip = tmp_path / "monographs" / "wip" / "new-wip"
    (wip / "chapters").mkdir(parents=True)
    (wip / "monograph.yaml").write_text("id: new-wip\nstatus: wip\nversion: '0.1.0'\ndate: '2026-12-05'\n")
    (wip / "chapters" / "01.tex").write_text("New WIP.\n")
    git("add", ".")
    git("commit", "-m", "add new wip")
    assert build_mod.check_monograph_versions(base, root=tmp_path) == []

    # 3. Editing existing monograph without version bump fails.
    (vol1 / "chapters" / "01.tex").write_text("Edited text.\n")
    git("add", ".")
    git("commit", "-m", "edit without bump")
    errs = build_mod.check_monograph_versions(base, root=tmp_path)
    assert len(errs) == 1 and "01-toy" in errs[0] and "0.1.0" in errs[0]

    # 4. Downgrading version still fails.
    (vol1 / "monograph.yaml").write_text("id: 01-toy\nstatus: series\nvolume: 1\nversion: '0.0.9'\ndate: '2026-12-05'\n")
    git("add", ".")
    git("commit", "-m", "downgrade")
    errs = build_mod.check_monograph_versions(base, root=tmp_path)
    assert len(errs) == 1 and "01-toy" in errs[0]

    # 5. Patch bump passes.
    (vol1 / "monograph.yaml").write_text("id: 01-toy\nstatus: series\nvolume: 1\nversion: '0.1.1'\ndate: '2026-12-05'\n")
    git("add", ".")
    git("commit", "-m", "patch bump")
    assert build_mod.check_monograph_versions(base, root=tmp_path) == []


@pytest.fixture(scope="module")
def _monograph_bg_versions(request, tmp_path_factory):
    """Run ``test_check_monograph_versions`` (18 git subprocesses in a temp dir) in a forked child
    overlapping with ``test_monograph_generated_files_up_to_date`` during full-module serial runs."""
    import os

    names = {item.originalname for item in request.session.items}
    if (
        "test_check_monograph_versions" not in names
        or "test_monograph_generated_files_up_to_date" not in names
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 2
    ):
        yield None
        return

    tmp_dir = tmp_path_factory.mktemp("monograph_versions")
    r_fd, w_fd = os.pipe()
    pid = os.fork()
    if pid == 0:
        import gc
        gc.disable()
        os.close(r_fd)
        err = ""
        try:
            _run_check_monograph_versions(tmp_dir)
        except BaseException as exc:
            err = f"{type(exc).__name__}: {exc}"
        try:
            if err:
                os.write(w_fd, err.encode("utf-8", errors="replace"))
        finally:
            os.close(w_fd)
            os._exit(1 if err else 0)
    os.close(w_fd)
    done: list[tuple[bool, str]] = []

    def _collect() -> None:
        if not done:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            done.append((status == 0, msg or f"worker exited with status {status}"))
        ok, msg = done[0]
        if not ok:
            raise AssertionError(msg)

    try:
        yield _collect
    finally:
        if not done:
            try:
                while os.read(r_fd, 65536):
                    pass
            finally:
                os.close(r_fd)
                os.waitpid(pid, 0)


@pytest.mark.integration
def test_monograph_generated_files_up_to_date(real_content, _monograph_bg_versions):
    import os

    def shared():
        """The generators' ``load_content()``: they only read the content, so the session's
        one load of the real content serves them all (and what they derive stays on it)."""
        return real_content

    def _check_one(mdir: Path) -> None:
        gen_path = mdir / "generate.py"
        gen = _load_generator(gen_path)
        if hasattr(gen, "load_content"):
            gen.load_content = shared
        expected = gen.build_all()
        gen_dir = mdir / "generated"
        for name, content in expected.items():
            path = gen_dir / name
            assert path.is_file(), f"Missing generated monograph file: {path}"
            assert path.read_text(encoding="utf-8") == content, (
                f"Stale monograph generated file {path.relative_to(REPO_ROOT)}; "
                f"run `uv run python {gen_path.relative_to(REPO_ROOT)}`"
            )

    mdirs = [mdir for _meta, mdir in _discover_monographs() if (mdir / "generate.py").is_file()]
    n_workers = min(4, len(mdirs), os.process_cpu_count() or 1)
    if n_workers <= 1 or not hasattr(os, "fork") or os.environ.get("PYTEST_XDIST_WORKER"):
        for mdir in mdirs:
            _check_one(mdir)
        return
    # Warm derived ZFC rows once before fork so children share them copy-on-write.
    from topology_by_example.content import prefetch_space_rows
    prefetch_space_rows(real_content, real_content.spaces)
    # Put the heaviest monographs on distinct workers.
    chunks = [mdirs[i::n_workers] for i in range(n_workers)]
    children: list[tuple[int, int]] = []
    for chunk in chunks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            err = ""
            try:
                for mdir in chunk:
                    _check_one(mdir)
            except BaseException as exc:
                err = f"{type(exc).__name__}: {exc}"
            try:
                if err:
                    os.write(w_fd, err.encode("utf-8", errors="replace"))
            finally:
                os.close(w_fd)
                os._exit(1 if err else 0)
        os.close(w_fd)
        children.append((pid, r_fd))
    errors: list[str] = []
    for pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        if status != 0:
            msg = b"".join(parts).decode("utf-8", errors="replace")
            errors.append(msg or f"worker exited with status {status}")
    if errors:
        raise AssertionError("; ".join(errors))


def test_monograph_sources_are_pure_ascii():
    bad = []
    for path in sorted(MONOGRAPHS_DIR.rglob("*")):
        if path.suffix not in {".tex", ".bib"}:
            continue
        data = path.read_bytes()
        if not data.isascii():
            bad.append(f"{path.relative_to(REPO_ROOT)}: {sum(b >= 128 for b in data)} non-ASCII byte(s)")
    assert not bad, "\n".join(bad)


def test_monograph_labels_and_citations_complete():
    for meta, mdir in _discover_monographs():
        chapters_dir = mdir / "chapters"
        gen_dir = mdir / "generated"
        all_text = "\n".join(p.read_text(encoding="utf-8") for p in sorted(chapters_dir.glob("*.tex")))

        app_spaces = gen_dir / "appendix_spaces.tex"
        if app_spaces.is_file():
            expected_spaces = set(re.findall(r"\\hyperref\[sp:([^\]]+)\]", app_spaces.read_text(encoding="utf-8")))
            found_spaces = Counter(re.findall(r"\\spacelabel\{([^}]+)\}", all_text))
            missing_spaces = sorted(expected_spaces - set(found_spaces))
            dup_spaces = sorted(k for k, v in found_spaces.items() if v > 1)
            assert not missing_spaces, f"{meta['id']}: missing \\spacelabel for spaces: {missing_spaces}"
            assert not dup_spaces, f"{meta['id']}: duplicate \\spacelabel definitions: {dup_spaces}"

        app_theorems = gen_dir / "appendix_theorems.tex"
        if app_theorems.is_file():
            expected_thms = set(re.findall(r"\\ref\{thm:([^}]+)\}", app_theorems.read_text(encoding="utf-8")))
            found_thms = Counter(re.findall(r"\\thmlabel\{([^}]+)\}", all_text))
            missing_thms = sorted(expected_thms - set(found_thms))
            dup_thms = sorted(k for k, v in found_thms.items() if v > 1)
            assert not missing_thms, f"{meta['id']}: missing \\thmlabel for theorems: {missing_thms}"
            assert not dup_thms, f"{meta['id']}: duplicate \\thmlabel definitions: {dup_thms}"

        bib_parts = []
        for bp in (gen_dir / "references.bib", mdir / "extra_refs.bib"):
            if bp.is_file():
                bib_parts.append(bp.read_text(encoding="utf-8"))
        bib_keys = bib_keys_of("\n".join(bib_parts))
        cited = cited_keys([all_text])
        missing_cites = sorted(cited - bib_keys)
        # the generated bibliography holds exactly the cited entries of data/sources/index.yaml
        gen_bib_keys = bib_keys_of((gen_dir / "references.bib").read_text(encoding="utf-8"))
        assert gen_bib_keys <= cited, f"{meta['id']}: uncited entries in references.bib: {sorted(gen_bib_keys - cited)}"
        assert not missing_cites, f"{meta['id']}: undefined citation key(s): {missing_cites}"


def test_check_monograph_versions(tmp_path, _monograph_bg_versions):
    """Any change to an existing monograph requires a strictly greater SemVer version."""
    if _monograph_bg_versions is not None:
        _monograph_bg_versions()
        return
    _run_check_monograph_versions(tmp_path)
