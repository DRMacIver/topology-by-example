"""Python driver for the Rust ``tbe-frontier`` evaluation-dataset toolkit.

Provides composable steps for agent-in-the-loop dataset development:
  export-inputs   Compile live KB JSON, pair_coverage supplemental profiles/clauses,
                  catalogue exclusions, and per-property Lean/prose metadata.
  run             Build (if needed) and invoke ``rust/target/release/tbe-frontier``.
  typecheck-lean  Check statements in a release tarball or exported ``questions.jsonl`` against the library.
  verify-answers  Check trusted, handwritten proof attempts against a blinded draw.
  pack-tarball    Create a deterministic gzip tarball and print/write its SHA-256 checksum.
  shadow-from-codex  Convert the extracted Codex seed JSON into a ``ShadowOverlay`` JSON file.
"""
from __future__ import annotations

import argparse
from contextlib import closing
import gzip
import hashlib
import io
import json
from pathlib import Path
import re
import subprocess
import tarfile
from typing import Any

from . import REPO_ROOT
from . import pair_coverage as pc
from .content import CONDITION_TRANSFERS, Content, load_content
from .open_problems import DEFAULT_CATALOGUE_PATH
from .query_kb import compile_kb_json
from .reconstruction import compact, generated_targets

BIN_PATH = REPO_ROOT / "rust" / "target" / "release" / "tbe-frontier"

# A CSV question can be read without the glossary or the site's definition
# links. In particular, "has open components" can sound existential. Expand
# these forms only while the original short phrases are still in use.
_STANDALONE_PHRASES = {
    "has closed retracts": "has all its retracts closed",
    "has connected quasicomponents": "has all its quasicomponents connected",
    "does not have connected quasicomponents": "has a disconnected quasicomponent",
    "has countably many continuous self-maps": "has at most countably many continuous self-maps",
    r"has $G_\delta$ points": r"has all its singletons as $G_\delta$ sets",
    r"does not have $G_\delta$ points": r"has a non-$G_\delta$ singleton",
    "has nontrivial point stabilizers": "has a nontrivial stabilizer at every point",
    "is not nowhere locally compact": "has a point with a compact neighbourhood",
    "is locally n-Euclidean": "is locally Euclidean of one fixed dimension",
    "is not locally n-Euclidean": "admits no single dimension for Euclidean charts at every point",
    "is locally an n-dimensional Euclidean half-space":
        "is locally modelled on a Euclidean half-space of one fixed dimension",
    "is not locally an n-dimensional Euclidean half-space":
        "admits no single dimension for Euclidean half-space charts at every point",
    "is a topological manifold": "is a topological manifold without boundary",
    "is not a topological manifold": "is not a topological manifold without boundary",
    "is a topological manifold with boundary": "is a topological manifold (boundary allowed)",
    "is not a topological manifold with boundary":
        "is not a topological manifold even when boundary is allowed",
    "has open components": "has all its connected components open",
    "does not have open components": "has a non-open connected component",
    "has open path components": "has all its path components open",
    "does not have open path components": "has a non-open path component",
    "has open homeomorphism orbits": "has all its homeomorphism orbits open",
    "does not have open homeomorphism orbits": "has a non-open homeomorphism orbit",
}
for _first, _second in (("normal", "Hausdorff"), ("regular", "Hausdorff"),
                        ("completely normal", "Hausdorff"), ("perfectly normal", "T₁")):
    for _verb in ("is", "is not"):
        _STANDALONE_PHRASES[f"{_verb} {_first} {_second}"] = f"{_verb} both {_first} and {_second}"
for _adjective in ("abelian", "finite", "finitely generated", "torsion-free"):
    _article = "an" if _adjective == "abelian" else "a"
    _group = f"{_article} {_adjective} fundamental group"
    _STANDALONE_PHRASES[f"has {_group}"] = f"has {_group} at every basepoint"
    _STANDALONE_PHRASES[f"does not have {_group}"] = (
        f"has a basepoint at which the fundamental group is not {_adjective}"
    )


# A packet contains just the predicates in its questions. Keep the definitions
# behind these links with the referring entry, even when the target is absent.
_INLINE_DEFINITIONS = {
    "aleph-space": ("sigma-locally-finite-k-network",),
    "aleph-zero-space": ("countable-k-network",),
    "cgwh": ("k2-space", "weak-hausdorff"),
    "cosmic": ("countable-network",),
    "embeds-in-w-group": ("w-space",),
    "fully-normal": ("fully-t4",),
    "moore-space": ("developable",),
    "sigma-space": ("sigma-locally-finite-network",),
    "topological-manifold": ("locally-n-euclidean",),
    "topological-manifold-with-boundary": ("locally-n-euclidean-half-space",),
}


def _extract_definition_prose(body: str) -> str:
    """Preserve the whole definition, including rules that span several paragraphs."""
    match = re.search(r"^##[ \t]+Definition[ \t]*\n(.*?)(?=^##[ \t]|\Z)", body, re.M | re.S)
    if not match or not match[1].strip():
        raise ValueError("Property has no Definition section")
    # Relative links to the site's Markdown sources do not work in the archive.
    return re.sub(r"\[([^\]]+)\]\([^)]+\.md\)", r"\1", match[1]).strip()


def export_property_metadata(content: Content) -> dict[str, dict[str, Any]]:
    """Build per-property prose and Lean 4 metadata keyed by property id."""
    meta: dict[str, dict[str, Any]] = {}
    for pid, prop in sorted(content.properties.items()):
        if not prop.lean:
            raise ValueError(f"Missing Lean predicate for {pid}")
        # Parenthesise even when the predicate starts and ends with parentheses.
        # Its outermost connective can still be a conjunction or an implication.
        predicate = f"({compact(prop.lean)})"
        if not (prop.forms and prop.forms.predicate and prop.forms.negation):
            raise ValueError(f"Missing signed phrases for {pid}")
        definition = _extract_definition_prose(prop.body)
        if pid == "continuum-space":
            definition += " In particular the empty space is a continuum."
        if pid == "topological-manifold-with-boundary":
            definition += " The boundary may be empty."
        if pid == "embeds-in-w-group":
            definition += " The group operations are continuous. No separation axiom is required."
        for other in _INLINE_DEFINITIONS.get(pid, ()):
            definition += "\n\n" + _extract_definition_prose(content.properties[other].body)
        meta[pid] = {
            "id": pid,
            "name": prop.name,
            "definition_prose": definition,
            "lean_expr": prop.lean,
            "lean_pos": predicate,
            "lean_neg": f"¬{predicate}",
            "lean_modules": ["TopologyByExample"],
            "phrase_pos": _STANDALONE_PHRASES.get(prop.forms.predicate, prop.forms.predicate),
            "phrase_neg": _STANDALONE_PHRASES.get(prop.forms.negation, prop.forms.negation),
        }
    return meta


def export_extra_pool(content: Content) -> dict[str, Any]:
    """Export supplemental ZFC profiles, solved catalogue facts, study recipes, and exclusions."""
    from .profile_clauses import irredundant_prefix
    from .profile_dag import extract_theory_cnf

    variables, base_rules = pc.canonical_rules(content)
    inv_var = {v: p for p, v in variables.items()}
    profiles = dict(pc.named_profiles(content))

    guards = pc.supplemental_rules(variables, profiles, REPO_ROOT / "notes/forbidden-triples")
    base_rules.extend(guards[""])
    pc.catalogue_evidence(content, variables, profiles, base_rules)
    # Use the same checked clauses as the profile bounds. The two tools have
    # different variable orders, so translate through the property identifiers.
    bounds = extract_theory_cnf(content)
    for clause in irredundant_prefix(bounds.zfc_clauses):
        base_rules.append(("bounds", [
            variables[bounds.all_props[abs(l) - 1]] * (1 if l > 0 else -1) for l in clause
        ]))

    # Include the unconditional constructions used in the pair and implication surveys. A
    # guarded recipe or a consistency witness cannot supply a missing face.
    study_recipes = pc.recipes(content).get((), set())
    for survey in ("pair-completion", "property-expansion", "property-expansion/sat"):
        recipes = (REPO_ROOT / "notes" / survey / "recipes.txt").read_text().splitlines()
        study_recipes.update(recipe for recipe in recipes if recipe)
    with closing(pc._joint_theory(content, variables, base_rules, guards)) as theory:
        profiles = {k: theory.consequences(v, k) for k, v in profiles.items()}
        profiles.update(pc.constructions(content, theory, profiles, study_recipes, compact=True))
        # Keep side conditions for the constructions. Only whole clauses on
        # property variables can be passed to the Rust propositional solver.
        plain = (c for c in theory.rules if all(inv_var[abs(l)] in content.properties for l in c))
        extra_clauses = [[(inv_var[abs(l)], l > 0) for l in clause] for clause in irredundant_prefix(plain)]

    named_ids = set(content.spaces)
    extra_profiles = []
    for pid, facts in sorted(profiles.items()):
        extra_profiles.append({
            "id": pid,
            "is_named": pid in named_ids,
            # The closed profiles share the theory's immutable (id, sign)
            # pairs. Copying every pair here costs several gigabytes.
            "lits": sorted(facts),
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
    # Stream the profiles. The encoded file alone can approach a gigabyte.
    with (out_dir / "extra_pool.json").open("w", encoding="utf-8") as output:
        json.dump(extra, output)
        output.write("\n")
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


def ensure_binary() -> Path:
    # Let Cargo check the entire dependency graph, including the query engine.
    subprocess.run(
        ["cargo", "build", "--locked", "--release", "--manifest-path",
         str(REPO_ROOT / "rust" / "Cargo.toml"), "-p", "tbe-frontier"],
        check=True,
    )
    return BIN_PATH


def pack_deterministic_tarball(src_dir: Path, out_tarball: Path, archive_root: str | None = None) -> str:
    """Create a deterministic ``.tar.gz`` archive and return its SHA-256 hex digest."""
    if not src_dir.is_dir():
        raise FileNotFoundError(f"source directory not found: {src_dir}")
    root_name = archive_root or src_dir.name
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", root_name):
        raise ValueError("archive root must be a single directory name")
    if out_tarball.resolve().is_relative_to(src_dir.resolve()):
        raise ValueError("the output archive must be outside the source directory")
    if any(p.is_symlink() for p in src_dir.rglob("*")):
        raise ValueError("refusing to package symlinks")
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


def _question_prose(literals: list[str], metadata: dict[str, dict[str, Any]]) -> str:
    """Reconstruct the printed question independently from the signed glossary."""
    phrases = [
        metadata[lit.removeprefix("~")]["phrase_neg" if lit.startswith("~") else "phrase_pos"]
        for lit in literals
    ]
    if len(phrases) == 2:
        body = " and ".join(phrases)
    else:
        body = ", ".join(phrases[:-1]) + ", and " + phrases[-1]
    return f"Does there exist a topological space that {body}?"


def typecheck_questions_lean(
    questions_jsonl: Path, chunk_size: int = 10_000, *, property_modules: bool = False,
) -> int:
    """Check the actual exported propositions against the signed canonical predicates.

    The fixed catalogue checker constructs the reference conjunction from syntax
    trees. A proof by reflexivity checks both the type and the interpretation of
    the printed statement, including its grouping and negations.
    """
    from .catalogue import chain, claim, run_checks, sign

    if chunk_size < 1:
        raise ValueError("chunk size must be positive")
    content = load_content()
    checks = []
    meta = None
    if questions_jsonl.name.endswith(".tar.gz"):
        from .evaluations import read_bundle

        manifest, files = read_bundle(questions_jsonl)
        meta = export_property_metadata(content)
        for p in json.loads(files["properties.json"]):
            if p != meta.get(p["id"]):
                raise ValueError(f"{p['id']}: glossary does not match the signed predicate and prose")
        pin = json.loads((REPO_ROOT / "lean/lake-manifest.json").read_text())
        rev = next(pkg["rev"] for pkg in pin["packages"] if pkg["name"] == "mathlib")
        if manifest["mathlib_rev"] != rev:
            raise ValueError("release refers to a different Mathlib revision")
        data = files["questions.jsonl"]
    else:
        data = questions_jsonl.read_bytes()
    predicates = set()
    for line in data.splitlines():
        row = json.loads(line)
        if row["lean_imports"] != ["TopologyByExample"]:
            raise ValueError(f"{row['id']}: unexpected Lean imports")
        if meta is not None and row["statement_prose"] != _question_prose(row["literals"], meta):
            raise ValueError(f"{row['id']}: question prose does not match its signed predicates")
        terms = []
        for literal in row["literals"]:
            predicate = content.properties[literal.removeprefix("~")].lean
            predicates.add(predicate)
            terms.append(sign(not literal.startswith("~"), predicate))
        expected = ["existsSpace", chain("and", terms)]
        checks.append(claim(row["id"], [], ["=", row["lean_statement"], expected], "rfl"))
    imports = ["TopologyByExample"]
    if property_modules:
        from .content_lean import needed_hand_written_modules

        imports = ["TopologyByExample.Prelude", *needed_hand_written_modules(
            "\n".join(sorted(predicates)), include_core_instances=False,
        )]
    if not checks:
        raise ValueError("no questions to check")
    for start in range(0, len(checks), chunk_size):
        run_checks(checks[start : start + chunk_size], imports, public_imports=True)
    print(f"Checked {len(checks)} exported statements against their signed predicates.")
    return 0


def verify_answers(
    questions: Path, key: list[dict], ratings: list[dict], modules: list[str], *, import_all=(),
) -> list[dict]:
    """Score trusted Lean proof terms against the release, independently of the raw answers.

    The key links blind IDs to the signed conditions and ranks. Only the released
    statement determines the proof obligation. Never use a supplied verification flag.
    As with the catalogue, review proof terms before running Lean on them.
    For independence, also review whether the certificate's sentence expresses
    the question in both models. See docs/verification.md for the precise check.
    """
    from .catalogue import claim, run_checks
    from .evaluations import read_bundle

    data = (read_bundle(questions)[1]["questions.jsonl"]
            if questions.name.endswith(".tar.gz") else questions.read_bytes())
    rows = [json.loads(line) for line in data.splitlines()]
    by_id = {r["blind_id"]: r for r in ratings}
    if (not key or len(key) != len(ratings) or len(by_id) != len(key)
            or any(type(r["blind_id"]) is not int for r in key + ratings)
            or {r["blind_id"] for r in key} != by_id.keys()
            or len({r["order_rank"] for r in key}) != len(key)):
        raise ValueError("expected one rating per distinct draw")
    results, checks = [], []
    for item in key:
        bid, rank = item["blind_id"], item["order_rank"]
        if type(rank) is not int or not 1 <= rank <= len(rows):
            raise ValueError(f"invalid release rank for blind ID {bid}")
        row = rows[rank - 1]
        if rank != row["order_rank"] or item["literals"] != row["literals"]:
            raise ValueError(f"draw does not match the release for blind ID {bid}")
        answer = by_id[bid]["answer"]
        proof = by_id[bid].get("lean_proof")
        if proof is not None and (not isinstance(proof, str) or not proof.strip()):
            raise ValueError(f"expected a nonempty Lean proof term for blind ID {bid}")
        if answer not in {"YES", "NO", "INDEPENDENT", "UNSOLVED"} or (proof and answer == "UNSOLVED"):
            raise ValueError(f"invalid answer for blind ID {bid}")
        results.append(dict(blind_id=bid, answer=answer, proof_supplied=bool(proof)))
        if proof:
            target = row["lean_statement"]
            if answer == "NO":
                target = ["not", target]
            elif answer == "INDEPENDENT":
                target = ["apply", "Nonempty", ["apply", "TopologyByExample.Forcing.IndependentOfZFC", target]]
            checks.append(claim(str(bid), [], target, proof))
    imports = modules if modules or import_all else ["TopologyByExample"]
    passed = run_checks(checks, imports, mode="probe", public_imports=True, import_all=import_all)
    for result in results:
        result["verified"] = str(result["blind_id"]) in passed
    return results


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_exp = sub.add_parser("export-inputs")
    p_exp.add_argument("--out-dir", type=Path, default=REPO_ROOT / "work" / "frontier-dataset")

    p_conv = sub.add_parser("shadow-from-codex")
    p_conv.add_argument("--seed", type=Path, required=True)
    p_conv.add_argument("--out", type=Path, required=True)

    p_run = sub.add_parser("run")
    p_run.add_argument("--rebuild", action="store_true", help=argparse.SUPPRESS)
    p_run.add_argument("args", nargs=argparse.REMAINDER)

    p_tc = sub.add_parser("typecheck-lean")
    p_tc.add_argument("--questions", type=Path, required=True, help="questions.jsonl or release .tar.gz")
    p_tc.add_argument("--property-modules", action="store_true",
                      help="use the individual definition modules for a partial local build")
    p_tc.add_argument("--chunk-size", type=int, default=10_000)

    p_answers = sub.add_parser("verify-answers", help="check reviewed Lean proof attempts for a blind draw")
    p_answers.add_argument("--questions", type=Path, required=True)
    p_answers.add_argument("--key", type=Path, required=True)
    p_answers.add_argument("--ratings", type=Path, required=True, help="trusted JSON with optional lean_proof terms")
    p_answers.add_argument("--module", action="append", default=[],
                           help="ordinary import (repeatable, default TopologyByExample when no imports are given)")
    p_answers.add_argument("--import-all", action="append", default=[], metavar="MODULE",
                           help="use Lean's 'import all MODULE' for this direct import (repeatable)")
    p_answers.add_argument("--out", type=Path, required=True)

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
        exe = ensure_binary()
        fwd = list(args.args)
        if fwd and fwd[0] == "--":
            fwd = fwd[1:]
        return subprocess.run([str(exe), *fwd]).returncode
    elif args.cmd == "typecheck-lean":
        return typecheck_questions_lean(
            args.questions, chunk_size=args.chunk_size, property_modules=args.property_modules,
        )
    elif args.cmd == "verify-answers":
        results = verify_answers(args.questions, json.loads(args.key.read_bytes()),
                                 json.loads(args.ratings.read_bytes()), args.module, import_all=args.import_all)
        args.out.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
        print(f"Lean verified {sum(r['verified'] for r in results)} of {len(results)} reviewed items.")
    elif args.cmd == "pack-tarball":
        digest = pack_deterministic_tarball(args.dir, args.out, archive_root=args.archive_root)
        print(f"{digest}  {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
