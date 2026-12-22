"""Tests for incremental site builds (src/topology_by_example/site/incremental.py)."""
from __future__ import annotations

import os
from pathlib import Path

from topology_by_example.site.build import SiteConfig, build_site


def _make_paper(root: Path, *, paper_id: str, slug: str, version: str = "1.0.0") -> Path:
    num = paper_id.split("-")[-1]
    pdir = root / f"{num}-{slug}"
    pdir.mkdir(parents=True, exist_ok=True)
    rel_pdf = f"releases/{paper_id}-v{version}.pdf"
    (pdir / rel_pdf).parent.mkdir(parents=True, exist_ok=True)
    (pdir / rel_pdf).write_bytes(b"%PDF-1.4\n")
    (pdir / "paper.yaml").write_text(
        f'id: {paper_id}\nslug: {slug}\ntitle: "Sample {paper_id}"\nshort_title: "Sample {paper_id}"\n'
        f'version: "{version}"\ndate: "2026-12-17"\ndomain: "Topology"\n'
        f'models:\n  - "Test Model"\nlean_declarations:\n  - TopologyByExample.Sample.proved\n'
        f"abstract: 'Abstract for {paper_id}.'\n"
        f'versions:\n  - version: "{version}"\n    date: "2026-12-17"\n'
        f'    summary: "Initial."\n    pdf: "{rel_pdf}"\n',
        encoding="utf-8",
    )
    (pdir / "article.md").write_text(f"Article for {paper_id}.\n", encoding="utf-8")
    (pdir / "main.tex").write_text("\\documentclass{amsart}\n\\begin{document}Hi\\end{document}\n", encoding="utf-8")
    return pdir


def _make_minimal_content(cdir: Path) -> None:
    for sub in ("properties", "spaces", "theorems", "operators", "axioms", "slices", "problems", "families"):
        (cdir / sub).mkdir(parents=True, exist_ok=True)
    (cdir / "properties" / "p.md").write_text(
        "---\nname: P\nlean: P X\nforms:\n  predicate: is P\n  negation: is not P\n"
        "  plural: are P\n  plural_negation: are not P\n  adjective: P\n---\nProperty P.\n",
        encoding="utf-8",
    )
    (cdir / "spaces" / "s").mkdir(parents=True, exist_ok=True)
    (cdir / "spaces" / "s" / "index.md").write_text(
        "---\nname: S\nconstruction: base\nlean:\n  type: S\n---\nSpace S.\n",
        encoding="utf-8",
    )


def _bump_mtime(path: Path) -> None:
    st = path.stat()
    os.utime(path, ns=(st.st_atime_ns, st.st_mtime_ns + 2_000_000_000))


def test_incremental_build_noop_and_journal_only_rerender(tmp_path: Path):
    cdir = tmp_path / "content"
    _make_minimal_content(cdir)
    jdir = tmp_path / "journal"
    pdir = _make_paper(jdir, paper_id="TBE-J-00001", slug="sample", version="1.0.0")
    out = tmp_path / "_site"
    cache = tmp_path / "cache"
    cfg = SiteConfig(
        lean_dir=None,
        monographs_source_dir=None,
        open_problems_catalogue=None,
        open_problems_solutions=None,
        journal_dir=jdir,
    )

    # 1. Initial full build populates output and cache.
    res1 = build_site(out, cdir, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert (cache / "manifest.json").is_file()
    assert (cache / "site.pkl").is_file()
    assert (cache / "scans.pkl").is_file()
    space_page = out / "spaces" / "s.html"
    journal_page = out / "journal" / "00001" / "index.html"
    assert space_page.is_file() and journal_page.is_file()
    space_mtime = space_page.stat().st_mtime_ns
    journal_mtime = journal_page.stat().st_mtime_ns

    # 2. Immediate no-op build touches nothing.
    res2 = build_site(out, cdir, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert len(res2.pages) == len(res1.pages)
    assert space_page.stat().st_mtime_ns == space_mtime
    assert journal_page.stat().st_mtime_ns == journal_mtime

    # 3. Editing article.md re-renders journal pages only (leaves spaces/s.html untouched).
    (pdir / "article.md").write_text("Updated journal essay with $X_\\kappa$.\n", encoding="utf-8")
    _bump_mtime(pdir / "article.md")
    res3 = build_site(out, cdir, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert len(res3.pages) == len(res1.pages)
    assert "Updated journal essay" in journal_page.read_text(encoding="utf-8")
    assert space_page.stat().st_mtime_ns == space_mtime

    # 4. Adding a second paper changes the sidebar nav_sig, updating spaces/s.html too.
    _make_paper(jdir, paper_id="TBE-J-00002", slug="second", version="1.0.0")
    res4 = build_site(out, cdir, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert (out / "journal" / "00002" / "index.html").is_file()
    assert len(res4.pages) == len(res1.pages) + 1
    assert 'Journal <span class="nav-count">2</span>' in space_page.read_text(encoding="utf-8")

    # 5. Editing content/ invalidates base and rebuilds cleanly.
    s_index = cdir / "spaces" / "s" / "index.md"
    s_index.write_text(
        "---\nname: S\nconstruction: base\nlean:\n  type: S\n---\nUpdated space S prose.\n",
        encoding="utf-8",
    )
    _bump_mtime(s_index)
    build_site(out, cdir, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert "Updated space S prose." in space_page.read_text(encoding="utf-8")


def test_incremental_cache_serializes_with_native_solver_caches(tmp_path: Path):
    """Populated native solver/projector/propagator caches on Content and TheoryCNF must not
    break incremental site cache pickling (save_cache)."""
    import pickle

    from topology_by_example import profile_dag, reconstruction, slices
    from topology_by_example.content import load_content

    fixture = Path(__file__).parent / "fixtures" / "content"
    c = load_content(fixture)
    for sl in c.slices.values():
        if sl.sparse is None:
            slices.check_slice(c, sl)
            break
    reconstruction._canonical_unit_propagator(c)
    theory = profile_dag.extract_theory_cnf(c)
    theory._get_native_zfc_sat()
    theory._get_native_zfc_counter()
    with profile_dag.OperatorEngine(c, theory) as eng:
        for arity in eng._theory_copies:
            eng._theory_solver(arity)

    restored_theory = pickle.loads(pickle.dumps(theory))
    assert restored_theory.all_props == theory.all_props

    out = tmp_path / "_site"
    cache = tmp_path / "cache"
    cfg = SiteConfig(
        lean_dir=None,
        monographs_source_dir=None,
        open_problems_catalogue=None,
        open_problems_solutions=None,
        journal_dir=None,
    )
    res1 = build_site(out, fixture, cfg, with_sources=False, incremental=True, cache_dir=cache, content=c)
    assert (cache / "site.pkl").is_file()
    res2 = build_site(out, fixture, cfg, with_sources=False, incremental=True, cache_dir=cache)
    assert len(res2.pages) == len(res1.pages)
    assert len(res2.site.c.spaces) == len(res1.site.c.spaces)
