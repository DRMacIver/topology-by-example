"""Build, validate, and release-check articles for the Topology by Example journal.

Compiles LaTeX/BibTeX sources under ``journal/<NNNNN>-<slug>/main.tex`` in
``work/journal-build/<ID>/`` and verifies clean logs. With ``--release``, copies
the compiled PDF to ``journal/<NNNNN>-<slug>/releases/<ID>-v<VERSION>.pdf``.
"""
from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JOURNAL_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.journal import (
    JournalError,
    JournalPaper,
    check_journal_releases,
    discover_journal_papers,
)


def _run(cmd: list[str], cwd: Path, env: dict[str, str] | None = None) -> None:
    res = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, errors="replace")
    if res.returncode != 0:
        print(f"Command failed ({res.returncode}): {' '.join(cmd)}", file=sys.stderr)
        print(res.stdout[-4000:], file=sys.stderr)
        print(res.stderr[-2000:], file=sys.stderr)
        sys.exit(res.returncode)


def check_log(log_path: Path, paper_id: str) -> None:
    text = log_path.read_text(encoding="utf-8", errors="replace")
    fatal_patterns = [
        r"^! ",
        r"LaTeX Warning: Reference .* undefined",
        r"LaTeX Warning: Citation .* undefined",
        r"LaTeX Warning: There were undefined references",
        r"LaTeX Warning: Label\(s\) may have changed",
        r"LaTeX Warning: There were multiply-defined labels",
    ]
    problems: list[str] = []
    for pat in fatal_patterns:
        for m in re.finditer(pat, text, flags=re.MULTILINE):
            line = text[m.start() : text.find("\n", m.start())]
            problems.append(line)
    if problems:
        print(f"[{paper_id}] LaTeX log problems:", file=sys.stderr)
        for p in problems[:25]:
            print(f"  {p}", file=sys.stderr)
        sys.exit(1)


def build_paper(paper: JournalPaper, *, release: bool = False) -> Path:
    build_dir = ROOT / "work" / "journal-build" / paper.id
    if build_dir.exists():
        shutil.rmtree(build_dir)
    build_dir.mkdir(parents=True)

    # Copy paper sources and shared preamble into an isolated build directory.
    shutil.copy2(JOURNAL_DIR / "preamble.tex", build_dir / "preamble.tex")
    for item in paper.source_dir.iterdir():
        if item.name == "releases" or item.name.startswith("."):
            continue
        dst = build_dir / item.name
        if item.is_dir():
            shutil.copytree(item, dst)
        else:
            shutil.copy2(item, dst)

    env = os.environ.copy()
    env["TEXINPUTS"] = f"{build_dir}{os.pathsep}{JOURNAL_DIR}{os.pathsep}" + env.get("TEXINPUTS", "")
    pdflatex = ["pdflatex", "-interaction=nonstopmode", "-halt-on-error", "main.tex"]

    _run(pdflatex, cwd=build_dir, env=env)
    aux_text = (build_dir / "main.aux").read_text(encoding="utf-8", errors="replace")
    if r"\bibdata{" in aux_text:
        _run(["bibtex", "main"], cwd=build_dir, env=env)
        _run(pdflatex, cwd=build_dir, env=env)
    _run(pdflatex, cwd=build_dir, env=env)
    # Run one extra pass if labels changed.
    log_text = (build_dir / "main.log").read_text(encoding="utf-8", errors="replace")
    if "Rerun to get cross-references right" in log_text or "Label(s) may have changed" in log_text:
        _run(pdflatex, cwd=build_dir, env=env)

    check_log(build_dir / "main.log", paper.id)
    pdf_out = build_dir / "main.pdf"
    if not pdf_out.is_file():
        raise JournalError(f"[{paper.id}] build succeeded but {pdf_out} is missing")

    if release:
        rel_path = paper.source_dir / paper.latest_release.pdf
        rel_path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(pdf_out, rel_path)
        print(f"[{paper.id}] wrote release PDF: {rel_path.relative_to(ROOT)}")
        return rel_path

    print(f"[{paper.id}] built cleanly: {pdf_out.relative_to(ROOT)}")
    return pdf_out


def _match_papers(papers: list[JournalPaper], selectors: list[str]) -> list[JournalPaper]:
    if not selectors:
        return papers
    out: list[JournalPaper] = []
    for sel in selectors:
        norm = sel.strip()
        hits = [
            p for p in papers
            if norm in (p.id, p.number, p.slug, p.dir_name)
        ]
        if not hits:
            raise JournalError(f"Unknown journal paper selector: {sel!r}")
        for h in hits:
            if h not in out:
                out.append(h)
    return out


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("papers", nargs="*", help="Paper IDs, numbers, or directory names to build")
    ap.add_argument("--all", action="store_true", help="Build all discovered journal papers")
    ap.add_argument("--release", action="store_true",
                    help="Copy built PDF into journal/<dir>/releases/<ID>-v<VER>.pdf (run right before merge)")
    ap.add_argument("--check", action="store_true",
                    help="Validate all paper.yaml manifests and verify release PDFs exist")
    ap.add_argument("--check-releases", action="store_true",
                    help="Verify release PDF immutability and version bumps against --base")
    ap.add_argument("--base", default="origin/main", help="Git base ref for --check-releases")
    args = ap.parse_args(argv)

    if args.check_releases:
        errs = check_journal_releases(args.base, root=ROOT)
        if errs:
            for e in errs:
                print(f"ERROR: {e}", file=sys.stderr)
            return 1
        print("Journal release immutability and version checks passed.")
        return 0

    try:
        papers = discover_journal_papers(JOURNAL_DIR, require_pdfs=args.check)
    except JournalError as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1

    if args.check:
        print(f"Validated {len(papers)} journal paper(s).")
        return 0

    if not args.all and not args.papers:
        ap.error("Specify paper ID(s), --all, --check, or --check-releases")

    targets = papers if args.all else _match_papers(papers, args.papers)
    for paper in targets:
        build_paper(paper, release=args.release)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
