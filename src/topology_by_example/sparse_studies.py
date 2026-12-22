"""Sparse study records: candidate covers and explicit, rechecked witness recipes.

The generated manifest is data, never proof of its own verification status. A published
study additionally needs generated Lean assertions binding these data to its proof module.
No operation here visits the full Boolean cube.
"""
from __future__ import annotations

from dataclasses import dataclass, fields, is_dataclass
import fcntl
import hashlib
import json
import os
import re
import tempfile
from pathlib import Path
from typing import Any

from .mathlib_crosswalk import LEAN_DIR

FORMAT = "topology-by-example.sparse-study.v1"
WITNESSES_FORMAT = "topology-by-example.sparse-witnesses.v1"
LEAN_KEYS = frozenset({"module", "correctness", "coverage", "bounds"})
DECLARATION_KEYS = frozenset({"row", "realised", "candidates", "witness_rows", "classify"})
SOURCE_NAMES = ("CandidateCoverage.lean", "AllWitnessRows.lean", "StudyClassification.lean")
_SHARED_RE = re.compile(r"WitnessShared\d{2}\.lean")
_SHARD_RE = re.compile(r"WitnessShard\d{2}\.lean")
_IMPORT_LINE_RE = re.compile(
    r"^((?:public )?(?:meta )?import(?: all)?) ([A-Za-z][A-Za-z0-9_]*(?:\.[A-Za-z][A-Za-z0-9_]*)*)$"
)


def is_bundle_source_name(name: str) -> bool:
    return (
        name in SOURCE_NAMES
        or name in ("WitnessCore.lean", "CandidateTable.lean")
        or bool(_SHARED_RE.fullmatch(name))
        or bool(_SHARD_RE.fullmatch(name))
    )


def bundle_source_names(sources_or_manifest) -> tuple[str, ...]:
    """Return bundle source filenames in compilation dependency order."""
    keys = (
        sources_or_manifest["source_sha256"].keys()
        if isinstance(sources_or_manifest, dict) and "source_sha256" in sources_or_manifest
        else sources_or_manifest
    )
    key_set = set(keys)
    ordered = []
    if "CandidateTable.lean" in key_set:
        ordered.append("CandidateTable.lean")
    if "CandidateCoverage.lean" in key_set:
        ordered.append("CandidateCoverage.lean")
    if "WitnessCore.lean" in key_set:
        ordered.append("WitnessCore.lean")
    ordered.extend(sorted(k for k in key_set if _SHARED_RE.fullmatch(k)))
    ordered.extend(sorted(k for k in key_set if _SHARD_RE.fullmatch(k)))
    if "AllWitnessRows.lean" in key_set:
        ordered.append("AllWitnessRows.lean")
    if "StudyClassification.lean" in key_set:
        ordered.append("StudyClassification.lean")
    return tuple(ordered)


def solution_id(recipe: str) -> str | None:
    """A solution is a whole existential witness, never an operator on spaces."""
    match = re.fullmatch(r"solution\((tbe-op-[0-9]{4,})\)", recipe)
    if match:
        return match[1].upper()
    if recipe.startswith("solution("):
        raise ValueError(f"invalid solution recipe: {recipe}")
    return None


def solution_literals(properties, pattern, ambient=()):
    if len(pattern) != len(properties) or set(pattern) - {"0", "1"}:
        raise ValueError("invalid solution pattern")
    return [(p, True) for p in ambient] + [(p, b == "1") for p, b in zip(properties, pattern)]


def check_solution(content, problem_id, properties, pattern, ambient=()):
    from .reconstruction import can_reconstruct
    if not can_reconstruct(content, problem_id, solution_literals(properties, pattern, ambient)):
        raise ValueError(f"{problem_id} does not establish the full study pattern and ambient hypotheses")


def witness_group_size(shard_count: int) -> int:
    """Use two independent groups when each can share at least two shards."""
    return (shard_count + 1) // 2 if shard_count >= 4 else shard_count


def partition_witness_shards(witnesses, shard_count: int) -> dict[str, int]:
    """Place witnesses in permanent proof-index order.

    Prefer a shard already using the same spaces. Only earlier rows influence
    placement, so appending a witness never moves an existing proof.
    """
    from .content import expr_spaces, parse_expr

    items = sorted(
        (w["proof_index"], w["pattern"], w["recipe"]) if isinstance(w, dict)
        else (i, w[0], w[1])
        for i, w in enumerate(witnesses)
    )
    if shard_count <= 1:
        return {pattern: 0 for _, pattern, _ in items}
    spaces = [set() for _ in range(shard_count)]
    group_size = witness_group_size(shard_count)
    groups = [set(), set()]
    sizes = [0] * shard_count
    result = {}
    for index, pattern, recipe in items:
        used = set() if solution_id(recipe) else set(expr_spaces(parse_expr(recipe)))
        # Fill every shard first. A little slack thereafter lets related
        # recipes stay together even when they arrive in the same round.
        limit = 1 if index < shard_count else index // shard_count + 3
        shard = min(
            (i for i, size in enumerate(sizes) if size < limit),
            key=lambda i: (len(used - spaces[i]), len(used - groups[i // group_size]),
                           sizes[i], len(spaces[i]), i),
        )
        sizes[shard] += 1
        spaces[shard].update(used)
        groups[shard // group_size].update(used)
        result[pattern] = shard
    return result


# These fields only affect presentation or provenance, not generated proof statements.
_PRESENTATION = frozenset({"body", "path", "name", "aliases", "references", "cross_ids", "sources",
                          "forms", "role", "example", "example_name", "hypothesis_phrase", "order", "notes",
                          "literature_search", "abbreviation", "negation", "consistency"})


def _mathematical(value: Any) -> Any:
    if is_dataclass(value):
        return {f.name: _mathematical(getattr(value, f.name)) for f in fields(value)
                if not f.name.startswith("_") and f.name not in _PRESENTATION}
    if isinstance(value, dict):
        return {str(k): _mathematical(v) for k, v in sorted(value.items())}
    if isinstance(value, (tuple, list)):
        return [_mathematical(v) for v in value]
    if isinstance(value, (set, frozenset)):
        return sorted((_mathematical(v) for v in value), key=lambda v: json.dumps(v, sort_keys=True))
    if isinstance(value, Path):
        return str(value)
    return value


def input_digest(content) -> str:
    """Hash mathematical records, excluding prose, studies and generated artifacts.

    Including property order preserves deterministic derivation preferences. Study order and
    witness recipes are separately bound by the manifest's own digest/source generation.
    """
    payload = {k: _mathematical(getattr(content, k)) for k in
               ("properties", "operators", "axioms", "spaces", "theorems", "conditions",
                "families", "property_order", "consistency")}
    return json_digest(payload)


def json_digest(value) -> str:
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":"),
                                     ensure_ascii=False).encode("utf-8")).hexdigest()


def word(pattern: str) -> int:
    """The first displayed property is bit zero, as in the dense study interface."""
    return int(pattern[::-1], 2) if pattern else 0


@dataclass(frozen=True)
class ConditionalRecipe:
    recipe: str
    axioms: tuple[str, ...]


@dataclass
class SparseStudy:
    path: Path
    manifest: dict | None
    conditional_recipes: tuple[ConditionalRecipe, ...] = ()
    allow_unresolved: bool = False
    witnesses_path: Path | None = None

    @property
    def candidates(self) -> dict[int, str]:
        pats = self.manifest["candidate_patterns"]
        key = (id(pats), len(pats))
        cached = self.__dict__.get("_candidates_cache")
        if cached is not None and cached[0] == key:
            return cached[1]
        res = {word(p): p for p in pats}
        self.__dict__["_candidates_cache"] = (key, res)
        return res

    @property
    def witnesses(self) -> dict[int, dict]:
        wits = self.manifest["witnesses"]
        key = (id(wits), len(wits))
        cached = self.__dict__.get("_witnesses_cache")
        if cached is not None and cached[0] == key:
            return cached[1]
        res = {word(w["pattern"]): w for w in wits}
        self.__dict__["_witnesses_cache"] = (key, res)
        return res


def load_witnesses_config(path: Path, properties) -> dict:
    """Load and validate a tracked per-study witnesses.json configuration."""
    from .content import LEAN_NAME_RE
    data = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict) or data.get("format") != WITNESSES_FORMAT:
        raise ValueError(f"unrecognised sparse witnesses format in {path}")
    allowed = {"format", "module_prefix", "shared_theory_module", "small_copies", "stable_imports", "witnesses"}
    if set(data) - allowed:
        raise ValueError(f"unexpected keys in {path}: {', '.join(sorted(set(data) - allowed))}")
    prefix = data.get("module_prefix")
    if not isinstance(prefix, str) or not LEAN_NAME_RE.fullmatch(prefix):
        raise ValueError(f"invalid module_prefix in {path}")
    shared_mod = data.get("shared_theory_module")
    if shared_mod is not None and (not isinstance(shared_mod, str) or not LEAN_NAME_RE.fullmatch(shared_mod)):
        raise ValueError(f"invalid shared_theory_module in {path}")
    if "small_copies" in data and type(data["small_copies"]) is not bool:
        raise ValueError(f"small_copies must be a boolean in {path}")
    if "stable_imports" in data and type(data["stable_imports"]) is not bool:
        raise ValueError(f"stable_imports must be a boolean in {path}")
    n = len(properties)
    raw_witnesses = data.get("witnesses")
    if not isinstance(raw_witnesses, list):
        raise ValueError(f"witnesses must be a list in {path}")
    seen = set()
    for w in raw_witnesses:
        if (not isinstance(w, dict) or set(w) != {"pattern", "recipe"}
                or not isinstance(w["pattern"], str) or len(w["pattern"]) != n
                or set(w["pattern"]) - {"0", "1"}
                or not isinstance(w["recipe"], str) or not w["recipe"].strip()):
            raise ValueError(f"invalid witness entry in {path}")
        solution_id(w["recipe"])
        if w["pattern"] in seen:
            raise ValueError(f"duplicate witness pattern in {path}: {w['pattern']}")
        seen.add(w["pattern"])
    return data


def write_witnesses_config(path: Path, config: dict) -> None:
    """Write a tracked per-study witnesses.json file."""
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")


def extract_import_plan_from_lean(bundle_dir: Path, module_prefix: str, source_names) -> dict | None:
    """Recover the exact bundle import plan from generated Lean files on disk."""
    modules = {}
    for name in source_names:
        file_path = bundle_dir / name
        if not file_path.is_file():
            return None
        lines = file_path.read_text(encoding="utf-8").splitlines(keepends=True)
        try:
            mod_idx = lines.index("module\n")
        except ValueError:
            return None
        imports = []
        i = mod_idx + 1
        while i < len(lines):
            m = _IMPORT_LINE_RE.match(lines[i].rstrip("\n"))
            if not m:
                break
            imports.append({"kind": m.group(1), "module": m.group(2)})
            i += 1
        non_import = "".join(lines[:mod_idx + 1]) + "".join(lines[i:])
        modules[name] = {
            "format": 1,
            "module_prefix": module_prefix,
            "body_sha256": hashlib.sha256(non_import.encode("utf-8")).hexdigest(),
            "imports": imports,
        }
    return {"format": 1, "modules": modules}


def enumerate_candidates(content, properties, *, ambient=(), candidate_limit=100000) -> list[str]:
    """Enumerate canonical SAT-projected candidate patterns for a sparse study."""
    from pysat.solvers import Solver
    from .content import induced_implications
    from .frontier import Theory

    theory = Theory(content)
    try:
        clauses = []
        for th in list(content.theorems.values()) + induced_implications(content, ()):
            if th.kind != "implication" or th.status != "lean" or th.axioms:
                continue
            clauses.append(
                [theory._lit(p, v) for p, v in th.implication_clause()]
                + [-theory._v("?" + cid) for _, cid in th.conditions]
            )
        for cond in content.conditions.values():
            for p, v in cond.implied_by:
                if p in content.properties:
                    clauses.append([-theory._lit(p, v), theory._v("?" + cond.id)])
        for p in properties:
            theory._v(p)
        for p in ambient:
            clauses.append([theory._lit(p, True)])
        coords = [theory.var[p] for p in properties]
    finally:
        theory.close()

    patterns = []
    with Solver(bootstrap_with=clauses) as solver:
        for v in coords:
            solver.add_clause([v, -v])
        while solver.solve():
            model = set(solver.get_model())
            patterns.append("".join("1" if v in model else "0" for v in coords))
            if len(patterns) > candidate_limit:
                raise ValueError("candidate limit exceeded; projection is not sparse enough")
            solver.add_clause([-v if v in model else v for v in coords])
    patterns.sort()
    return patterns


def build_manifest(content, properties, config: dict, *, ambient=(), lean_dir: Path | None = None,
                   digest: str | None = None) -> dict:
    """Build a complete sparse study manifest on demand from witnesses.json and current content."""
    lean_root = lean_dir or LEAN_DIR
    module_prefix = config["module_prefix"]
    properties_list = list(properties)
    ambient_list = list(ambient)
    patterns = enumerate_candidates(content, properties_list, ambient=ambient_list)
    candidate_set = set(patterns)
    ordered_witnesses = sorted(
        [{"pattern": w["pattern"], "recipe": w["recipe"], "proof_index": i}
         for i, w in enumerate(config["witnesses"])],
        key=lambda w: word(w["pattern"]),
    )
    if any(w["pattern"] not in candidate_set for w in ordered_witnesses):
        raise ValueError("a witness in witnesses.json is absent from the canonical candidate cover")

    bundle_dir = lean_root.joinpath(*module_prefix.split("."))
    found = [p.name for p in bundle_dir.iterdir() if p.is_file() and is_bundle_source_name(p.name)] if bundle_dir.is_dir() else []
    ordered_sources = bundle_source_names(found)
    source_sha256 = {
        name: hashlib.sha256((bundle_dir / name).read_bytes()).hexdigest()
        for name in ordered_sources
    }

    names = {
        "SparseStudyCertificate": module_prefix + ".Candidates",
        "StudyWitnessCertificate": module_prefix + ".Witnesses",
        "StudyClassification": module_prefix + ".Classification",
    }
    manifest: dict[str, Any] = {
        "format": FORMAT,
        "status": "generated-unchecked",
        "module_prefix": module_prefix,
        "input_sha256": digest if digest is not None else input_digest(content),
        "properties": properties_list,
        "candidate_patterns": patterns,
        "witnesses": ordered_witnesses,
        "candidate_count": len(patterns),
        "witness_count": len(ordered_witnesses),
        "unresolved_candidate_count": len(patterns) - len(ordered_witnesses),
        "lean": {
            "module": module_prefix + ".StudyClassification",
            "correctness": names["StudyClassification"] + ".classify_correct",
            "coverage": names["StudyClassification"] + ".topology_cover",
            "bounds": names["StudyClassification"] + ".bounds",
        },
        "declarations": {
            "row": names["StudyWitnessCertificate"] + ".studyRow",
            "realised": names["StudyWitnessCertificate"] + ".realisedRows",
            "candidates": names["SparseStudyCertificate"] + ".candidates",
            "witness_rows": names["StudyWitnessCertificate"] + ".witnessRows",
            "classify": names["StudyClassification"] + ".classify",
        },
        "source_sha256": source_sha256,
    }
    if ambient_list:
        manifest["ambient"] = ambient_list
    shared_mod = config.get("shared_theory_module")
    if shared_mod is not None:
        shared_path = lean_root.joinpath(*shared_mod.split(".")).with_suffix(".lean")
        if shared_path.is_file():
            manifest["shared_theory"] = {
                "module": shared_mod,
                "source_sha256": hashlib.sha256(shared_path.read_bytes()).hexdigest(),
            }
    if config.get("small_copies"):
        manifest["small_copies"] = True
    if config.get("stable_imports", True) and ordered_sources:
        plan = extract_import_plan_from_lean(bundle_dir, module_prefix, ordered_sources)
        if plan is not None:
            manifest["import_plan"] = plan
    validate_manifest(manifest, properties_list, ambient_list)
    return manifest


def _atomic_write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    encoded = (json.dumps(data, indent=2) + "\n").encode("utf-8")
    fd, tmp_name = tempfile.mkstemp(dir=path.parent, prefix=".manifest-", suffix=".tmp")
    try:
        with os.fdopen(fd, "wb") as handle:
            handle.write(encoded)
        os.replace(tmp_name, path)
    except BaseException:
        try:
            os.unlink(tmp_name)
        except OSError:
            pass
        raise


def _manifest_matches_config(manifest: dict | None, config: dict, current_digest: str) -> bool:
    if manifest is None or manifest.get("input_sha256") != current_digest:
        return False
    if manifest.get("module_prefix") != config["module_prefix"]:
        return False
    if bool(manifest.get("small_copies", False)) != bool(config.get("small_copies", False)):
        return False
    by_index = sorted(manifest["witnesses"], key=lambda w: w["proof_index"])
    if [{"pattern": w["pattern"], "recipe": w["recipe"]} for w in by_index] != config["witnesses"]:
        return False
    return True


def ensure_sparse_manifests(content, *, lean_dir: Path | None = None, force: bool = False) -> list[str]:
    """Generate or refresh any missing/stale gitignored manifests backed by witnesses.json."""
    managed = [
        s for s in content.slices.values()
        if s.sparse is not None and s.sparse.witnesses_path is not None
    ]
    if not managed:
        return []
    current_digest = input_digest(content)
    configs = {s.id: load_witnesses_config(s.sparse.witnesses_path, s.properties) for s in managed}
    if not force and all(_manifest_matches_config(s.sparse.manifest, configs[s.id], current_digest) for s in managed):
        return []

    lock_path = content.root / "certificates" / ".manifest.lock"
    lock_path.parent.mkdir(parents=True, exist_ok=True)
    updated: list[str] = []
    with lock_path.open("a+", encoding="utf-8") as lock_file:
        fcntl.flock(lock_file.fileno(), fcntl.LOCK_EX)
        try:
            for s in managed:
                cfg = configs[s.id]
                # Another worker may have just written a fresh manifest while we waited on the lock.
                if not force and s.sparse.path.is_file():
                    try:
                        on_disk = json.loads(s.sparse.path.read_text(encoding="utf-8"))
                        validate_manifest(on_disk, s.properties, s.ambient)
                        if _manifest_matches_config(on_disk, cfg, current_digest):
                            s.sparse.manifest = on_disk
                            continue
                    except (OSError, ValueError):
                        pass
                manifest = build_manifest(
                    content, s.properties, cfg, ambient=s.ambient,
                    lean_dir=lean_dir, digest=current_digest,
                )
                _atomic_write_json(s.sparse.path, manifest)
                s.sparse.manifest = manifest
                updated.append(s.id)
        finally:
            fcntl.flock(lock_file.fileno(), fcntl.LOCK_UN)
    return updated


def load_sparse(root: Path, raw: dict, properties, ambient=()) -> SparseStudy:
    """Load one generated manifest, rejecting path escapes and malformed table schemas."""
    if (not isinstance(raw, dict)
            or set(raw) - {"certificate", "conditional_recipes", "allow_unresolved"}
            or "certificate" not in raw):
        raise ValueError("'sparse' must contain certificate and optional conditional_recipes/allow_unresolved")
    allow_unresolved = raw.get("allow_unresolved", False)
    if type(allow_unresolved) is not bool:
        raise ValueError("sparse allow_unresolved must be a boolean")
    rel = raw["certificate"]
    if not isinstance(rel, str) or not rel or Path(rel).is_absolute():
        raise ValueError("sparse certificate must be a content-root-relative path")
    path = (root / rel).resolve()
    if not path.is_relative_to(root.resolve()):
        raise ValueError("sparse certificate escapes the content root")
    witnesses_candidate = path.parent / "witnesses.json" if path.name == "manifest.json" else None
    witnesses_path = witnesses_candidate if witnesses_candidate and witnesses_candidate.is_file() else None
    manifest = None
    if path.is_file():
        try:
            manifest = json.loads(path.read_text(encoding="utf-8"))
            validate_manifest(manifest, properties, ambient)
        except (OSError, ValueError) as exc:
            if witnesses_path is None:
                raise ValueError(f"cannot load sparse certificate {rel}: {exc}") from exc
            manifest = None
    elif witnesses_path is None:
        raise ValueError(f"cannot load sparse certificate {rel}: file not found")
    conditional = raw.get("conditional_recipes", [])
    if not isinstance(conditional, list):
        raise ValueError("sparse conditional_recipes must be a list")
    entries = []
    for entry in conditional:
        if (not isinstance(entry, dict) or set(entry) != {"recipe", "axioms"}
                or not isinstance(entry["recipe"], str) or not entry["recipe"].strip()
                or not isinstance(entry["axioms"], list) or not entry["axioms"]
                or any(not isinstance(a, str) or not a for a in entry["axioms"])
                or len(set(entry["axioms"])) != len(entry["axioms"])):
            raise ValueError("a sparse conditional recipe is {recipe: <expression>, axioms: [<literal>, ...]}")
        entries.append(ConditionalRecipe(entry["recipe"], tuple(entry["axioms"])))
    return SparseStudy(path, manifest, tuple(entries), allow_unresolved, witnesses_path=witnesses_path)


def validate_manifest(m: dict, properties, ambient=()) -> None:
    from .content import LEAN_NAME_RE
    if not isinstance(m, dict) or m.get("format") != FORMAT:
        raise ValueError("unrecognised sparse certificate format")
    shared = m.get("shared_theory")
    if shared is not None and (
        not isinstance(shared, dict) or set(shared) != {"module", "source_sha256"}
        or not isinstance(shared["module"], str) or not LEAN_NAME_RE.fullmatch(shared["module"])
        or not isinstance(shared["source_sha256"], str)
        or not re.fullmatch(r"[0-9a-f]{64}", shared["source_sha256"])
    ):
        raise ValueError("invalid shared study theory")
    if m.get("properties") != list(properties) or not properties or len(set(properties)) != len(properties):
        raise ValueError("sparse certificate property order differs from the study")
    m_ambient = m.get("ambient", [])
    if (not isinstance(m_ambient, list) or any(not isinstance(p, str) or not p for p in m_ambient)
            or len(set(m_ambient)) != len(m_ambient) or set(m_ambient) & set(properties)):
        raise ValueError("sparse certificate ambient properties are malformed")
    if m_ambient != list(ambient):
        raise ValueError("sparse certificate ambient properties differ from the study")
    if m.get("small_copies", True) is not True:
        raise ValueError("sparse certificate small_copies must be true when present")
    n = len(properties)
    def pattern(p):
        return isinstance(p, str) and len(p) == n and not set(p) - {"0", "1"}
    candidates = m.get("candidate_patterns")
    if (not isinstance(candidates, list) or not candidates or any(not pattern(p) for p in candidates)
            or candidates != sorted(set(candidates))):
        raise ValueError("sparse candidates must be distinct sorted bit patterns")
    witnesses = m.get("witnesses")
    if not isinstance(witnesses, list):
        raise ValueError("sparse witnesses must be a list")
    seen, indices = set(), set()
    for w in witnesses:
        if (not isinstance(w, dict) or set(w) != {"pattern", "recipe", "proof_index"}
                or not pattern(w["pattern"]) or w["pattern"] not in candidates
                or not isinstance(w["recipe"], str) or not w["recipe"].strip()
                or type(w["proof_index"]) is not int or w["proof_index"] < 0):
            raise ValueError("invalid sparse witness entry")
        solution_id(w["recipe"])
        if w["pattern"] in seen or w["proof_index"] in indices:
            raise ValueError("duplicate sparse witness pattern or proof index")
        seen.add(w["pattern"])
        indices.add(w["proof_index"])
    if indices != set(range(len(witnesses))):
        raise ValueError("sparse witness proof indices are not contiguous")
    if [word(w["pattern"]) for w in witnesses] != sorted(word(w["pattern"]) for w in witnesses):
        raise ValueError("sparse witness order differs from the Lean word table")
    for key, expected in (("candidate_count", len(candidates)), ("witness_count", len(witnesses)),
                          ("unresolved_candidate_count", len(candidates) - len(witnesses))):
        if type(m.get(key)) is not int or m[key] != expected:
            raise ValueError(f"incorrect sparse {key}")
    for key, keys in (("lean", LEAN_KEYS), ("declarations", DECLARATION_KEYS)):
        obj = m.get(key)
        if (not isinstance(obj, dict) or set(obj) != keys
                or any(not isinstance(v, str) or not LEAN_NAME_RE.fullmatch(v) for v in obj.values())):
            raise ValueError(f"sparse certificate has invalid {key} declarations")
    prefix = m.get("module_prefix")
    if not isinstance(prefix, str) or not LEAN_NAME_RE.fullmatch(prefix):
        raise ValueError("sparse certificate needs a stable module_prefix")
    if m["lean"]["module"] != prefix + ".StudyClassification":
        raise ValueError("sparse classification module differs from module_prefix")
    digest = m.get("input_sha256")
    if not isinstance(digest, str) or len(digest) != 64 or set(digest) - set("0123456789abcdef"):
        raise ValueError("sparse certificate needs a canonical input digest")
    hashes = m.get("source_sha256")
    if (not isinstance(hashes, dict)
            or not set(SOURCE_NAMES) <= set(hashes)
            or any(not isinstance(k, str) or not is_bundle_source_name(k) for k in hashes)
            or (any(_SHARD_RE.fullmatch(k) for k in hashes) and "WitnessCore.lean" not in hashes)
            or any(not isinstance(h, str) or len(h) != 64 or set(h) - set("0123456789abcdef")
                   for h in hashes.values())):
        raise ValueError("sparse certificate needs exact generated-source digests")


def selected_inventory(manifest: dict) -> dict:
    """Reconstruct the selected inputs without a second maintained recipe table.

    The manifest's witness table is in encoded-word order, but source declarations
    follow proof-index order. Restore that order to reproduce exact generated bytes.
    This validates the manifest schema, not the truth of its recipes or proof status.
    """
    if (not isinstance(manifest, dict) or not isinstance(manifest.get("properties"), list)
            or any(not isinstance(p, str) or not p for p in manifest["properties"])):
        raise ValueError("sparse certificate properties must be a list of property ids")
    validate_manifest(manifest, manifest["properties"], manifest.get("ambient", ()))
    return {"properties": list(manifest["properties"]),
            "rows": [{"pattern": w["pattern"], "verified_witnesses": [w["recipe"]]}
                     for w in sorted(manifest["witnesses"], key=lambda w: w["proof_index"])]}


def regenerate_bundle(content, manifest: dict, *, generate):
    """Rebuild selected sources with the existing bundle generator and import plan.

    Pass ``study_certificate_bundle.generate`` explicitly; the content package need
    not import repository tools. The generator rechecks current facts and recipes.
    Returned sources and manifest must still be compared with the canonical copies;
    neither the supplied manifest nor its import plan establishes Lean verification.
    No files, dependencies or compiled artifacts are written by this adapter.
    """
    inventory = selected_inventory(manifest)
    if "import_plan" in manifest and not isinstance(manifest["import_plan"], dict):
        raise ValueError("sparse certificate import_plan must be a bundle import plan")
    # Bundles recorded before the small-copy fallback existed regenerate without it.
    kwargs = {"module_prefix": manifest["module_prefix"], "import_plan": manifest.get("import_plan"),
              "small_copies": manifest.get("small_copies", False)}
    if manifest.get("shared_theory"):
        kwargs["shared_theory_module"] = manifest["shared_theory"]["module"]
    if manifest.get("ambient"):
        kwargs["ambient"] = manifest["ambient"]
    return generate(content, inventory["properties"], inventory, **kwargs)


def proof_problems(c, s, lean_dir: Path | None = None) -> list[str]:
    """Check freshness and the proof interface, never trusting a manifest status string."""
    data = s.sparse.manifest
    problems = []
    if input_digest(c) != data["input_sha256"]:
        problems.append("sparse certificate has stale canonical mathematical inputs")
    if s.lean is not None:
        from .content import lean_module_problems
        problems += lean_module_problems("sparse study", s.lean["module"], lean_dir or LEAN_DIR)
        if s.lean != data["lean"]:
            problems.append("sparse Lean interface differs from generated certificate")
        root = (lean_dir or LEAN_DIR).joinpath(*data["module_prefix"].split("."))
        for name, expected in data["source_sha256"].items():
            path = root / name
            if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest() != expected:
                problems.append(f"sparse generated source missing or stale: {data['module_prefix']}.{Path(name).stem}")
        if shared := data.get("shared_theory"):
            path = (lean_dir or LEAN_DIR).joinpath(*shared["module"].split(".")).with_suffix(".lean")
            if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest() != shared["source_sha256"]:
                problems.append(f"shared study theory missing or stale: {shared['module']}")
    return problems


def recipe_pattern(c, properties, recipe: str, axioms=(), ambient=()) -> tuple[int, Any]:
    from .content import parse_expr, evaluate, consistency_covered
    from .recipe_validation import validate_recipe
    expression = parse_expr(recipe)
    for literal in axioms:
        axiom = c.axioms.get(literal.lstrip("~"))
        if axiom is None or axiom.lean is None:
            raise ValueError(f"recipe axiom has no Lean statement: {literal}")
    validate_recipe(c, expression, axioms)
    if not consistency_covered(c, axioms):
        raise ValueError("recipe axioms have no recorded joint consistency")
    row = evaluate(c, expression, tuple(axioms))
    if row.contradictions:
        raise ValueError("contradictory sparse witness recipe")
    for ap in ambient:
        ad = row.derivations.get(ap)
        if ad is None or ad.status != "lean" or not ad.value:
            raise ValueError(f"sparse witness recipe does not satisfy ambient hypothesis {ap!r}")
    values = [row.derivations.get(p) for p in properties]
    if any(d is None or d.status != "lean" for d in values):
        raise ValueError("sparse witness recipe has an unverified or unknown property")
    return sum(bool(d.value) << i for i, d in enumerate(values)), expression


def conditional_witnesses(c, s) -> dict[int, list]:
    from .slices import Witness
    out = {}
    for entry in s.sparse.conditional_recipes:
        row, expression = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
        out.setdefault(row, []).append(Witness(expression, entry.axioms))
    return out


def check_witness(c, s, witness):
    """Revalidate an unconditional manifest witness against its exact signed row."""
    recipe, pattern = witness["recipe"], witness["pattern"]
    if problem_id := solution_id(recipe):
        check_solution(c, problem_id, s.properties, pattern, s.ambient)
    elif recipe_pattern(c, s.properties, recipe, ambient=s.ambient)[0] != word(pattern):
        raise ValueError("sparse witness pattern does not match its recipe")


def decide_sparse(c, s, row, *, checked=False, candidates=None, witnesses=None,
                  conditional=None, refutations=None):
    from .slices import Refuted, Witness, Independent, Open, Unresolved, row_problems
    if not 0 <= row < (1 << len(s.properties)):
        raise ValueError("row is outside the study's Boolean cube")
    sp = s.sparse
    if not checked:
        problems = proof_problems(c, s)
        if problems:
            raise ValueError("; ".join(problems))
    candidates = sp.candidates if candidates is None else candidates
    witnesses = sp.witnesses if witnesses is None else witnesses
    if row not in candidates:
        return (Refuted(sp.manifest["lean"]["coverage"], certificate=s.id) if s.lean is not None else
                Unresolved("candidate coverage is not yet formalised"))
    witness = witnesses.get(row)
    if witness is not None:
        from .content import parse_expr
        if not checked:
            check_witness(c, s, witness)
        if problem_id := solution_id(witness["recipe"]):
            from .slices import SolutionExpression
            return Witness(SolutionExpression(s.id, problem_id))
        return Witness(parse_expr(witness["recipe"]))
    conditional = (conditional_witnesses(c, s) if conditional is None else conditional).get(row, [])
    refutations = (conditional_refutations(c, s) if refutations is None else refutations).get(row, [])
    if conditional and refutations:
        from .content import consistency_covered
        t = refutations[0]  # conditional_refutations retains the study-clause priority order
        if consistency_covered(c, t.axioms):
            return Independent(conditional[0], t)
    questions = row_problems(c, s, row)
    return Open(questions[0][0]) if questions else Unresolved("candidate has no recorded unconditional witness or researched question")


def check_sparse(c, s, *, lean_dir: Path | None = None, prechecked_problems: list[str] | None = None):
    from .slices import SliceReport, Unresolved, Refuted
    problems = list(prechecked_problems) if prechecked_problems is not None else proof_problems(c, s, lean_dir)
    rep = SliceReport(s.id, {}, problems)
    candidates, witnesses = s.sparse.candidates, s.sparse.witnesses
    if s.lean is None and not s.in_progress:
        problems.append("sparse candidate coverage is not yet formalised")
    for row, witness in witnesses.items():
        try:
            check_witness(c, s, witness)
        except (ValueError, KeyError) as exc:
            problems.append(f"{witness['pattern']}: {exc}")
    try:
        conditional = conditional_witnesses(c, s)
        if set(conditional) - set(candidates):
            problems.append("conditional witness lies outside the candidate cover")
    except (ValueError, KeyError) as exc:
        problems.append(f"conditional sparse witness: {exc}")
        conditional = {}
    refutations = conditional_refutations(c, s)
    for row, pattern in candidates.items():
        try:
            result = decide_sparse(c, s, row, checked=True, candidates=candidates, witnesses=witnesses,
                                   conditional=conditional, refutations=refutations)
        except (ValueError, KeyError) as exc:
            problems.append(f"{pattern}: {exc}")
            continue
        rep.results[row] = result
        if isinstance(result, Unresolved) and not s.in_progress and not s.sparse.allow_unresolved:
            problems.append(f"{pattern}: {result.reason}")
        if isinstance(result, Refuted):
            problems.append(f"{pattern}: candidate is unexpectedly refuted")
    from .slices import Open, _open_problems
    problems += _open_problems(c, s, rep, {r for r, x in rep.results.items() if isinstance(x, Open)})
    # The whole cube is covered symbolically by the Lean coverage theorem; only the
    # sparse candidates are stored. Derived counts must include its complement.
    rep.notes.append(f"sparse: {len(candidates)} candidates; {(1 << len(s.properties)) - len(candidates)} outside the cover")
    return rep


def sparse_spaces(c, s) -> list[str]:
    from .content import parse_expr, expr_spaces
    recipes = [w["recipe"] for w in s.sparse.manifest["witnesses"] if not solution_id(w["recipe"])]
    recipes += [w.recipe for w in s.sparse.conditional_recipes]
    return list(dict.fromkeys(x for recipe in recipes for x in sorted(expr_spaces(parse_expr(recipe)))))


def _eligible_conditional_implications(c) -> list:
    """Return formal Lean-verified non-ZFC implication theorems with cited consistent axioms."""
    from .content import consistency_covered

    out = []
    for t in sorted(c.theorems.values(), key=lambda th: th.id):
        if t.kind != "implication" or t.zfc or t.status != "lean" or not t.lean:
            continue
        if any((ax := c.axioms.get(a.lstrip("~"))) is None or ax.lean is None for a in t.axioms):
            continue
        if not consistency_covered(c, t.axioms):
            continue
        out.append(t)
    return out


def _consistent_axiom_contexts(c, cond_theorems) -> list[tuple[tuple[str, ...], frozenset[str]]]:
    """Return deduplicated jointly consistent axiom contexts enabling at least one conditional theorem."""
    from .content import axiom_closure, consistency_covered

    raw_bases: list[tuple[str, ...]] = []
    seen_bases: set[tuple[str, ...]] = set()

    def add_base(lits) -> None:
        key = tuple(sorted(set(lits)))
        if not key or key in seen_bases:
            return
        if any((ax := c.axioms.get(a.lstrip("~"))) is None or ax.lean is None for a in key):
            return
        if not consistency_covered(c, key):
            return
        seen_bases.add(key)
        raw_bases.append(key)

    for t in cond_theorems:
        add_base(t.axioms)
    for rec in c.consistency:
        add_base(rec.axioms)

    raw_bases.sort(key=lambda b: (len(b), b))
    by_closure: dict[frozenset[str], tuple[str, ...]] = {}
    for base in raw_bases:
        cl = frozenset(axiom_closure(c, base))
        if not any(set(t.axioms) <= cl for t in cond_theorems):
            continue
        if cl not in by_closure:
            by_closure[cl] = base
    return sorted(((base, cl) for cl, base in by_closure.items()), key=lambda item: (len(item[0]), item[0]))


def conditional_refutations(c, s) -> dict[int, list]:
    """Applicable formal conditional refutations, retaining every recorded consistent context.

    Includes:
    1. Direct formal conditional implications (and slice chains) over ``s.properties`` and
       ``s.ambient`` (where any ambient literal in the forbidden assignment is positive);
    2. Multi-step formal conditional refutations under any jointly consistent axiom context
       (combining ZFC implications, induced clauses, side-condition implications, ambient
       hypotheses, and conditional implications through secondary/auxiliary properties).

    Only the finite candidate table is visited. These are deductions under their explicit
    assumptions, not claims of unconditional impossibility or independence. Resolution credit
    always requires explicitly recorded consistency evidence (``consistency_covered``).
    """
    from pysat.solvers import Solver
    from .content import axiom_closure, consistency_covered, induced_implications
    from .frontier import Theory
    from .slices import Refuted, study_clauses, violates

    out: dict[int, list] = {}
    seen_keys: dict[int, set[str]] = {}
    # Track closures already refuting each row so multi-step SAT skips redundant stronger contexts.
    refuted_closures: dict[int, list[frozenset[str]]] = {}

    props = set(s.properties)
    ambient = set(s.ambient)
    idx = {p: i for i, p in enumerate(s.properties)}

    def record(row: int, theorem_key: str, axioms: tuple[str, ...]) -> None:
        if theorem_key in seen_keys.setdefault(row, set()):
            return
        seen_keys[row].add(theorem_key)
        out.setdefault(row, []).append(Refuted(theorem_key, axioms))
        refuted_closures.setdefault(row, []).append(frozenset(axiom_closure(c, axioms)))

    # 1. Direct slice clauses (existing behaviour, preserving clause priority order).
    for clause in study_clauses(c, s, zfc=False):
        if clause.status != "lean" or any(not c.theorems[t].lean for t in clause.theorems):
            continue
        if any((axiom := c.axioms.get(a.lstrip("~"))) is None or axiom.lean is None
               for a in clause.axioms):
            continue
        if not consistency_covered(c, clause.axioms):
            continue
        for row in s.sparse.candidates:
            if violates(clause, s, row):
                record(row, clause.id, clause.axioms)

    # 2. Direct conditional implications that also reference ambient properties.
    eligible = _eligible_conditional_implications(c)
    if not eligible:
        return out

    direct_ambient = []
    for t in eligible:
        if not t.unconditional:
            continue
        tprops = t.properties()
        if not (tprops <= props | ambient) or not (tprops & ambient):
            continue
        forb = t.forbidden()
        if any(not v for p, v in forb if p in ambient):
            continue
        restricted = tuple((idx[p], v) for p, v in sorted(forb) if p in props)
        direct_ambient.append((len(restricted), t.id, t.axioms, restricted))
    direct_ambient.sort(key=lambda item: (item[0], item[1]))
    for _, tid, axioms, restricted in direct_ambient:
        for row in s.sparse.candidates:
            if all(bool((row >> i) & 1) == v for i, v in restricted):
                record(row, tid, axioms)

    # 3. Multi-step SAT refutations combining ZFC + conditional implications (including secondary
    #    properties and side conditions) per jointly consistent axiom context.
    contexts = _consistent_axiom_contexts(c, eligible)
    if not contexts or not s.sparse.candidates:
        return out

    theory = Theory(c)
    try:
        base_clauses = []
        for th in list(c.theorems.values()) + induced_implications(c, ()):
            if th.kind != "implication" or th.status != "lean" or th.axioms:
                continue
            base_clauses.append(
                [theory._lit(p, v) for p, v in th.implication_clause()]
                + [-theory._v("?" + cid) for _, cid in th.conditions]
            )
        for cond in c.conditions.values():
            for p, v in cond.implied_by:
                if p in c.properties:
                    base_clauses.append([-theory._lit(p, v), theory._v("?" + cond.id)])
        for p in s.properties:
            theory._v(p)
        for p in s.ambient:
            base_clauses.append([theory._lit(p, True)])

        # Pre-encode all eligible conditional implications with per-theorem selector variables.
        cond_encoded: list[tuple[Any, int, list[int]]] = []
        sel_to_thm: dict[int, Any] = {}
        for t in eligible:
            sel = theory._v("$cond_sel:" + t.id)
            cl = (
                [theory._lit(p, v) for p, v in t.implication_clause()]
                + [-theory._v("?" + cid) for _, cid in t.conditions]
                + [-sel]
            )
            cond_encoded.append((t, sel, cl))
            sel_to_thm[sel] = t

        coords = [theory.var[p] for p in s.properties]
        cand_assumptions = [
            (row, [v if (row >> i) & 1 else -v for i, v in enumerate(coords)])
            for row in s.sparse.candidates
        ]
    finally:
        theory.close()

    with Solver(bootstrap_with=base_clauses) as solver:
        for _, _, cl in cond_encoded:
            solver.add_clause(cl)
        for _, cl_closure in contexts:
            active_sels = [sel for t, sel, _ in cond_encoded if set(t.axioms) <= cl_closure]
            if not active_sels:
                continue
            for row, row_lits in cand_assumptions:
                if any(prev <= cl_closure for prev in refuted_closures.get(row, ())):
                    continue
                if not solver.solve(assumptions=row_lits + active_sels):
                    core = set(solver.get_core() or ())
                    core_thms = [sel_to_thm[s_var] for s_var in active_sels if s_var in core]
                    if not core_thms:
                        continue
                    used_axioms = tuple(sorted({a for th in core_thms for a in th.axioms}))
                    if not used_axioms or not consistency_covered(c, used_axioms):
                        continue
                    key = "--".join(sorted(th.id for th in core_thms))
                    record(row, key, used_axioms)
    return out


def sparse_status(c, s, report, *, refutations: dict[int, list] | None = None) -> dict:
    """Summarise candidates without treating conditional examples as ZFC witnesses.

    Existing outcome counts and bounds retain their unconditional meanings. New
    checked-resolution counts are available only for a valid formalised report;
    publication still requires the generated Lean interface checks.
    """
    from .slices import Open
    kinds = {k: sum(r.kind == k for r in report.results.values())
             for k in ("witness", "refuted", "independent", "open", "unresolved")}
    total, candidates = 1 << len(s.properties), len(s.sparse.candidates)
    kinds["refuted" if s.lean is not None else "unresolved"] += total - candidates
    conditional = []
    contexts = {}
    for entry in s.sparse.conditional_recipes:
        try:
            row, _ = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
        except (ValueError, KeyError):
            # The report retains the diagnostic; invalid recipes grant no coverage.
            continue
        if row in s.sparse.candidates:
            conditional.append({"row": s.sparse.candidates[row], "recipe": entry.recipe,
                                "axioms": list(entry.axioms)})
            contexts.setdefault(tuple(sorted(entry.axioms)), set()).add(row)
    checked = s.lean is not None and report.ok
    unconditional = {r for r, outcome in report.results.items() if outcome.kind == "witness"}
    independent = {r for r, outcome in report.results.items() if outcome.kind == "independent"}
    conditional_rows = set().union(*contexts.values()) if contexts else set()
    if refutations is None:
        refutations = conditional_refutations(c, s)
    refuted_contexts = {}
    for row, clauses in refutations.items():
        for clause in clauses:
            refuted_contexts.setdefault(tuple(sorted(clause.axioms)), set()).add(row)
    resolved = unconditional | independent | conditional_rows | set(refutations) if checked else set()
    additional = conditional_rows - unconditional - independent if checked else set()
    refuted_only = set(refutations) - unconditional - independent - conditional_rows if checked else set()
    context_counts = []
    if checked:
        for axioms in sorted(contexts.keys() | refuted_contexts.keys()):
            rows = contexts.get(axioms, set())
            counts = {"axioms": list(axioms), "witness_patterns": len(rows),
                      "conditional_only": len(rows - unconditional - independent)}
            if axioms in refuted_contexts:
                counts.update(refuted_patterns=len(refuted_contexts[axioms]),
                              conditional_refuted_only=len(refuted_contexts[axioms] & refuted_only))
            context_counts.append(counts)
    return {"slice": s.id, "name": s.name, "mode": "sparse", "in_progress": s.in_progress,
            "allow_unresolved": s.sparse.allow_unresolved,
            "properties": list(s.properties), "spaces": sparse_spaces(c, s),
            "rows": {"total": total, "candidates": candidates, **kinds,
                     "conditional_only": len(additional), "conditional_refuted_only": len(refuted_only),
                     "checked_resolved": len(resolved),
                     "without_checked_resolution": candidates - len(resolved)},
            "realised": {"min": kinds["witness"], "max": candidates},
            "resolution_counts_checked": checked,
            "conditional_contexts": context_counts,
            "check": {"ok": report.ok, "problems": report.problems, "notes": report.notes},
            "algorithm": {"status": "lean" if s.lean is not None else "not formalised", **(s.lean or {})},
            "open_problems": sorted({r.problem for r in report.results.values() if isinstance(r, Open)}),
            "conditional_witnesses": conditional}


def source_crosscheck(c, s, refs, *, limit=100000) -> list[dict]:
    """Compare sparse candidate sets using SAT projection, without dense clause minimisation.

    Source claims are compared, never used as canonical refutations. A projection cap
    fails explicitly rather than silently treating a partial source enumeration as complete.
    """
    from .enumerate import Theory
    from .pibase import Atom
    from .slices import row_str
    def diff(kind, ours, theirs):
        return {"slice": s.id, "source": "pi-base", "kind": kind, "subject": s.id,
                "ours": ours, "theirs": theirs}
    literals = [c.properties[p].pibase_literal for p in s.properties]
    ambient_literals = [c.properties[p].pibase_literal for p in s.ambient]
    if any(x is None for x in literals) or any(x is None for x in ambient_literals):
        return [diff("columns", "all properties", "some property has no pi-base cross-id")]
    theory = Theory(refs.pibase.theorem_list())
    try:
        for p, v in ambient_literals:
            theory.solver.add_clause([theory.lit(Atom(p, v))])
        coords = [theory.lit(Atom(p, v)) for p, v in literals]
        for v in coords:
            theory.solver.add_clause([v, -v])
        theirs = set()
        while theory.solver.solve(assumptions=theory.selectors):
            model = set(theory.solver.get_model())
            row = sum((v in model) << i for i, v in enumerate(coords))
            theirs.add(row)
            if len(theirs) > limit:
                raise ValueError("sparse pi-Base projection limit exceeded; comparison is incomplete")
            theory.solver.add_clause([-v if v in model else v for v in coords])
        ours = set(s.sparse.candidates)
        if ours == theirs:
            return []
        n = len(s.properties)
        return [diff("consistent-rows", [row_str(r, n) for r in sorted(ours - theirs)],
                     [row_str(r, n) for r in sorted(theirs - ours)])]
    finally:
        theory.solver.delete()


def register_recipe(content, expression):
    """Add anonymous recipe nodes to this scratch Content only."""
    from .content import Space, expr_str
    if isinstance(expression, str):
        return expression
    sid = expr_str(expression)
    if sid in content.spaces:
        return sid
    op, args = expression
    names = tuple(register_recipe(content, arg) for arg in args)
    typ = content.operators[op].lean
    if typ is None:
        raise ValueError(f"operator lacks a Lean type: {op}")
    for i, name in enumerate(names, 1):
        space = content.spaces[name]
        if space.lean is None:
            raise ValueError(f"space lacks a Lean type: {name}")
        typ = typ.replace("{arg" + str(i) + "}", "(" + space.lean["type"] + ")")
    content.spaces[sid] = Space(
        sid, sid, (), {}, op, names, (), {"type": typ}, "", Path("/tmp/study-witness")
    )
    return sid


def recipe_type(content, expression):
    """Expand the carrier type without registering scratch nodes."""
    if isinstance(expression, str):
        space = content.spaces[expression]
        if space.lean is None:
            raise ValueError(f"space lacks a Lean type: {expression}")
        return space.lean["type"]
    op, args = expression
    typ = content.operators[op].lean
    if typ is None:
        raise ValueError(f"operator lacks a Lean type: {op}")
    for i, arg in enumerate(args, 1):
        typ = typ.replace("{arg" + str(i) + "}", "(" + recipe_type(content, arg) + ")")
    return typ



CONDITIONAL_SHARD_THRESHOLD = 8
CONDITIONAL_SHARD_COUNT = 8


def _cond_shard_index(entry: ConditionalRecipe, shard_count: int) -> int:
    key = f"{entry.recipe}|{','.join(entry.axioms)}"
    return int(hashlib.sha256(key.encode("utf-8")).hexdigest(), 16) % shard_count


def render_conditional_shards(c, s, *, shard_count: int = CONDITIONAL_SHARD_COUNT) -> tuple[dict[str, str], dict[int, str]]:
    """Render sparse conditional witnesses as parallel Lean shard modules.

    Returns ``(module_sources_by_name, witness_index_to_module_name)`` when the study has
    at least ``CONDITIONAL_SHARD_THRESHOLD`` conditional recipes, or ``({}, {})`` otherwise
    so small synthetic studies stay inline in ``SliceCheck.lean``.
    """
    if len(s.sparse.conditional_recipes) < CONDITIONAL_SHARD_THRESHOLD:
        return {}, {}
    from .content import expr_spaces
    from .content_lean import (
        _lit, axiom_statement, generated_linter_options, needed_hand_written_modules,
        slice_lean_name,
    )
    from .conditional_lean import render_logic_pool, render_rules
    from .construction_lean import SharedProof, _required_context

    prefix = f"TopologyByExample.Generated.SliceCheckConditional{slice_lean_name(s)}"
    core_mod = prefix + "Core"
    buckets: dict[int, list[tuple[int, ConditionalRecipe]]] = {}
    for i, entry in enumerate(s.sparse.conditional_recipes):
        buckets.setdefault(_cond_shard_index(entry, shard_count), []).append((i, entry))

    shared_logic_pool: dict[tuple[int, str], str] = {}
    shared_rules: set[str] = set()
    shard_bodies: dict[int, tuple[str, set[str]]] = {}
    index_to_info: dict[int, tuple[str, str]] = {}

    from dataclasses import replace as _replace
    # Reuse read-only content fields and cached base-space rows across recipes; register_recipe
    # only inserts into scratch.spaces and _required_context copies any space it substitutes on.
    base_induced = c._induced
    for shard_idx in sorted(buckets):
        shard_mod = f"{prefix}{shard_idx:02d}"
        lines = []
        extra_space_mods: set[str] = set()
        for i, entry in buckets[shard_idx]:
            row, expr = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
            scratch = _replace(c, spaces=dict(c.spaces))
            scratch._induced = base_induced
            scratch.__dict__["_rows"] = {k: v for k, v in c._rows.items()
                                         if isinstance(k[0], str) and k[0] in c.spaces}
            for sp_id in expr_spaces(expr):
                sp = c.spaces[sp_id]
                if sp.lean and sp.lean.get("module"):
                    extra_space_mods.add(sp.lean["module"])
            sid = register_recipe(scratch, expr)
            ctx_decls = _required_context(scratch, [sid], entry.axioms, name_prefix=f'conditional{i}_')
            lines += ctx_decls
            typ = scratch.spaces[sid].lean['type']
            qualified_typ = re.sub(
                rf'\b(conditional{i}_contextAxiom\d+)\b',
                rf'{shard_mod}.\1',
                typ,
            )
            index_to_info[i] = (shard_mod, qualified_typ)
            pr = SharedProof(scratch, entry.axioms, logic_pool=shared_logic_pool, term_mode=True)
            amb_names = [pr.prove(sid, pid) for pid in s.ambient]
            names = [pr.prove(sid, pid) for pid in s.properties]
            shared_rules.update(pr.rules)
            hyps = ' '.join(f'(branchAxiom{j} : {axiom_statement(c, a)})' for j, a in enumerate(entry.axioms, 1))
            all_terms = ([_lit(c, pid, True, typ) for pid in s.ambient]
                         + [_lit(c, pid, bool(row & (1 << j)), typ) for j, pid in enumerate(s.properties)])
            all_names = amb_names + names
            conjunction = ' ∧ '.join('(' + t + ')' for t in all_terms)
            result = all_names[0] if len(all_names) == 1 else '⟨' + ', '.join(all_names) + '⟩'
            lines += [f'namespace conditionalProof{i}']
            for declaration in pr.declarations:
                lines += ['@[nolint unusedArguments]', *[ln.rstrip() for ln in declaration.splitlines()]]
            lines += [
                f'end conditionalProof{i}',
                f'open conditionalProof{i} in',
                f'theorem conditionalWitness{i} {hyps} : {conjunction} :=',
                f'  {result}',
                '',
            ]
        shard_bodies[shard_idx] = ("\n".join(lines), extra_space_mods)

    header_tpl = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# {title}

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.longDeclaration false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
set_option maxRecDepth 20000
set_option Elab.async false
{linters}
@[expose] public section

open Set Filter Topology Cardinal

namespace {ns}
"""
    linters = generated_linter_options(
        "Per-command style linters for hand-written source are a large share of these modules' cost.")
    core_decls = "\n".join(
        render_logic_pool(shared_logic_pool, private=False)
        + render_rules(c, shared_rules, private=False)
    )
    core_imports = ["public import TopologyByExample.Prelude", *[f"public import {m}" for m in needed_hand_written_modules(core_decls)]]
    sources: dict[str, str] = {
        core_mod: header_tpl.format(
            imports="\n".join(dict.fromkeys(core_imports)),
            title=f"Shared conditional proof templates for `{s.id}`",
            ns=core_mod,
            linters=linters,
        ) + core_decls + f"\nend {core_mod}\n"
    }
    for shard_idx, (body, extra_space_mods) in shard_bodies.items():
        shard_mod = f"{prefix}{shard_idx:02d}"
        shard_imports = [
            "public import TopologyByExample.Prelude",
            "public meta import TopologyByExample.Crosswalk.AssertDecl",
            f"public import {core_mod}",
            *[f"public import {m}" for m in needed_hand_written_modules(body, extra_modules=extra_space_mods)],
        ]
        sources[shard_mod] = (
            header_tpl.format(
                imports="\n".join(dict.fromkeys(shard_imports)),
                title=f"Conditional witness shard {shard_idx:02d} for `{s.id}`",
                ns=shard_mod,
                linters=linters,
            )
            + f"open {core_mod}\n\n"
            + body
            + f"\nend {shard_mod}\n"
        )
    return sources, index_to_info


_CHECK_BATCH_SIZE = 128


def _realises_check(c, manifest, entry, encoded):
    from .content import parse_expr
    prefix = manifest['module_prefix'] + '.Witnesses'
    row = manifest['declarations']['row']
    decl = prefix + '.realises' + str(entry['proof_index'])
    if solution_id(entry['recipe']):
        guard = f'@{prefix}.ambient X t ∧ ' if manifest.get('ambient') else ''
        return f'∃ X : Type, ∃ t : TopologicalSpace X, {guard}@{row} X t = {encoded}', decl
    typ = recipe_type(c, parse_expr(entry['recipe']))
    return f'{row} ({typ}) = {encoded}', decl


def _batched_examples(items: list[tuple[str, str]], *, batch_size: int = _CHECK_BATCH_SIZE) -> list[str]:
    """Emit kernel-checked ``example`` declarations, batching large tables to cut per-command overhead."""
    if len(items) < 32:
        return [f'example : {stmt} := {proof}' for stmt, proof in items]
    out: list[str] = []
    for start in range(0, len(items), batch_size):
        chunk = items[start:start + batch_size]
        if len(chunk) == 1:
            stmt, proof = chunk[0]
            out.append(f'example : {stmt} := {proof}')
        else:
            conj = ' ∧ '.join(f'({stmt})' for stmt, _ in chunk)
            proofs = ', '.join(proof for _, proof in chunk)
            out.append(f'example : {conj} :=\n  ⟨{proofs}⟩')
    return out


def _render_inline_conditional_witnesses(c, s) -> list[str]:
    from .content_lean import _lit, axiom_statement
    from .conditional_lean import render_logic_pool, render_rules
    from .construction_lean import SharedProof, _required_context

    conditional, rules, logic_pool = [], set(), {}
    for i, entry in enumerate(s.sparse.conditional_recipes):
        scratch = c.scratch_copy()
        row, expr = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
        sid = register_recipe(scratch, expr)
        conditional += _required_context(scratch, [sid], entry.axioms,
                                         name_prefix=f'conditional{i}_')
        typ = scratch.spaces[sid].lean['type']
        pr = SharedProof(scratch, entry.axioms, logic_pool=logic_pool)
        amb_names = [pr.prove(sid, pid) for pid in s.ambient]
        names = [pr.prove(sid, pid) for pid in s.properties]
        rules.update(pr.rules)
        hyps = ' '.join(f'(branchAxiom{j} : {axiom_statement(c, a)})' for j, a in enumerate(entry.axioms, 1))
        terms = ([_lit(c, pid, True, typ) for pid in s.ambient]
                 + [_lit(c, pid, bool(row & (1 << j)), typ) for j, pid in enumerate(s.properties)])
        all_names = amb_names + names
        conjunction = ' ∧ '.join('(' + t + ')' for t in terms)
        result = all_names[0] if len(all_names) == 1 else '⟨' + ', '.join(all_names) + '⟩'
        conditional += [f'namespace conditionalProof{i}']
        for declaration in pr.declarations:
            conditional += ['set_option maxHeartbeats 800000 in',
                            '-- Shared conditional proof reconstruction may exceed the default budget.',
                            'set_option linter.unusedTactic false in',
                            'set_option linter.unusedVariables false in',
                            '-- Shared facts retain a uniform explicit axiom context, even when unused.',
                            '@[nolint unusedArguments]']
            conditional += [line.rstrip() for line in declaration.splitlines()]
        conditional += [f'end conditionalProof{i}', f'open conditionalProof{i} in',
                        f'theorem conditionalWitness{i} {hyps} : {conjunction} :=',
                        f'  {result}',
                        f'assert_standard_axioms conditionalWitness{i}', '']
    return render_rules(c, rules) + render_logic_pool(logic_pool) + conditional


def render_conditional_check(c, s, conditional_shard_map: dict[int, tuple[str, str]] | None = None) -> list[str]:
    """Conditional witness checks (sharded re-exports or inline) inside ``SliceCheck.lean``."""
    from .content_lean import _lit, axiom_statement
    lines = ['', f'/-! Sparse study {s.id}: conditional witness checks. -/',
             f'namespace «sparse.{s.id}»', 'open _root_.Set Filter Topology Cardinal', '']
    if conditional_shard_map is None:
        lines += _render_inline_conditional_witnesses(c, s)
        return lines + [f'end «sparse.{s.id}»', '']
    for i, entry in enumerate(s.sparse.conditional_recipes):
        row, _ = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
        shard_mod, typ = conditional_shard_map[i]
        hyps = ' '.join(f'(branchAxiom{j} : {axiom_statement(c, a)})' for j, a in enumerate(entry.axioms, 1))
        args = ' '.join(f'branchAxiom{j}' for j in range(1, len(entry.axioms) + 1))
        terms = ([_lit(c, pid, True, typ) for pid in s.ambient]
                 + [_lit(c, pid, bool(row & (1 << j)), typ) for j, pid in enumerate(s.properties)])
        conjunction = ' ∧ '.join('(' + t + ')' for t in terms)
        lines += [
            f'theorem conditionalWitness{i} {hyps} : {conjunction} :=',
            f'  {shard_mod}.conditionalWitness{i} {args}',
            f'assert_standard_axioms conditionalWitness{i}',
            '',
        ]
    return lines + [f'end «sparse.{s.id}»', '']


SPARSE_CHECK_SHARD_THRESHOLD = 512
SPARSE_CHECK_SHARD_COUNT = 4


def _wrap_sparse_check_module(s, mod_name: str, body_lines: list[str], lean_dir: Path, *,
                              extra_imports: tuple[str, ...] = (),
                              use_classification: bool = True) -> str:
    from .content_lean import generated_linter_options, needed_hand_written_modules

    body_text = "\n".join(body_lines)
    imports = []
    if "assert_standard_axioms" in body_text:
        imports.append("meta import TopologyByExample.Crosswalk.AssertDecl")
    if use_classification:
        imports.append(f"import {s.lean['module']}")
    imports.extend(f"import {m}" for m in extra_imports)
    imports.extend(f"import {m}" for m in needed_hand_written_modules(body_text, lean_dir))
    linters = generated_linter_options(
        "Per-command style linters for hand-written source are a large share of this module's cost.")
    header = f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{chr(10).join(dict.fromkeys(imports))}

/-!
# Machine check of sparse study `{s.id}`

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand.

The generator was written by Claude (Anthropic's AI model), Codex (OpenAI's AI model) and
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.longDeclaration false
{linters}
universe u

namespace {mod_name}
"""
    return header + body_text + f"\nend {mod_name}\n"


def render_sparse_check_modules(c, s, lean_dir: Path | None = None, *,
                                shard_count: int = SPARSE_CHECK_SHARD_COUNT) -> dict[str, str]:
    """Render standalone parallel Lean check module(s) for one sparse study's unconditional bundle.

    Large studies (``candidate_count >= SPARSE_CHECK_SHARD_THRESHOLD``) split their candidate and
    witness row checks across ``shard_count`` parallel shards so Lake checks them concurrently.
    When the witness bundle is sharded, each check shard imports only the subset of `WitnessShard`
    modules whose `realises` theorems it checks, and non-zero shards bypass `StudyClassification`
    so they compile in parallel with it.
    """
    from .content_lean import LEAN_DIR, slice_lean_name

    lean_dir = LEAN_DIR if lean_dir is None else lean_dir
    base_mod = f"TopologyByExample.Generated.SliceCheckSparse{slice_lean_name(s)}"
    m = s.sparse.manifest
    prefix = m['module_prefix']
    shard_files = sorted(name for name in m['source_sha256'] if _SHARD_RE.fullmatch(name))
    k, w = m['candidate_count'], m['witness_count']
    if k < SPARSE_CHECK_SHARD_THRESHOLD or shard_count <= 1:
        extra = tuple(f"{prefix}.{Path(name).stem}" for name in shard_files)
        return {
            base_mod: _wrap_sparse_check_module(
                s, base_mod, render_check(c, s, include_conditional=False), lean_dir,
                extra_imports=extra,
            )
        }

    n = len(s.properties)
    d = m['declarations']
    cand_items = [
        (f'{d["candidates"]} ⟨{i}, of_decide_eq_true rfl⟩ = '
         f'(fun j : Fin {n} ↦ ({word(pattern)} : Nat).testBit j.val)', 'rfl')
        for i, pattern in enumerate(m['candidate_patterns'])
    ]
    wit_row_items = []
    wit_realises_by_shard: dict[int, list[tuple[str, str]]] = {i: [] for i in range(shard_count)}
    extra_witness_shards: dict[int, set[str]] = {i: set() for i in range(shard_count)}
    pattern_to_wshard = (
        partition_witness_shards(m['witnesses'], len(shard_files)) if shard_files else {}
    )
    wshard_count = len(shard_files)
    for i, entry in enumerate(m['witnesses']):
        encoded = f'(fun j : Fin {n} ↦ ({word(entry["pattern"])} : Nat).testBit j.val)'
        wit_row_items.append((f'{d["witness_rows"]} ⟨{i}, of_decide_eq_true rfl⟩ = {encoded}', 'rfl'))
        if shard_files:
            ws_idx = pattern_to_wshard[entry['pattern']]
            check_idx = min(shard_count - 1, ws_idx * shard_count // wshard_count)
            extra_witness_shards[check_idx].add(f"{prefix}.WitnessShard{ws_idx:02d}")
        else:
            check_idx = min(shard_count - 1, i * shard_count // max(w, 1))
        wit_realises_by_shard[check_idx].append(_realises_check(c, m, entry, encoded))

    def _slice(items, idx):
        size = (len(items) + shard_count - 1) // shard_count
        return items[idx * size:(idx + 1) * size]

    out: dict[str, str] = {}
    for idx in range(shard_count):
        mod_name = f"{base_mod}{idx:02d}"
        if idx == 0:
            lines = render_check(
                c, s, include_conditional=False,
                cand_items=_slice(cand_items, 0),
                wit_row_items=_slice(wit_row_items, 0),
                wit_realises_items=wit_realises_by_shard[0],
            )
            extra = tuple(sorted(extra_witness_shards[0]))
            out[mod_name] = _wrap_sparse_check_module(
                s, mod_name, lines, lean_dir, extra_imports=extra, use_classification=True,
            )
        else:
            lines = [
                '', f'/-! Sparse study {s.id}: table and witness carrier checks (shard {idx:02d}). -/',
                f'namespace «sparse.{s.id}.shard{idx:02d}»',
                'open _root_.Set Filter Topology Cardinal',
                '-- Exact equalities can unfold large finite tables.',
                'set_option maxRecDepth 20000', '',
                *_batched_examples(_slice(cand_items, idx)),
                *_batched_examples(_slice(wit_row_items, idx)),
                *_batched_examples(wit_realises_by_shard[idx]),
                f'end «sparse.{s.id}.shard{idx:02d}»', '',
            ]
            extra = (
                f"{prefix}.CandidateCoverage",
                f"{prefix}.AllWitnessRows",
                *sorted(extra_witness_shards[idx]),
            )
            out[mod_name] = _wrap_sparse_check_module(
                s, mod_name, lines, lean_dir, extra_imports=extra, use_classification=False,
            )
    return out


def render_sparse_check_module(c, s, lean_dir: Path | None = None) -> tuple[str, str]:
    """Single-module entry point kept for callers expecting one module."""
    mods = render_sparse_check_modules(c, s, lean_dir, shard_count=1)
    return next(iter(mods.items()))


def render_check(c, s, *, conditional_shard_map: dict[int, tuple[str, str]] | None = None,
                 include_conditional: bool = True,
                 cand_items: list[tuple[str, str]] | None = None,
                 wit_row_items: list[tuple[str, str]] | None = None,
                 wit_realises_items: list[tuple[str, str]] | None = None) -> list[str]:
    """Bind the generated sparse interface to the current record, with no cube scan.

    These kernel-checked equalities, not the manifest's status or claimed digests,
    establish that the compiled cover and witnesses describe this exact study.
    """
    from .content_lean import _expr, _lit, axiom_statement
    from .conditional_lean import render_logic_pool, render_rules
    from .construction_lean import SharedProof, _required_context
    m = s.sparse.manifest
    n, k, w = len(s.properties), m['candidate_count'], m['witness_count']
    d, proof = m['declarations'], s.lean
    lines = ['', f'/-! Sparse study {s.id}: exact properties, tables and witness carriers. -/',
             f'namespace «sparse.{s.id}»', 'open _root_.Set Filter Topology Cardinal',
             '-- Exact equalities can unfold large finite tables.',
             'set_option maxRecDepth 20000', '']
    lines += [f'example : Fin {k} → Fin {n} → Bool := {d["candidates"]}',
              f'example : Fin {w} → Fin {n} → Bool := {d["witness_rows"]}',
              f'example : (Fin {n} → Bool) → TopologyByExample.Slices.Sparse.Outcome {w} {k} := {d["classify"]}']
    ambient = tuple(s.ambient)
    amb_binders = ''.join(f' (h_amb_{i} : {_expr(c, pid, "X")})' for i, pid in enumerate(ambient))
    amb_args = ''.join(f' h_amb_{i}' for i in range(len(ambient)))
    for i, pid in enumerate(s.properties):
        lines += [f'example (X : Type u) [TopologicalSpace X] :',
                  f'    {d["row"]} X ⟨{i}, by decide⟩ =',
                  f'      @decide ({_expr(c, pid, "X")}) (Classical.propDecidable _) := rfl']
    if ambient:
        amb_decl = m['module_prefix'] + '.Witnesses.ambient'
        amb_prop = ' ∧ '.join(f'({_expr(c, pid, "X")})' for pid in ambient)
        lines += [f'example (X : Type u) [TopologicalSpace X] : {amb_decl} X = ({amb_prop}) := rfl',
                  f'example : {d["realised"]} =',
                  f'    {{r : Fin {n} → Bool | ∃ X : Type, ∃ t : TopologicalSpace X, @{amb_decl} X t ∧ @{d["row"]} X t = r}} := rfl']
    else:
        lines += [f'example : {d["realised"]} =',
                  f'    {{r : Fin {n} → Bool | ∃ X : Type, ∃ t : TopologicalSpace X, @{d["row"]} X t = r}} := rfl']
    if cand_items is None:
        use_term_fin = k >= 32
        cand_items = [
            (f'{d["candidates"]} ⟨{i}, {"of_decide_eq_true rfl" if use_term_fin else "by decide"}⟩ = '
             f'(fun j : Fin {n} ↦ ({word(pattern)} : Nat).testBit j.val)', 'rfl')
            for i, pattern in enumerate(m['candidate_patterns'])
        ]
    lines += _batched_examples(cand_items)
    if wit_row_items is None or wit_realises_items is None:
        wit_row_items = []
        wit_realises_items = []
        use_term_wit = w >= 32
        for i, entry in enumerate(m['witnesses']):
            encoded = f'(fun j : Fin {n} ↦ ({word(entry["pattern"])} : Nat).testBit j.val)'
            wit_row_items.append(
                (f'{d["witness_rows"]} ⟨{i}, {"of_decide_eq_true rfl" if use_term_wit else "by decide"}⟩ = {encoded}', 'rfl')
            )
            wit_realises_items.append(_realises_check(c, m, entry, encoded))
    lines += _batched_examples(wit_row_items)
    lines += _batched_examples(wit_realises_items)
    lines += [f'example (r : Fin {n} → Bool) : {d["classify"]} r =',
              f'    TopologyByExample.Slices.Sparse.classify {d["witness_rows"]} {d["candidates"]} r := rfl',
              f'example (r : Fin {n} → Bool) :',
              f'    TopologyByExample.Slices.Sparse.Outcome.Correct {d["realised"]}',
              f'      {d["witness_rows"]} {d["candidates"]} r ({d["classify"]} r) := {proof["correctness"]} r',
              f'example (X : Type u) [TopologicalSpace X]{amb_binders} :',
              f'    ∃ i, {d["row"]} X = {d["candidates"]} i := {proof["coverage"]} X{amb_args}',
              f'example : {d["realised"]}.ncard ∈ Set.Icc {w} {k} := {proof["bounds"]}']
    lines += [f'assert_standard_axioms {proof[key]}' for key in ('correctness', 'coverage', 'bounds')]
    if not include_conditional:
        return lines + [f'end «sparse.{s.id}»', '']
    if conditional_shard_map:
        for i, entry in enumerate(s.sparse.conditional_recipes):
            row, _ = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
            shard_mod, typ = conditional_shard_map[i]
            hyps = ' '.join(f'(branchAxiom{j} : {axiom_statement(c, a)})' for j, a in enumerate(entry.axioms, 1))
            args = ' '.join(f'branchAxiom{j}' for j in range(1, len(entry.axioms) + 1))
            terms = ([_lit(c, pid, True, typ) for pid in s.ambient]
                     + [_lit(c, pid, bool(row & (1 << j)), typ) for j, pid in enumerate(s.properties)])
            conjunction = ' ∧ '.join('(' + t + ')' for t in terms)
            lines += [
                f'theorem conditionalWitness{i} {hyps} : {conjunction} :=',
                f'  {shard_mod}.conditionalWitness{i} {args}',
                f'assert_standard_axioms conditionalWitness{i}',
                '',
            ]
        return lines + [f'end «sparse.{s.id}»', '']
    conditional, rules, logic_pool = [], set(), {}
    for i, entry in enumerate(s.sparse.conditional_recipes):
        scratch = c.scratch_copy()
        row, expr = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient)
        sid = register_recipe(scratch, expr)
        conditional += _required_context(scratch, [sid], entry.axioms,
                                         name_prefix=f'conditional{i}_')
        typ = scratch.spaces[sid].lean['type']
        pr = SharedProof(scratch, entry.axioms, logic_pool=logic_pool)
        amb_names = [pr.prove(sid, pid) for pid in s.ambient]
        names = [pr.prove(sid, pid) for pid in s.properties]
        rules.update(pr.rules)
        hyps = ' '.join(f'(branchAxiom{j} : {axiom_statement(c, a)})' for j, a in enumerate(entry.axioms, 1))
        terms = ([_lit(c, pid, True, typ) for pid in s.ambient]
                 + [_lit(c, pid, bool(row & (1 << j)), typ) for j, pid in enumerate(s.properties)])
        all_names = amb_names + names
        conjunction = ' ∧ '.join('(' + t + ')' for t in terms)
        result = all_names[0] if len(all_names) == 1 else '⟨' + ', '.join(all_names) + '⟩'
        conditional += [f'namespace conditionalProof{i}']
        for declaration in pr.declarations:
            conditional += ['set_option maxHeartbeats 800000 in',
                            '-- Shared conditional proof reconstruction may exceed the default budget.',
                            'set_option linter.unusedTactic false in',
                            'set_option linter.unusedVariables false in',
                            '-- Shared facts retain a uniform explicit axiom context, even when unused.',
                            '@[nolint unusedArguments]']
            conditional += [line.rstrip() for line in declaration.splitlines()]
        conditional += [f'end conditionalProof{i}', f'open conditionalProof{i} in',
                        f'theorem conditionalWitness{i} {hyps} : {conjunction} :=',
                        f'  {result}',
                        f'assert_standard_axioms conditionalWitness{i}', '']
    lines += render_rules(c, rules) + render_logic_pool(logic_pool) + conditional
    return lines + [f'end «sparse.{s.id}»', '']
