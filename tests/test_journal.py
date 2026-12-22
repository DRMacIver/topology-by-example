"""Unit and integration tests for the Topology by Example journal."""
from __future__ import annotations

import subprocess
from pathlib import Path

import pytest

from topology_by_example.journal import (
    JournalError,
    check_journal_releases,
    discover_journal_papers,
    load_journal_paper,
    parse_paper_id,
    parse_semver,
)
from topology_by_example.site.build import SiteConfig, build_site


def _make_paper(
    root: Path,
    *,
    paper_id: str = "TBE-J-00001",
    slug: str = "sample-paper",
    version: str = "1.0.0",
    date: str = "2026-12-17",
    extra_versions: list[tuple[str, str, str]] | None = None,
    write_pdfs: bool = True,
) -> Path:
    num = paper_id.split("-")[-1]
    pdir = root / f"{num}-{slug}"
    pdir.mkdir(parents=True, exist_ok=True)
    versions = [(version, date, "Current release.")]
    if extra_versions:
        versions.extend(extra_versions)

    ver_lines = []
    for v, d, s in versions:
        rel_pdf = f"releases/{paper_id}-v{v}.pdf"
        ver_lines.append(
            f'  - version: "{v}"\n'
            f'    date: "{d}"\n'
            f'    summary: "{s}"\n'
            f'    pdf: "{rel_pdf}"\n'
        )
        if write_pdfs:
            pdf_path = pdir / rel_pdf
            pdf_path.parent.mkdir(parents=True, exist_ok=True)
            pdf_path.write_bytes(f"%PDF-1.4\n% {paper_id} v{v}\n".encode("ascii"))

    (pdir / "paper.yaml").write_text(
        f'id: {paper_id}\n'
        f'slug: {slug}\n'
        f'title: "A Sample Journal Theorem"\n'
        f'short_title: "Sample theorem"\n'
        f'version: "{version}"\n'
        f'date: "{date}"\n'
        f'domain: "General Topology"\n'
        f'models:\n'
        f'  - "Test Model"\n'
        f'contributors:\n'
        f'  - name: "Ada Example"\n'
        f'    github: "adaexample"\n'
        f'    role: "Contributed the solution"\n'
        f'open_problems:\n'
        f'  - TBE-OP-0001\n'
        f'spaces: []\n'
        f'lean_declarations:\n'
        f'  - TopologyByExample.Sample.proved\n'
        "abstract: 'A concise abstract with $X_\\kappa$ and $C_p([0,1])$. '\n"
        f'novelty_note: "Checked against the sample literature."\n'
        f'versions:\n' + "".join(ver_lines),
        encoding="utf-8",
    )
    (pdir / "article.md").write_text(
        "This is a short contextualising article about the theorem.\n",
        encoding="utf-8",
    )
    (pdir / "main.tex").write_text(
        "\\documentclass{amsart}\n\\begin{document}\nHello.\n\\end{document}\n",
        encoding="utf-8",
    )
    return pdir


def test_parse_helpers():
    assert parse_paper_id("TBE-J-00001") == "00001"
    assert parse_semver("1.2.3") == (1, 2, 3)
    with pytest.raises(JournalError):
        parse_paper_id("00001")
    with pytest.raises(JournalError):
        parse_semver("1.2")


def test_load_and_discover_journal_papers(tmp_path: Path):
    _make_paper(
        tmp_path,
        paper_id="TBE-J-00002",
        slug="second-paper",
        version="1.1.0",
        date="2026-12-18",
        extra_versions=[("1.0.0", "2026-12-17", "Initial release.")],
    )
    _make_paper(tmp_path, paper_id="TBE-J-00001", slug="first-paper")

    papers = discover_journal_papers(tmp_path, require_pdfs=True)
    assert [p.id for p in papers] == ["TBE-J-00001", "TBE-J-00002"]
    assert papers[1].latest_release.version == "1.1.0"
    assert [r.version for r in papers[1].versions] == ["1.1.0", "1.0.0"]
    bib = papers[0].bibtex()
    assert "@article{TBE-J-00001," in bib
    assert "author  = {{Test Model}}," in bib
    assert "Ada Example" in bib
    assert "not involved in authoring the paper" in bib
    assert "TBE-J-00001" in papers[0].plain_citation()


def test_missing_pdf_rejected_when_required(tmp_path: Path):
    pdir = _make_paper(tmp_path, write_pdfs=False)
    paper = load_journal_paper(pdir / "paper.yaml", require_pdfs=False)
    assert paper.pdf_href is None
    with pytest.raises(JournalError, match="missing release PDF"):
        load_journal_paper(pdir / "paper.yaml", require_pdfs=True)


def _git(cwd: Path, *args: str) -> str:
    import os

    env = {
        "GIT_AUTHOR_NAME": "Test",
        "GIT_AUTHOR_EMAIL": "test@example.com",
        "GIT_COMMITTER_NAME": "Test",
        "GIT_COMMITTER_EMAIL": "test@example.com",
        "GIT_CONFIG_NOSYSTEM": "1",
        "GIT_CONFIG_GLOBAL": "/dev/null",
        "PATH": os.environ.get("PATH", ""),
    }
    res = subprocess.run(["git", *args], cwd=cwd, capture_output=True, text=True, check=True, env=env)
    return res.stdout.strip()


def test_check_journal_releases_immutability_and_versioning(tmp_path: Path):
    _git(tmp_path, "init")

    jdir = tmp_path / "journal"
    pdir = _make_paper(jdir, paper_id="TBE-J-00001", slug="sample", version="1.0.0")
    _git(tmp_path, "add", ".")
    _git(tmp_path, "commit", "-m", "Initial paper v1.0.0")
    base = _git(tmp_path, "rev-parse", "HEAD")

    # Unchanged branch passes.
    assert check_journal_releases(base, root=tmp_path) == []

    # Site-index metadata-only change (e.g. adding summary to paper.yaml) passes without bump.
    orig_yaml = (pdir / "paper.yaml").read_text(encoding="utf-8")
    (pdir / "paper.yaml").write_text(orig_yaml + 'summary: "Short index summary."\n', encoding="utf-8")
    _git(tmp_path, "add", ".")
    _git(tmp_path, "commit", "-m", "Add index summary")
    assert check_journal_releases(base, root=tmp_path) == []

    # Modifying main.tex without bumping version fails.
    (pdir / "main.tex").write_text("% edited\n", encoding="utf-8")
    _git(tmp_path, "add", ".")
    _git(tmp_path, "commit", "-m", "Edit without bump")
    errs = check_journal_releases(base, root=tmp_path)
    assert any("without bumping" in e for e in errs)

    # Modifying an existing release PDF fails even with a version bump.
    (pdir / "releases" / "TBE-J-00001-v1.0.0.pdf").write_bytes(b"%PDF-1.4\n% tampered\n")
    _git(tmp_path, "add", ".")
    _git(tmp_path, "commit", "-m", "Tamper old PDF")
    errs = check_journal_releases(base, root=tmp_path)
    assert any("Immutable journal release PDF" in e for e in errs)

    # Restore v1.0.0 PDF, bump to v1.0.1, keep v1.0.0 in versions, and add v1.0.1 PDF -> passes.
    _git(tmp_path, "checkout", base, "--", "journal/00001-sample/releases/TBE-J-00001-v1.0.0.pdf")
    _make_paper(
        jdir,
        paper_id="TBE-J-00001",
        slug="sample",
        version="1.0.1",
        date="2026-12-18",
        extra_versions=[("1.0.0", "2026-12-17", "Initial release.")],
        write_pdfs=False,
    )
    (pdir / "releases" / "TBE-J-00001-v1.0.1.pdf").write_bytes(b"%PDF-1.4\n% v1.0.1\n")
    _git(tmp_path, "add", ".")
    _git(tmp_path, "commit", "-m", "Release v1.0.1")
    assert check_journal_releases(base, root=tmp_path) == []


def test_site_builds_journal_pages_and_archives_old_pdfs(tmp_path: Path):
    # Minimal synthetic content directory
    cdir = tmp_path / "content"
    for sub in ("properties", "spaces", "theorems", "operators", "axioms", "slices", "problems", "families"):
        (cdir / sub).mkdir(parents=True)
    (cdir / "properties" / "p.md").write_text(
        "---\nname: P\nlean: P X\nforms:\n  predicate: is P\n  negation: is not P\n"
        "  plural: are P\n  plural_negation: are not P\n  adjective: P\n---\nProperty P.\n",
        encoding="utf-8",
    )
    (cdir / "spaces" / "s").mkdir(parents=True)
    (cdir / "spaces" / "s" / "index.md").write_text(
        "---\nname: S\nconstruction: base\nlean:\n  type: S\n---\nSpace S.\n",
        encoding="utf-8",
    )

    jdir = tmp_path / "journal"
    _make_paper(
        jdir,
        paper_id="TBE-J-00001",
        slug="sample",
        version="1.1.0",
        date="2026-12-18",
        extra_versions=[("1.0.0", "2026-12-17", "Initial release.")],
    )

    out = tmp_path / "_site"
    build_site(
        out,
        cdir,
        SiteConfig(
            lean_dir=None,
            monographs_source_dir=None,
            open_problems_catalogue=None,
            open_problems_solutions=None,
            journal_dir=jdir,
        ),
        with_sources=False,
    )

    idx = (out / "journal" / "index.html").read_text(encoding="utf-8")
    page = (out / "journal" / "00001" / "index.html").read_text(encoding="utf-8")
    assert "TBE-J-00001" in idx
    assert "A Sample Journal Theorem" in idx
    assert 'class="math"' in idx
    assert "MathJax" in idx
    assert "Ada Example" in page
    assert "TBE-J-00001-v1.1.0.pdf" in page
    assert "TBE-J-00001-v1.0.0.pdf" in page
    assert (out / "journal" / "00001" / "TBE-J-00001-v1.1.0.pdf").is_file()
    assert (out / "journal" / "00001" / "TBE-J-00001-v1.0.0.pdf").is_file()
    assert (out / "journal" / "00001" / "TBE-J-00001.bib").is_file()
    assert (out / "journal" / "00001" / "TBE-J-00001-v1.1.0.bib").is_file()
    assert (out / "journal" / "00001" / "TBE-J-00001-v1.0.0.bib").is_file()
    assert (out / "journal" / "topology-by-example.bib").is_file()
    bib_text = (out / "journal" / "00001" / "TBE-J-00001.bib").read_text(encoding="utf-8")
    assert "@article{TBE-J-00001," in bib_text
    assert "Version 1.1.0" in bib_text
    old_bib_text = (out / "journal" / "00001" / "TBE-J-00001-v1.0.0.bib").read_text(encoding="utf-8")
    assert "Version 1.0.0" in old_bib_text


def test_repo_journal_manifests_and_pdfs_valid():
    repo_root = Path(__file__).resolve().parents[1]
    papers = discover_journal_papers(repo_root / "journal", require_pdfs=True)
    assert len(papers) >= 10
    assert [p.id for p in papers[:3]] == ["TBE-J-00001", "TBE-J-00002", "TBE-J-00003"]


def test_journal_auto_links_open_problem_mentions(tmp_path):
    """Mentions of TBE-OP-XXXX in journal articles and novelty notes link to the problem page."""
    from types import SimpleNamespace
    from markupsafe import Markup
    from topology_by_example.site.build import Site

    fake_site = SimpleNamespace(
        catalogue=SimpleNamespace(
            by_id={"TBE-OP-0021": SimpleNamespace(page_path="problems/tbe-op-0021.html")}
        )
    )
    fake_site.journal_problem_entry = lambda pid: fake_site.catalogue.by_id.get(pid)

    out = Site._link_open_problems(
        fake_site,
        Markup('<p>Settles TBE-OP-0021 and keeps <a href="x">TBE-OP-0021</a> and TBE-OP-9999.</p>'),
        "../../",
    )
    assert '<a href="../../problems/tbe-op-0021.html">TBE-OP-0021</a>' in out
    assert '<a href="x">TBE-OP-0021</a>' in out
    assert "TBE-OP-9999." in out


def _install_bg_journal_release_check() -> None:
    """Overlap the multi-subprocess git test with the site-build and repo-manifest tests."""
    import functools as _ft
    import gc as _gc
    import json as _json
    import os as _os
    import traceback as _tb

    g = globals()
    orig_fn = g["test_check_journal_releases_immutability_and_versioning"]
    state: dict[str, object] = {"proc": None, "result": None}

    def _collect() -> tuple[bool, str] | None:
        if state["result"] is not None:
            return state["result"]
        proc = state["proc"]
        if proc is None:
            return None
        pid, r_fd = proc
        parts = []
        while data := _os.read(r_fd, 65536):
            parts.append(data)
        _os.close(r_fd)
        _, status = _os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            parsed = _json.loads(raw)
            res = (bool(parsed[0]), str(parsed[1]))
        except Exception:
            res = (False, raw or f"worker exited with status {status}")
        state["proc"] = None
        state["result"] = res
        return res

    @_ft.wraps(orig_fn)
    def _wrapped(tmp_path: Path):
        res = _collect()
        if res is not None:
            ok, err = res
            if not ok:
                raise AssertionError(err)
            return None
        return orig_fn(tmp_path)

    g["test_check_journal_releases_immutability_and_versioning"] = _wrapped

    @pytest.fixture(scope="module", autouse=True)
    def _bg_journal_release_check(request, tmp_path_factory):
        selected = [
            item.originalname
            for item in request.session.items
            if item.fspath.basename == "test_journal.py"
        ]
        if (
            "test_check_journal_releases_immutability_and_versioning" not in selected
            or len(selected) < 3
            or (_os.process_cpu_count() or 1) < 2
            or not hasattr(_os, "fork")
            or _os.environ.get("PYTEST_XDIST_WORKER")
        ):
            state["proc"] = None
            state["result"] = None
            yield
            return
        tdir = tmp_path_factory.mktemp("journal_git_bg")
        _gc.freeze()
        r_fd, w_fd = _os.pipe()
        pid = _os.fork()
        if pid == 0:
            _gc.disable()
            _os.close(r_fd)
            try:
                orig_fn(tdir)
                payload = _json.dumps([True, ""]).encode("utf-8")
            except BaseException:
                payload = _json.dumps([False, _tb.format_exc()]).encode("utf-8")
            view = memoryview(payload)
            while view:
                n = _os.write(w_fd, view)
                view = view[n:]
            _os.close(w_fd)
            _os._exit(0)
        _os.close(w_fd)
        state["proc"] = (pid, r_fd)
        state["result"] = None
        try:
            yield
        finally:
            if state["proc"] is not None:
                _collect()
            state["proc"] = None
            state["result"] = None

    g["_bg_journal_release_check"] = _bg_journal_release_check


_install_bg_journal_release_check()
