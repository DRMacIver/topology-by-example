"""Python driver for the Rust ``tbe-frontier`` evaluation-dataset toolkit.

Provides composable steps for agent-in-the-loop dataset development:
  export-inputs   Compile live KB JSON, pair_coverage supplemental profiles/clauses,
                  catalogue exclusions, and per-property Lean/prose metadata.
  run             Build (if needed) and invoke ``rust/target/release/tbe-frontier``.
  typecheck-lean  Batch-typecheck all Lean 4 statements in an exported ``questions.jsonl``.
  pack-tarball    Create a deterministic gzip tarball and print/write its SHA-256 checksum.
  shadow-from-codex  Convert the extracted Codex seed JSON into a ``ShadowOverlay`` JSON file.
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tarfile
from typing import Any

from . import REPO_ROOT
from . import pair_coverage as pc
from .content import CONDITION_TRANSFERS, Content, load_content
from .content_lean import LEAN_DIR, _lit, needed_hand_written_modules
from .open_problems import DEFAULT_CATALOGUE_PATH
from .query_kb import compile_kb_json
from .reconstruction import EXISTS, compact, generated_targets, synthesize_existence_prop

BIN_PATH = REPO_ROOT / "rust" / "target" / "release" / "tbe-frontier"


def _extract_definition_prose(body: str) -> str:
    """Extract the opening definition paragraph from a property markdown body."""
    text = body.strip()
    m = re.search(r"##\s+Definition\s*\n+(.*?)(?:\n##\s+|\Z)", text, flags=re.DOTALL)
    chunk = m.group(1).strip() if m else text
    # Keep up to the first two paragraphs, capped for readability.
    paras = [p.strip() for p in re.split(r"\n\s*\n", chunk) if p.strip()]
    out = "\n\n".join(paras[:2])
    return out


def export_property_metadata(content: Content) -> dict[str, dict[str, Any]]:
    """Build per-property prose and Lean 4 metadata keyed by property id."""
    meta: dict[str, dict[str, Any]] = {}
    for pid, prop in sorted(content.properties.items()):
        lean_pos = ""
        lean_neg = ""
        lean_mods: list[str] = []
        if prop.lean:
            try:
                lean_pos = compact(synthesize_existence_prop(content, [(pid, True)])).removeprefix(EXISTS)
                lean_neg = compact(synthesize_existence_prop(content, [(pid, False)])).removeprefix(EXISTS)
                expr_text = "\n".join([_lit(content, pid, True, "X"), _lit(content, pid, False, "X")])
                lean_mods = sorted(set(needed_hand_written_modules(expr_text, LEAN_DIR)))
            except Exception:
                lean_pos = ""
                lean_neg = ""
                lean_mods = []
        forms = getattr(prop, "forms", None)
        phrase_pos = getattr(forms, "predicate", "") if forms else ""
        phrase_neg = getattr(forms, "negation", "") if forms else ""
        meta[pid] = {
            "id": pid,
            "name": prop.name,
            "definition_prose": _extract_definition_prose(getattr(prop, "body", "")),
            "lean_expr": prop.lean or "",
            "lean_pos": lean_pos,
            "lean_neg": lean_neg,
            "lean_modules": lean_mods,
            "phrase_pos": phrase_pos,
            "phrase_neg": phrase_neg,
            "role": prop.role,
        }
    return meta


def export_extra_pool(content: Content) -> dict[str, Any]:
    """Export supplemental ZFC profiles, solved catalogue facts, study recipes, and exclusions."""
    variables, base_rules = pc.canonical_rules(content)
    inv_var = {v: p for p, v in variables.items()}
    profiles = dict(pc.named_profiles(content))

    guards: dict[str, list[tuple[str, list[int]]]] = {"": [], "ch": []}
    extra_clauses: list[list[tuple[str, bool]]] = []
    forbidden_dir = REPO_ROOT / "notes" / "forbidden-triples"
    if forbidden_dir.is_dir():
        guards = pc.supplemental_rules(variables, profiles, forbidden_dir)
        for _label, clause in guards.get("", ()):
            extra_clauses.append([(inv_var[abs(l)], l > 0) for l in clause if abs(l) in inv_var])

    cat_rules: list[tuple[str, list[int]]] = []
    pc.catalogue_evidence(content, variables, profiles, cat_rules)
    for _label, clause in cat_rules:
        extra_clauses.append([(inv_var[abs(l)], l > 0) for l in clause if abs(l) in inv_var])

    # Add unconditional study recipes evaluated through pair_coverage.
    study_recipes = pc.recipes(content).get((), set())
    if study_recipes:
        theory = pc._joint_theory(content, variables, base_rules + cat_rules, guards)
        try:
            recipe_profs = pc.constructions(content, theory, profiles, study_recipes)
            profiles.update(recipe_profs)
        finally:
            theory.close()

    named_ids = set(content.spaces)
    extra_profiles = []
    for pid, facts in sorted(profiles.items()):
        extra_profiles.append({
            "id": pid,
            "is_named": pid in named_ids,
            "lits": sorted([(p, bool(v)) for p, v in facts]),
            "conds": [],
        })

    # Collect exact catalogue existence queries to exclude from mining.
    excluded_queries: list[list[tuple[str, bool]]] = []
    if DEFAULT_CATALOGUE_PATH.is_file():
        cat_data = json.loads(DEFAULT_CATALOGUE_PATH.read_text(encoding="utf-8"))
        rows, _cells, _ = generated_targets(content, cat_data.get("problems", ()))
        for _qid, facts in sorted(rows.items()):
            excluded_queries.append(sorted([(p, bool(v)) for p, v in facts]))

    condition_transfers = [
        {"operator": op, "condition": cid, "rule": rule}
        for (cid, op), rule in sorted(CONDITION_TRANSFERS.items())
        if rule in {"always", "all", "any"}
    ]

    return {
        "extra_profiles": extra_profiles,
        "extra_clauses": extra_clauses,
        "excluded_queries": excluded_queries,
        "condition_transfers": condition_transfers,
    }


def export_inputs(out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    content = load_content()
    kb_json = compile_kb_json(content)
    (out_dir / "kb.json").write_text(kb_json, encoding="utf-8")
    extra = export_extra_pool(content)
    (out_dir / "extra_pool.json").write_text(json.dumps(extra) + "\n", encoding="utf-8")
    prop_meta = export_property_metadata(content)
    (out_dir / "property_metadata.json").write_text(
        json.dumps(prop_meta, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print(
        f"exported inputs to {out_dir}: "
        f"{len(content.properties)} props, {len(extra['extra_profiles'])} extra profiles, "
        f"{len(extra['extra_clauses'])} extra clauses, {len(extra['excluded_queries'])} excluded queries",
        flush=True,
    )


def convert_codex_seed(seed_path: Path, out_path: Path) -> None:
    """Convert extracted ``codex_shadow_seed.json`` into native ``ShadowOverlay`` JSON."""
    raw = json.loads(seed_path.read_text(encoding="utf-8"))
    rules = []
    for r in raw.get("rules", ()):
        rules.append({
            "id": f"{r['source']}:{r['id']}".replace("/", "_").replace(".json", ""),
            "group": str(r.get("group", "")),
            "name": str(r.get("name", "")),
            "status": "draft",
            "hypotheses": [[p, bool(v)] for p, v in r["hypotheses"]],
            "conclusion": [r["conclusion"][0], bool(r["conclusion"][1])],
            "source": str(r.get("source", "")),
            "rationale": str(r.get("raw_rule", "")),
        })
    spaces = []
    for sp in raw.get("spaces", ()):
        spaces.append({
            "id": f"{sp['source']}:{sp['id']}".replace("/", "_").replace(".json", ""),
            "name": str(sp.get("name", "")),
            "status": "draft",
            "facts": [[p, bool(v)] for p, v in sp["facts"]],
            "extra": [[p, bool(v)] for p, v in sp.get("extra", ())],
            "source": str(sp.get("source", "")),
            "rationale": "",
        })
    overlay = {"rules": rules, "spaces": spaces}
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(overlay, indent=2) + "\n", encoding="utf-8")
    print(f"converted {len(rules)} rules and {len(spaces)} spaces -> {out_path}", flush=True)


def ensure_binary(rebuild: bool = False) -> Path:
    if rebuild or not BIN_PATH.is_file():
        subprocess.run(
            ["cargo", "build", "--release", "--manifest-path", str(REPO_ROOT / "rust" / "Cargo.toml"), "-p", "tbe-frontier"],
            check=True,
        )
    return BIN_PATH


def pack_deterministic_tarball(src_dir: Path, out_tarball: Path, archive_root: str | None = None) -> str:
    """Create a deterministic ``.tar.gz`` archive and return its SHA-256 hex digest."""
    if not src_dir.is_dir():
        raise FileNotFoundError(f"source directory not found: {src_dir}")
    root_name = archive_root or src_dir.name
    out_tarball.parent.mkdir(parents=True, exist_ok=True)

    rel_files = sorted(
        p.relative_to(src_dir)
        for p in src_dir.rglob("*")
        if p.is_file()
    )
    buf = io.BytesIO()
    with tarfile.open(fileobj=buf, mode="w", format=tarfile.GNU_FORMAT) as tf:
        for rel in rel_files:
            full = src_dir / rel
            data = full.read_bytes()
            ti = tarfile.TarInfo(name=f"{root_name}/{rel.as_posix()}")
            ti.size = len(data)
            ti.mtime = 0
            ti.uid = 0
            ti.gid = 0
            ti.uname = ""
            ti.gname = ""
            ti.mode = 0o644
            tf.addfile(ti, io.BytesIO(data))

    raw_tar = buf.getvalue()
    gz_buf = io.BytesIO()
    with gzip.GzipFile(filename="", mode="wb", fileobj=gz_buf, compresslevel=9, mtime=0) as gz:
        gz.write(raw_tar)
    payload = gz_buf.getvalue()
    out_tarball.write_bytes(payload)
    digest = hashlib.sha256(payload).hexdigest()
    return digest


def typecheck_questions_lean(questions_jsonl: Path, work_dir: Path, chunk_size: int = 500) -> int:
    """Generate temporary scratch ``.lean`` files and typecheck every ``lean_statement`` via ``lake env lean``."""
    work_dir.mkdir(parents=True, exist_ok=True)
    rows = [json.loads(line) for line in questions_jsonl.read_text(encoding="utf-8").splitlines() if line.strip()]
    all_imports: set[str] = {"TopologyByExample.OpenProblems.Definitions"}
    for row in rows:
        for m in row.get("lean_imports", ()):
            all_imports.add(m)
    import_block = "\n".join(f"import {m}" for m in sorted(all_imports))

    lean_files: list[Path] = []
    for ci in range(0, len(rows), chunk_size):
        chunk = rows[ci : ci + chunk_size]
        lines = [
            import_block,
            "",
            "open Set Filter Topology TopologicalSpace",
            "open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory",
            "open TopologyByExample.OpenProblems",
            "open scoped Cardinal",
            "",
        ]
        for row in chunk:
            name = re.sub(r"[^A-Za-z0-9_]", "_", row["id"])
            lines.append(f"def check_{name} : Prop :=")
            lines.append(f"  {row['lean_statement']}")
            lines.append("")
        fpath = work_dir / f"check_{ci // chunk_size:03d}.lean"
        fpath.write_text("\n".join(lines), encoding="utf-8")
        lean_files.append(fpath)

    failures = 0
    for fpath in lean_files:
        res = subprocess.run(
            ["lake", "env", "lean", str(fpath.resolve())],
            cwd=REPO_ROOT / "lean",
            capture_output=True,
            text=True,
        )
        if res.returncode != 0:
            failures += 1
            print(f"FAIL {fpath.name}:\n{res.stdout[-2000:]}\n{res.stderr[-2000:]}", file=sys.stderr)
        else:
            print(f"OK   {fpath.name}", flush=True)
    print(f"typechecked {len(rows)} statements across {len(lean_files)} chunks: {failures} failed", flush=True)
    return 1 if failures else 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_exp = sub.add_parser("export-inputs")
    p_exp.add_argument("--out-dir", type=Path, default=REPO_ROOT / "work" / "frontier-dataset")

    p_conv = sub.add_parser("shadow-from-codex")
    p_conv.add_argument("--seed", type=Path, required=True)
    p_conv.add_argument("--out", type=Path, required=True)

    p_run = sub.add_parser("run")
    p_run.add_argument("--rebuild", action="store_true")
    p_run.add_argument("args", nargs=argparse.REMAINDER)

    p_tc = sub.add_parser("typecheck-lean")
    p_tc.add_argument("--questions", type=Path, required=True)
    p_tc.add_argument("--work-dir", type=Path, default=REPO_ROOT / "work" / "frontier-dataset" / "lean_check")
    p_tc.add_argument("--chunk-size", type=int, default=500)

    p_pack = sub.add_parser("pack-tarball")
    p_pack.add_argument("--dir", type=Path, required=True)
    p_pack.add_argument("--out", type=Path, required=True)
    p_pack.add_argument("--archive-root", type=str, default=None)

    args = parser.parse_args(argv)
    if args.cmd == "export-inputs":
        export_inputs(args.out_dir)
    elif args.cmd == "shadow-from-codex":
        convert_codex_seed(args.seed, args.out)
    elif args.cmd == "run":
        exe = ensure_binary(rebuild=args.rebuild)
        fwd = list(args.args)
        if fwd and fwd[0] == "--":
            fwd = fwd[1:]
        return subprocess.run([str(exe), *fwd]).returncode
    elif args.cmd == "typecheck-lean":
        return typecheck_questions_lean(args.questions, args.work_dir, chunk_size=args.chunk_size)
    elif args.cmd == "pack-tarball":
        digest = pack_deterministic_tarball(args.dir, args.out, archive_root=args.archive_root)
        print(f"{digest}  {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
