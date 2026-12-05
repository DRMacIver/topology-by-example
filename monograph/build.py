"""Build script for the 30-property LaTeX monograph.

Regenerates data-backed LaTeX tables/appendices/bibliography (unless --no-generate),
runs pdflatex + bibtex + pdflatex + pdflatex in an isolated build directory,
and copies the resulting PDF to --out (default: work/monograph-build/monograph.pdf).
"""
from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MONOGRAPH_DIR = ROOT / "monograph"


def run(cmd: list[str], cwd: Path, env: dict[str, str] | None = None) -> None:
    res = subprocess.run(cmd, cwd=cwd, env=env, text=True, errors="replace", capture_output=True)
    if res.returncode != 0:
        sys.stderr.write(res.stdout[-4000:])
        sys.stderr.write(res.stderr[-4000:])
        raise RuntimeError(f"Command failed ({res.returncode}): {' '.join(cmd)}")


def build_pdf(build_dir: Path, out_pdf: Path, regenerate: bool = True) -> Path:
    if regenerate:
        run([sys.executable, str(MONOGRAPH_DIR / "generate.py")], cwd=ROOT)
    build_dir = build_dir.resolve()
    build_dir.mkdir(parents=True, exist_ok=True)

    pdflatex = [
        "pdflatex",
        "-interaction=nonstopmode",
        "-halt-on-error",
        f"-output-directory={build_dir}",
        "main.tex",
    ]
    run(pdflatex, cwd=MONOGRAPH_DIR)

    bib_env = os.environ.copy()
    bib_env["BIBINPUTS"] = f"{MONOGRAPH_DIR}:{MONOGRAPH_DIR / 'generated'}:"
    run(["bibtex", "main"], cwd=build_dir, env=bib_env)

    run(pdflatex, cwd=MONOGRAPH_DIR)
    run(pdflatex, cwd=MONOGRAPH_DIR)

    pdf_src = build_dir / "main.pdf"
    if not pdf_src.exists():
        raise RuntimeError(f"Expected compiled PDF at {pdf_src}")
    out_pdf = out_pdf.resolve()
    out_pdf.parent.mkdir(parents=True, exist_ok=True)
    if pdf_src != out_pdf:
        shutil.copy2(pdf_src, out_pdf)
    return out_pdf


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-dir", type=Path, default=ROOT / "work/monograph-build")
    parser.add_argument("--out", type=Path, default=ROOT / "work/monograph-build/monograph.pdf")
    parser.add_argument("--no-generate", action="store_true")
    args = parser.parse_args()
    pdf = build_pdf(args.build_dir, args.out, regenerate=not args.no_generate)
    print(f"Built {pdf} ({pdf.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
