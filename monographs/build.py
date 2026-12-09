"""Series-aware build script for the Topology by Example monographs.

Discovers numbered volumes under monographs/*/monograph.yaml, companion works
under monographs/companions/*/monograph.yaml, and WIP monographs under
monographs/wip/*/monograph.yaml, runs each monograph's generate.py, compiles
LaTeX/BibTeX cleanly in work/monograph-build/<id>/, and verifies clean logs.
"""
from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MONOGRAPHS_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.yaml_load import safe_load_yaml


def parse_semver(version: str) -> tuple[int, int, int]:
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", str(version).strip())
    if not m:
        raise ValueError(f"Invalid semver version {version!r}; expected MAJOR.MINOR.PATCH")
    return int(m.group(1)), int(m.group(2)), int(m.group(3))


def check_monograph_versions(base_ref: str, *, root: Path = ROOT) -> list[str]:
    """Verify that any existing monograph modified since ``base_ref`` bumped its semver version."""
    diff = subprocess.run(
        ["git", "diff", "--name-only", base_ref, "HEAD", "--", "monographs"],
        cwd=root, capture_output=True, text=True, check=True,
    )
    changed_files = [line.strip() for line in diff.stdout.splitlines() if line.strip()]
    if not changed_files:
        return []

    monographs_root = root / "monographs"
    candidates = (
        sorted(monographs_root.glob("*/monograph.yaml"))
        + sorted((monographs_root / "companions").glob("*/monograph.yaml"))
        + sorted((monographs_root / "wip").glob("*/monograph.yaml"))
    )
    errors: list[str] = []
    for yml in candidates:
        mdir = yml.parent
        rel_dir = mdir.relative_to(root).as_posix()
        prefix = rel_dir + "/"
        # Pure generator-script refactors that leave all generated .tex/.bib outputs unchanged
        # do not alter the published monograph and need no version bump.
        touched = [f for f in changed_files if f.startswith(prefix) and f != prefix + "generate.py"]
        if not touched:
            continue

        rel_yml = yml.relative_to(root).as_posix()
        base_show = subprocess.run(
            ["git", "show", f"{base_ref}:{rel_yml}"],
            cwd=root, capture_output=True, text=True,
        )
        if base_show.returncode != 0:
            # Brand-new monograph not present in base_ref; initial version needs no bump.
            continue

        old_meta = safe_load_yaml(base_show.stdout)
        new_meta = safe_load_yaml(yml.read_text(encoding="utf-8"))
        old_ver_str = str(old_meta.get("version", ""))
        new_ver_str = str(new_meta.get("version", ""))
        try:
            old_ver = parse_semver(old_ver_str)
            new_ver = parse_semver(new_ver_str)
        except ValueError as exc:
            errors.append(f"{rel_dir}: {exc}")
            continue
        if new_ver <= old_ver:
            mid = new_meta.get("id", mdir.name)
            errors.append(
                f"{mid} ({rel_dir}) changed ({len(touched)} file(s)) without bumping "
                f"monograph.yaml version (base: {old_ver_str}, head: {new_ver_str}). "
                f"Bump version in {rel_yml} and re-run {rel_dir}/generate.py."
            )
    return errors


def _status_rank(status: str | None) -> int:
    if status == "series":
        return 0
    if status == "companion":
        return 1
    return 2


def discover_monographs() -> list[tuple[dict, Path]]:
    """Return all (metadata, directory) pairs ordered by (status, volume, id)."""
    found: list[tuple[dict, Path]] = []
    candidates = (
        sorted(MONOGRAPHS_DIR.glob("*/monograph.yaml"))
        + sorted((MONOGRAPHS_DIR / "companions").glob("*/monograph.yaml"))
        + sorted((MONOGRAPHS_DIR / "wip").glob("*/monograph.yaml"))
    )
    for yml in candidates:
        meta = safe_load_yaml(yml.read_text(encoding="utf-8"))
        found.append((meta, yml.parent))
    found.sort(key=lambda item: (_status_rank(item[0].get("status")),
                                 item[0].get("volume") or 9999,
                                 item[0].get("id", item[1].name)))
    return found


def run(cmd: list[str], cwd: Path, env: dict[str, str] | None = None) -> None:
    res = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, errors="replace")
    if res.returncode != 0:
        print(f"Command failed ({res.returncode}): {' '.join(cmd)}", file=sys.stderr)
        print(res.stdout[-4000:], file=sys.stderr)
        print(res.stderr[-2000:], file=sys.stderr)
        sys.exit(res.returncode)


def verify_log_and_aux(build_dir: Path, label: str) -> None:
    log_path = build_dir / "main.log"
    aux_path = build_dir / "main.aux"
    log = log_path.read_text(errors="replace")
    bad = re.findall(r"(?:LaTeX|Package cleveref) Warning: .*(?:undefined|multiply defined).*", log)
    if bad:
        print(f"[{label}] LaTeX log warnings:", file=sys.stderr)
        for line in bad:
            print("  " + line, file=sys.stderr)
        sys.exit(1)
    if aux_path.is_file():
        aux = aux_path.read_text(errors="replace")
        # Guard against cleveref shared-counter regression (e.g. prop:/lem:/con:/rem: recorded as [theorem])
        prefix_non_thm = ("prop:", "lem:", "cor:", "def:", "con:", "rem:", "oq:")
        bad_cref = []
        for name, env in re.findall(r"\\newlabel\{([^}]+)@cref\}\{\{\[([^\]]+)\]", aux):
            if name.startswith(prefix_non_thm) and env == "theorem":
                bad_cref.append(f"{name} -> [{env}]")
        if bad_cref:
            print(f"[{label}] cleveref shared-counter regression:", ", ".join(bad_cref[:10]), file=sys.stderr)
            sys.exit(1)


def build_one(meta: dict, mdir: Path, *, no_generate: bool, out_pdf: Path | None, check_log: bool) -> Path:
    mid = meta["id"]
    gen_script = mdir / "generate.py"
    if not no_generate and gen_script.is_file():
        run([sys.executable, str(gen_script)], cwd=ROOT)

    build_dir = ROOT / "work" / "monograph-build" / mid
    build_dir.mkdir(parents=True, exist_ok=True)

    tex_env = os.environ.copy()
    tex_env["TEXINPUTS"] = f"{mdir}:{MONOGRAPHS_DIR}:{tex_env.get('TEXINPUTS', '')}"
    bib_env = os.environ.copy()
    bib_env["BIBINPUTS"] = f"{mdir}:{mdir / 'generated'}:{bib_env.get('BIBINPUTS', '')}"

    pdflatex_base = [
        "pdflatex",
        "-interaction=nonstopmode",
        "-halt-on-error",
        f"-output-directory={build_dir}",
    ]
    pdflatex_draft = [*pdflatex_base, "-draftmode", "main.tex"]
    pdflatex_final = [*pdflatex_base, "main.tex"]
    run(pdflatex_draft, cwd=mdir, env=tex_env)
    run(["bibtex", "main"], cwd=build_dir, env=bib_env)
    run(pdflatex_draft, cwd=mdir, env=tex_env)
    run(pdflatex_final, cwd=mdir, env=tex_env)

    if check_log:
        verify_log_and_aux(build_dir, mid)

    pdf_src = build_dir / "main.pdf"
    out = out_pdf if out_pdf is not None else (build_dir / f"{mid}.pdf")
    out.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(pdf_src, out)
    print(f"Built {out} ({out.stat().st_size:,} bytes)")
    return out


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", nargs="?", default=None,
                        help="Monograph id (e.g. 01-separation-connectedness-covering); omit with --all")
    parser.add_argument("--all", action="store_true", help="Operate on all discovered monographs")
    parser.add_argument("--check", action="store_true",
                        help="Only verify that every target monograph's generated files are up to date")
    parser.add_argument("--check-versions-against", metavar="GIT_REF", default=None,
                        help="Verify that every existing monograph modified since GIT_REF bumped its version")
    parser.add_argument("--no-generate", action="store_true", help="Skip running generate.py")
    parser.add_argument("--no-check-log", action="store_true", help="Skip LaTeX warning/cleveref log check")
    parser.add_argument("--out", type=Path, default=None,
                        help="Output PDF path (only valid when building a single monograph)")
    parser.add_argument("--out-dir", type=Path, default=None,
                        help="Output directory receiving <id>.pdf for each built monograph")
    parser.add_argument("--jobs", type=int, default=None,
                        help="Maximum number of monographs to compile in parallel")
    args = parser.parse_args()

    if args.check_versions_against is not None:
        errors = check_monograph_versions(args.check_versions_against)
        if errors:
            for err in errors:
                print(err, file=sys.stderr)
            sys.exit(1)
        print(f"Monograph version check passed against {args.check_versions_against}.")
        return

    all_m = discover_monographs()
    if not all_m:
        print("No monographs found under monographs/.", file=sys.stderr)
        sys.exit(1)

    if args.all or args.target is None:
        selected = all_m
    else:
        selected = [(meta, d) for meta, d in all_m if meta["id"] == args.target or d.name == args.target]
        if not selected:
            avail = ", ".join(m["id"] for m, _ in all_m)
            print(f"Unknown monograph {args.target!r}. Available: {avail}", file=sys.stderr)
            sys.exit(1)

    if args.out is not None and len(selected) != 1:
        print("--out can only be used with a single monograph (use --out-dir for multiple).", file=sys.stderr)
        sys.exit(1)

    if args.check:
        for meta, mdir in selected:
            gen_script = mdir / "generate.py"
            if gen_script.is_file():
                run([sys.executable, str(gen_script), "--check"], cwd=ROOT)
                print(f"{meta['id']}: generated files up to date.")
        return

    def dest_for(meta: dict) -> Path | None:
        if args.out is not None:
            return args.out
        if args.out_dir is not None:
            return args.out_dir / f"{meta['id']}.pdf"
        return None

    jobs = args.jobs if args.jobs is not None else min(len(selected), os.cpu_count() or 1)
    if jobs <= 1 or len(selected) <= 1:
        for meta, mdir in selected:
            build_one(meta, mdir, no_generate=args.no_generate, out_pdf=dest_for(meta),
                      check_log=not args.no_check_log)
    else:
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            futs = [
                pool.submit(build_one, meta, mdir, no_generate=args.no_generate,
                            out_pdf=dest_for(meta), check_log=not args.no_check_log)
                for meta, mdir in selected
            ]
            for fut in futs:
                fut.result()


if __name__ == "__main__":
    main()
