"""SAT projections and verified construction recipes for sparse studies.

Installed studies read only their selected witnesses and the canonical catalogue.
The solver and the signed rule engine are tested independently of the library build.
"""
from __future__ import annotations

from dataclasses import dataclass, field, fields, is_dataclass
from functools import lru_cache
import hashlib
import json
from pathlib import Path
from typing import Any

from .catalogue_recipes import solution_id, solution_ids, substitute, with_carriers


FORMAT = "topology-by-example.sparse-study.v1"
WITNESSES_FORMAT = "topology-by-example.sparse-witnesses.v1"


def solution_literals(properties, pattern, ambient=()):
    if len(pattern) != len(properties) or set(pattern) - {"0", "1"}:
        raise ValueError("invalid solution pattern")
    return [(p, True) for p in ambient] + [(p, b == "1") for p, b in zip(properties, pattern)]


@dataclass
class _SolutionBatch:
    catalogue: tuple
    carriers: Any


def solution_catalogue(content, witnesses, *, base_catalogue=None):
    """Read the statement and award files once per batch, never across checks."""
    from .reconstruction import catalogue_rows

    recipes = [w["recipe"] for w in witnesses if solution_ids(w["recipe"])]
    if not recipes:
        return None
    catalogue = catalogue_rows(content) if base_catalogue is None else base_catalogue
    ids = {pid for r in recipes if not solution_id(r) for pid in solution_ids(r)}
    return _SolutionBatch(catalogue, with_carriers(content, catalogue, ids) if ids else None)


def check_solution(content, problem_id, properties, pattern, ambient=(), *, catalogue=None):
    from .reconstruction import can_reconstruct
    wanted = solution_literals(properties, pattern, ambient)
    if isinstance(catalogue, _SolutionBatch):
        catalogue = catalogue.catalogue
    if not can_reconstruct(content, problem_id, wanted, catalogue=catalogue):
        raise ValueError(f"{problem_id} does not establish the full study pattern and ambient hypotheses")


# These fields only affect presentation or provenance, not generated proof statements.
_PRESENTATION = frozenset({"body", "path", "name", "aliases", "references", "cross_ids", "sources",
                          "forms", "role", "example", "example_name", "hypothesis_phrase", "order", "notes",
                          "literature_search", "abbreviation", "negation", "consistency"})


#: the values that are their own mathematical content
_PLAIN = frozenset({str, int, bool, float, type(None)})
#: for each class of record met: the names of its mathematical fields
_MATHEMATICAL_FIELDS: dict[type, tuple[str, ...]] = {}


def _mathematical(value: Any, _plain=_PLAIN, _fields=_MATHEMATICAL_FIELDS) -> Any:
    # (asked of every value of every record, some hundreds of thousands of times for a content:
    # the commonest kinds are told by their exact type first; the general tests follow)
    kind = type(value)
    if kind in _plain:
        return value
    if kind is tuple or kind is list:
        return [v if type(v) in _plain else _mathematical(v) for v in value]
    if kind is dict:
        if not value:
            return {}
        return {
            k if type(k) is str else str(k): v if type(v) in _plain else _mathematical(v)
            for k, v in sorted(value.items())
        }
    names = _fields.get(kind)
    if names is not None:
        return {
            name: val if type(val) in _plain else _mathematical(val)
            for name in names
            for val in (getattr(value, name),)
        }
    if is_dataclass(value):
        names = tuple(f.name for f in fields(value)
                      if not f.name.startswith("_") and f.name not in _PRESENTATION)
        if not isinstance(value, type):
            _fields[kind] = names
        return {
            name: val if type(val) in _plain else _mathematical(val)
            for name in names
            for val in (getattr(value, name),)
        }
    if isinstance(value, dict):
        return {str(k): _mathematical(v) for k, v in sorted(value.items())}
    if isinstance(value, (tuple, list)):
        return [_mathematical(v) for v in value]
    if isinstance(value, (set, frozenset)):
        return sorted((_mathematical(v) for v in value), key=lambda v: json.dumps(v, sort_keys=True))
    if isinstance(value, Path):
        return str(value)
    return value


try:
    from ._query import mathematical_json as _NATIVE_JSON
except ImportError:  # the extension is not built, or is an older one
    _NATIVE_JSON = None


def _record_fields(value: Any) -> tuple[str, ...] | None:
    """For ``_query.mathematical_json``: the names of the mathematical fields of a record, as
    :func:`_mathematical` takes them (``None`` for a value that is not a record)."""
    kind = type(value)
    names = _MATHEMATICAL_FIELDS.get(kind)
    if names is None and is_dataclass(value) and not isinstance(value, type):
        names = _MATHEMATICAL_FIELDS[kind] = tuple(
            f.name for f in fields(value) if not f.name.startswith("_") and f.name not in _PRESENTATION)
    return names


#: the collections of a content whose mathematical records :func:`input_digest` hashes
_DIGESTED = ("properties", "operators", "axioms", "spaces", "theorems", "conditions",
             "families", "property_order", "consistency")


def input_digest(content) -> str:
    """Hash mathematical records, excluding prose, studies and generated artifacts.

    Including property order preserves deterministic derivation preferences. Study order and
    witness recipes are separately bound by the manifest's own digest/source generation.

    The digest is of the JSON text of :func:`_mathematical` of the records. The Rust kernel
    (``_query.mathematical_json``) writes that text in one pass over them when they hold only
    the usual kinds of values, and declines otherwise.
    """
    from .profile_clauses import checked_clauses
    from .reuse_evidence import named_facts

    numbers = {p: i for i, p in enumerate(sorted(content.properties), 1)}
    extra = {"profile_clauses": list(checked_clauses(content, numbers)),
             "named_evidence": list(named_facts(content))}
    if _NATIVE_JSON is not None:
        text = _NATIVE_JSON({**{k: getattr(content, k) for k in _DIGESTED}, **extra}, _record_fields)
        if text is not None:
            return hashlib.sha256(text).hexdigest()
    return json_digest({**{k: _mathematical(getattr(content, k)) for k in _DIGESTED}, **extra})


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
    _witnesses_config: dict | None = field(default=None, repr=False, compare=False)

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


_WITNESSES_CONFIG_CACHE: dict[tuple, dict] = {}


def load_witnesses_config(path: Path, properties) -> dict:
    """Load and validate a tracked per-study witnesses.json configuration."""
    n = len(properties)
    stat_key = None
    try:
        st = path.stat()
        stat_key = (str(path), st.st_mtime_ns, st.st_size, st.st_ino, n)
        cached = _WITNESSES_CONFIG_CACHE.get(stat_key)
        if cached is not None:
            return {"format": cached["format"], "witnesses": [dict(w) for w in cached["witnesses"]]}
    except OSError:
        pass
    data = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict) or data.get("format") != WITNESSES_FORMAT:
        raise ValueError(f"unrecognised sparse witnesses format in {path}")
    if set(data) != {"format", "witnesses"}:
        raise ValueError(f"expected only format and witnesses in {path}")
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
        solution_ids(w["recipe"])
        if w["pattern"] in seen:
            raise ValueError(f"duplicate witness pattern in {path}: {w['pattern']}")
        seen.add(w["pattern"])
    if stat_key is not None:
        if len(_WITNESSES_CONFIG_CACHE) >= 64:
            _WITNESSES_CONFIG_CACHE.clear()
        _WITNESSES_CONFIG_CACHE[stat_key] = {"format": data["format"], "witnesses": [dict(w) for w in raw_witnesses]}
    return data


def write_witnesses_config(path: Path, config: dict) -> None:
    """Write a tracked per-study witnesses.json file."""
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")


def _implication_theory(content) -> tuple[dict[str, int], list[list[int]]]:
    """The Lean-verified ZFC implications, including induced ones and side conditions."""
    from .content import induced_implications

    var: dict[str, int] = {}

    def v(name: str) -> int:
        if name not in var:
            var[name] = len(var) + 1
        return var[name]

    for p in content.properties:
        v(p)
    clauses = []
    for th in list(content.theorems.values()) + induced_implications(content, ()):
        if th.kind != "implication" or th.status != "lean" or th.axioms:
            continue
        clauses.append([v(p) if val else -v(p) for p, val in th.implication_clause()]
                       + [-v("?" + cid) for _, cid in th.conditions])
    for cond in content.conditions.values():
        for p, val in cond.implied_by:
            if p in content.properties:
                clauses.append([-v(p) if val else v(p), v("?" + cond.id)])
    return var, clauses


def candidate_theory(content) -> tuple[dict[str, int], list[list[int]]]:
    """The variables and clauses every study's candidates are enumerated from: the Lean-verified
    implications of ZFC, with their side conditions. The same for every study of a content, so
    :func:`ensure_sparse_manifests` makes them once."""
    var, clauses = _implication_theory(content)
    from .profile_clauses import checked_clauses
    clauses.extend(list(clause) for clause in checked_clauses(content, var))
    return var, clauses


try:
    from ._query import Projector as _NATIVE_PROJECTOR
except ImportError:  # the extension is not built: the SAT solver enumerates
    _NATIVE_PROJECTOR = None

#: how many decisions and conflicts the native search of :func:`enumerate_candidates` may take
#: before the SAT solver is asked instead (the content's studies take a few per candidate)
_PROJECTION_BUDGET = 2_000_000


_PROJECTOR_CACHE: dict[tuple[int, int, int], tuple[Any, Any]] = {}


def candidate_projector(theory):
    """``theory`` (:func:`candidate_theory`) prepared for :func:`enumerate_candidates`, for a
    caller that enumerates several studies; ``None`` when the native search cannot be used."""
    if _NATIVE_PROJECTOR is None:
        return None
    var, clauses = theory
    key = (id(clauses), len(var), len(clauses))
    hit = _PROJECTOR_CACHE.get(key)
    if hit is not None and hit[0] is clauses:
        return hit[1]
    try:
        proj = _NATIVE_PROJECTOR(len(var), clauses)
    except (TypeError, ValueError, OverflowError):
        return None
    if len(_PROJECTOR_CACHE) >= 16:
        _PROJECTOR_CACHE.clear()
    _PROJECTOR_CACHE[key] = (clauses, proj)
    return proj


#: what the native search found: (projector, patterns) by the projector's id, the coordinates and
#: ambient variables, the limit and the budget (with another budget it may leave it to the solver)
_ENUM_CAND_CACHE: dict[tuple, tuple[object, tuple[str, ...]]] = {}


def enumerate_candidates(content, properties, *, ambient=(), candidate_limit=100000, theory=None,
                         projector=None) -> list[str]:
    """Enumerate canonical SAT-projected candidate patterns for a sparse study (``theory``:
    :func:`candidate_theory` of the content, if the caller has it; ``projector``:
    :func:`candidate_projector` of that theory).

    The patterns are the projections onto the study's properties of the models of the theory,
    in order: a set fixed by the clauses. The native search (``_query.Projector``,
    ``tbe_kernels::satproject``) finds it when it can; the reference asks a SAT solver for one
    model after another."""
    var, clauses = theory if theory is not None else candidate_theory(content)
    if projector is None:
        projector = candidate_projector((var, clauses))
    var, clauses = dict(var), list(clauses)
    for p in (*properties, *ambient):
        var.setdefault(p, len(var) + 1)
    coords = [var[p] for p in properties]

    if projector is not None and type(candidate_limit) is int and 0 <= candidate_limit < 2**62:
        amb = [var[p] for p in ambient]
        ckey = (id(projector), tuple(coords), tuple(amb), candidate_limit, _PROJECTION_BUDGET)
        hit = _ENUM_CAND_CACHE.get(ckey)
        if hit is not None and hit[0] is projector:
            return list(hit[1])
        try:
            found = projector.project(coords, amb, candidate_limit, _PROJECTION_BUDGET)
        except (TypeError, ValueError, OverflowError):
            found = None
        if found == "limit":
            raise ValueError("candidate limit exceeded; projection is not sparse enough")
        if isinstance(found, list):
            found.sort()
            if len(_ENUM_CAND_CACHE) >= 256:
                _ENUM_CAND_CACHE.clear()
            _ENUM_CAND_CACHE[ckey] = (projector, tuple(found))
            return found

    from pysat.solvers import Solver

    clauses += [[var[p]] for p in ambient]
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


def enumerate_candidates_batch(
    content,
    studies,
    *,
    candidate_limit: int = 100000,
    theory=None,
    projector=None,
) -> dict[str, list[str]]:
    """Batch-enumerate canonical SAT-projected candidate patterns across ``studies`` in parallel
    using Rust ``Projector.project_many`` when available, falling back per study to
    :func:`enumerate_candidates`."""
    study_list = list(studies)
    if not study_list:
        return {}
    if theory is None:
        theory = candidate_theory(content)
    if projector is None:
        projector = candidate_projector(theory)
    out: dict[str, list[str]] = {}
    if (
        projector is not None
        and hasattr(projector, "project_many")
        and type(candidate_limit) is int
        and 0 <= candidate_limit < 2**62
    ):
        var = theory[0]
        jobs = []
        job_studies = []
        job_ckeys = []
        for s in study_list:
            if all(p in var for p in s.properties) and all(p in var for p in s.ambient):
                coords = [var[p] for p in s.properties]
                amb = [var[p] for p in s.ambient]
                ckey = (id(projector), tuple(coords), tuple(amb), candidate_limit, _PROJECTION_BUDGET)
                hit = _ENUM_CAND_CACHE.get(ckey)
                if hit is not None and hit[0] is projector:
                    out[s.id] = list(hit[1])
                    continue
                jobs.append((coords, amb, candidate_limit, _PROJECTION_BUDGET))
                job_studies.append(s)
                job_ckeys.append(ckey)
        if jobs:
            try:
                results = projector.project_many(jobs)
            except (TypeError, ValueError, OverflowError):
                results = None
            if results is not None:
                for s, ckey, found in zip(job_studies, job_ckeys, results, strict=True):
                    if found == "limit":
                        raise ValueError("candidate limit exceeded; projection is not sparse enough")
                    if isinstance(found, list):
                        found.sort()
                        if len(_ENUM_CAND_CACHE) >= 256:
                            _ENUM_CAND_CACHE.clear()
                        _ENUM_CAND_CACHE[ckey] = (projector, tuple(found))
                        out[s.id] = found
    for s in study_list:
        if s.id not in out:
            out[s.id] = enumerate_candidates(
                content,
                s.properties,
                ambient=s.ambient,
                candidate_limit=candidate_limit,
                theory=theory,
                projector=projector,
            )
    return out


def build_manifest(content, properties, config: dict, *, ambient=(), lean_dir: Path | None = None,
                   digest: str | None = None, theory=None, projector=None) -> dict:
    """Build a complete sparse study manifest on demand from witnesses.json and current content."""
    properties_list = list(properties)
    ambient_list = list(ambient)
    patterns = enumerate_candidates(content, properties_list, ambient=ambient_list, theory=theory,
                                    projector=projector)
    candidate_set = set(patterns)
    ordered_witnesses = sorted(config["witnesses"], key=lambda w: word(w["pattern"]))
    if any(w["pattern"] not in candidate_set for w in ordered_witnesses):
        raise ValueError("a witness in witnesses.json is absent from the canonical candidate cover")

    return {
        "format": FORMAT, "external_sat": True,
        "properties": properties_list, "ambient": ambient_list,
        "candidate_patterns": patterns, "witnesses": ordered_witnesses,
        "candidate_count": len(patterns), "witness_count": len(ordered_witnesses),
        "unresolved_candidate_count": len(patterns) - len(ordered_witnesses),
        "input_sha256": digest if digest is not None else input_digest(content),
    }

#: Bounded cache of sparse study manifests keyed by (input_digest, study_id, properties, ambient, witnesses_stat).
_SPARSE_MANIFEST_CACHE: dict[tuple, tuple[list[str], list[dict]]] = {}


def _witnesses_stat_key(path: Path | None) -> tuple | None:
    if path is None:
        return None
    try:
        st = path.stat()
    except OSError:
        return None
    return (str(path), st.st_mtime_ns, st.st_size, st.st_ino)


def ensure_sparse_manifests(content, *, lean_dir=None, force=False):
    """Compute each projection in memory. There is no on-disk proof cache."""
    studies = [s for s in content.slices.values() if s.sparse is not None]
    if not studies:
        return []
    digest = input_digest(content)
    if not force:
        cache_keys = [
            (digest, study.id, tuple(study.properties), tuple(study.ambient),
             _witnesses_stat_key(study.sparse.witnesses_path))
            for study in studies
        ]
        if all(k[-1] is not None and k in _SPARSE_MANIFEST_CACHE for k in cache_keys):
            for study, key in zip(studies, cache_keys, strict=True):
                patterns, ordered_witnesses = _SPARSE_MANIFEST_CACHE[key]
                study.sparse.manifest = {
                    "format": FORMAT, "external_sat": True,
                    "properties": list(study.properties), "ambient": list(study.ambient),
                    "candidate_patterns": list(patterns), "witnesses": ordered_witnesses,
                    "candidate_count": len(patterns), "witness_count": len(ordered_witnesses),
                    "unresolved_candidate_count": len(patterns) - len(ordered_witnesses),
                    "input_sha256": digest,
                }
            return [study.id for study in studies]
    theory = candidate_theory(content)
    projector = candidate_projector(theory)
    precomputed: dict[str, list[str]] = {}
    if projector is not None and hasattr(projector, "project_many") and len(studies) >= 2:
        var = dict(theory[0])
        jobs = []
        for study in studies:
            for p in (*study.properties, *study.ambient):
                var.setdefault(p, len(var) + 1)
            coords = [var[p] for p in study.properties]
            units = [var[p] for p in study.ambient]
            jobs.append((coords, units, 100000, _PROJECTION_BUDGET))
        try:
            results = projector.project_many(jobs)
        except (TypeError, ValueError, OverflowError):
            results = None
        if results is not None:
            for study, found in zip(studies, results, strict=True):
                if found == "limit":
                    raise ValueError("candidate limit exceeded; projection is not sparse enough")
                if isinstance(found, list):
                    found.sort()
                    precomputed[study.id] = found
    for study in studies:
        config = study.sparse._witnesses_config
        if config is None:
            config = load_witnesses_config(study.sparse.path, study.properties)
            study.sparse._witnesses_config = config
        patterns = precomputed.get(study.id)
        if patterns is not None:
            properties_list = list(study.properties)
            ambient_list = list(study.ambient)
            candidate_set = set(patterns)
            ordered_witnesses = sorted(config["witnesses"], key=lambda w: word(w["pattern"]))
            if any(w["pattern"] not in candidate_set for w in ordered_witnesses):
                raise ValueError("a witness in witnesses.json is absent from the canonical candidate cover")
            study.sparse.manifest = {
                "format": FORMAT, "external_sat": True,
                "properties": properties_list, "ambient": ambient_list,
                "candidate_patterns": patterns, "witnesses": ordered_witnesses,
                "candidate_count": len(patterns), "witness_count": len(ordered_witnesses),
                "unresolved_candidate_count": len(patterns) - len(ordered_witnesses),
                "input_sha256": digest,
            }
            wstat = _witnesses_stat_key(study.sparse.witnesses_path)
            if wstat is not None:
                if len(_SPARSE_MANIFEST_CACHE) >= 128:
                    _SPARSE_MANIFEST_CACHE.clear()
                _SPARSE_MANIFEST_CACHE[(digest, study.id, tuple(study.properties), tuple(study.ambient), wstat)] = (
                    list(patterns), ordered_witnesses
                )
        else:
            study.sparse.manifest = build_manifest(content, study.properties, config, ambient=study.ambient,
                                                   digest=digest, theory=theory, projector=projector)
    return [study.id for study in studies]


def load_sparse(root: Path, raw: dict, properties, ambient=(), *, read_manifest=True) -> SparseStudy:
    """Read a selected witness inventory, rejecting path escapes and unexpected fields."""
    if (not isinstance(raw, dict) or "witnesses" not in raw or
            set(raw) - {"witnesses", "conditional_recipes", "allow_unresolved"}):
        raise ValueError("'sparse' needs witnesses and optional conditional_recipes/allow_unresolved")
    allow_unresolved = raw.get("allow_unresolved", False)
    if type(allow_unresolved) is not bool:
        raise ValueError("sparse allow_unresolved must be a boolean")
    rel = raw["witnesses"]
    if not isinstance(rel, str) or not rel or Path(rel).is_absolute():
        raise ValueError("sparse witness inventory must be a content-root-relative path")
    path = (root / rel).resolve()
    if not path.is_relative_to(root.resolve()):
        raise ValueError("sparse witness inventory escapes the content root")
    if not path.is_file():
        raise ValueError(f"missing sparse witness inventory {rel}")
    config = load_witnesses_config(path, properties)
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
    return SparseStudy(path, None, tuple(entries), allow_unresolved, witnesses_path=path, _witnesses_config=config)


def validate_manifest(m: dict, properties, ambient=()) -> None:
    if not isinstance(m, dict) or m.get("format") != FORMAT:
        raise ValueError("unrecognised sparse certificate format")
    if m.get("properties") != list(properties) or not properties or len(set(properties)) != len(properties):
        raise ValueError("sparse certificate property order differs from the study")
    m_ambient = m.get("ambient", [])
    if (not isinstance(m_ambient, list) or any(not isinstance(p, str) or not p for p in m_ambient)
            or len(set(m_ambient)) != len(m_ambient) or set(m_ambient) & set(properties)):
        raise ValueError("sparse certificate ambient properties are malformed")
    if m_ambient != list(ambient):
        raise ValueError("sparse certificate ambient properties differ from the study")
    n = len(properties)
    def pattern(p):
        return isinstance(p, str) and len(p) == n and not set(p) - {"0", "1"}
    candidates = m.get("candidate_patterns")
    if not isinstance(candidates, list) or not candidates or any(not pattern(p) for p in candidates):
        raise ValueError("sparse candidates must be distinct sorted bit patterns")
    cand_set = set(candidates)
    if len(cand_set) != len(candidates) or candidates != sorted(candidates):
        raise ValueError("sparse candidates must be distinct sorted bit patterns")
    witnesses = m.get("witnesses")
    if not isinstance(witnesses, list):
        raise ValueError("sparse witnesses must be a list")
    seen = set()
    for w in witnesses:
        if (not isinstance(w, dict) or set(w) != {"pattern", "recipe"}
                or not pattern(w["pattern"]) or w["pattern"] not in cand_set
                or not isinstance(w["recipe"], str) or not w["recipe"].strip()):
            raise ValueError("invalid sparse witness entry")
        solution_ids(w["recipe"])
        if w["pattern"] in seen:
            raise ValueError("duplicate witness pattern")
        seen.add(w["pattern"])
    words = [word(w["pattern"]) for w in witnesses]
    if words != sorted(words):
        raise ValueError("sparse witness order differs from the low-bit-first word order")
    for key, expected in (("candidate_count", len(candidates)), ("witness_count", len(witnesses)),
                          ("unresolved_candidate_count", len(candidates) - len(witnesses))):
        if type(m.get(key)) is not int or m[key] != expected:
            raise ValueError(f"incorrect sparse {key}")
    if m.get("external_sat") is not True or set(m) - {
            "format", "properties", "ambient", "external_sat", "candidate_count",
            "witness_count", "unresolved_candidate_count", "candidate_patterns",
            "input_sha256", "witnesses"}:
        raise ValueError("expected an external SAT projection")


def selected_inventory(manifest: dict) -> dict:
    """Project the selected examples back into a search inventory."""
    if (not isinstance(manifest, dict) or not isinstance(manifest.get("properties"), list)
            or any(not isinstance(p, str) or not p for p in manifest["properties"])):
        raise ValueError("sparse certificate properties must be a list of property ids")
    validate_manifest(manifest, manifest["properties"], manifest.get("ambient", ()))
    return {"properties": list(manifest["properties"]),
            "rows": [{"pattern": w["pattern"], "verified_witnesses": [w["recipe"]]}
                     for w in manifest["witnesses"]]}


class Laws(tuple):
    """The laws of :func:`projection_laws`, fixed (:func:`fixed_laws`)."""

    __slots__ = ()


def fixed_laws(laws) -> Laws:
    """``laws`` (as :func:`projection_laws` gives them) as a value that can be compared and
    looked up: what a caller that checks several studies against the same laws makes once."""
    if isinstance(laws, Laws):
        return laws
    return Laws((name, (tuple(premises), result)) for name, (premises, result) in laws)


#: the projections :func:`check_projection` has found exact, by the laws they were checked
#: against (those of the last few contents checked)
_EXACT: dict[Laws, set[tuple]] = {}


def check_projection(content, properties, ambient, patterns, laws):
    """Check the exact SAT projection of the same signed laws certified by Lean.

    A model of the remaining problem would give a missing projection. Checking each
    listed projection first also rejects spurious rows. Blocking only the study bits
    leaves the auxiliary variables existentially quantified.

    The check is a function of the laws, the order of the content's properties and the study's
    own properties, ambient hypotheses and patterns. One that has passed is not made again for
    the same ones: validating a content and then checking its studies asks twice.
    """
    laws = fixed_laws(laws)
    try:
        study = (tuple(content.properties), tuple(properties), tuple(ambient), tuple(patterns))
        exact = _EXACT.get(laws)
        if exact is not None and study in exact:
            return
    except TypeError:  # something malformed: the check itself says what
        study = None
    _check_projection(content, properties, ambient, patterns, laws)
    if study is not None:
        if exact is None:
            while len(_EXACT) >= 4:
                del _EXACT[next(iter(_EXACT))]
            exact = _EXACT[laws] = set()
        exact.add(study)


_LAWS_PROJECTORS: dict[tuple, Any] = {}


def _laws_projector(laws, min_nvars: int):
    if _NATIVE_PROJECTOR is None:
        return None
    key = (laws, min_nvars)
    cached = _LAWS_PROJECTORS.get(key)
    if cached is not None:
        return cached
    clauses = []
    nvars = min_nvars
    for _, (premises, result) in laws:
        cl = [-v for v in premises] + ([result] if result else [])
        for lit in cl:
            av = abs(lit)
            if av > nvars:
                nvars = av
        clauses.append(cl)
    try:
        proj = _NATIVE_PROJECTOR(nvars, clauses)
    except (TypeError, ValueError, OverflowError):
        return None
    if len(_LAWS_PROJECTORS) >= 8:
        del _LAWS_PROJECTORS[next(iter(_LAWS_PROJECTORS))]
    _LAWS_PROJECTORS[key] = proj
    return proj


def prefetch_projections(content, studies, laws) -> None:
    """Batch-check sparse projections in parallel via Rust threads, populating ``_EXACT``."""
    if _NATIVE_PROJECTOR is None or len(studies) < 2:
        return
    laws = fixed_laws(laws)
    exact = _EXACT.get(laws)
    variables = {pid: i for i, pid in enumerate(content.properties, 1)}
    pending = []
    for s in studies:
        data = s.sparse.manifest
        if data is None:
            continue
        try:
            pats = data["candidate_patterns"]
            study_key = (tuple(content.properties), tuple(s.properties), tuple(s.ambient), tuple(pats))
            if exact is not None and study_key in exact:
                continue
            columns = [variables[p] for p in s.properties]
            amb_vars = [variables[p] for p in s.ambient]
        except (TypeError, KeyError):
            continue
        pending.append((study_key, pats, (columns, amb_vars, len(pats) + 1, _PROJECTION_BUDGET)))
    if len(pending) < 2:
        return
    proj = _laws_projector(laws, len(variables))
    if proj is None or not hasattr(proj, "project_many"):
        return
    try:
        results = proj.project_many([job for _, _, job in pending])
    except (TypeError, ValueError, OverflowError):
        return
    for (study_key, pats, _), found in zip(pending, results, strict=True):
        if isinstance(found, list) and len(found) == len(pats) and set(found) == set(pats):
            if exact is None:
                while len(_EXACT) >= 4:
                    del _EXACT[next(iter(_EXACT))]
                exact = _EXACT[laws] = set()
            exact.add(study_key)


def _check_projection(content, properties, ambient, patterns, laws):
    # Theory allocates every property in this order before any side conditions.
    variables = {pid: i for i, pid in enumerate(content.properties, 1)}
    columns = [variables[p] for p in properties]
    amb_vars = [variables[p] for p in ambient]
    proj = _laws_projector(laws, len(variables))
    if proj is not None:
        try:
            found = proj.project(columns, amb_vars, len(patterns) + 1, _PROJECTION_BUDGET)
        except (TypeError, ValueError, OverflowError):
            found = None
        if isinstance(found, list):
            found_set = set(found)
            seen = set()
            for bits in patterns:
                if bits in seen or bits not in found_set:
                    raise ValueError(f"invalid or repeated SAT projection: {bits}")
                seen.add(bits)
            if len(seen) < len(found_set):
                for bits in found:
                    if bits not in seen:
                        raise ValueError(f"missing SAT projection: {bits}")
            return

    from pysat.solvers import Solver

    with Solver(name="g4") as solver:
        for _, (premises, result) in laws:
            solver.add_clause([-v for v in premises] + ([result] if result else []))
        for p in ambient:
            solver.add_clause([variables[p]])
        for bits in patterns:
            row = [v if b == "1" else -v for v, b in zip(columns, bits, strict=True)]
            if not solver.solve(assumptions=row):
                raise ValueError(f"invalid or repeated SAT projection: {bits}")
            solver.add_clause([-v for v in row])
        if solver.solve():
            model = set(solver.get_model())
            bits = "".join("1" if v in model else "0" for v in columns)
            raise ValueError(f"missing SAT projection: {bits}")


def projection_laws(c):
    """Translate the catalogue implications directly, independently of clause enumeration."""
    from .content import induced_implications
    numbers = {p: i for i, p in enumerate(c.properties, 1)}

    def literal(p, v):
        return numbers[p] if v else -numbers[p]

    for t in [*c.theorems.values(), *induced_implications(c, ())]:
        if t.status != "lean" or t.kind != "implication" or t.axioms:
            continue
        premises = [literal(*h) for h in t.hypotheses]
        for _, cid in t.conditions:
            premises.append(numbers.setdefault("?" + cid, len(numbers) + 1))
        yield t.id, (premises, literal(*t.conclusion) if t.conclusion else 0)
    from .profile_clauses import checked_clauses
    for index, clause in enumerate(checked_clauses(c, numbers)):
        yield f"profile-clause-{index}", ([-lit for lit in clause], 0)
    for cond in c.conditions.values():
        v = numbers.setdefault("?" + cond.id, len(numbers) + 1)
        for p, sign in cond.implied_by:
            if p in c.properties:
                yield cond.id, ([literal(p, sign)], v)


def laws_of(c, digest: str) -> Laws:
    """:func:`projection_laws` of ``c``, whose :func:`input_digest` is ``digest``: kept on the
    content, and made again when its digest is another (the laws are read from records that the
    digest covers)."""
    known = c._projection_laws
    if known is not None and known[0] == digest:
        return known[1]
    laws = fixed_laws(projection_laws(c))
    c._projection_laws = (digest, laws)
    return laws


def proof_problems(c, s, lean_dir: Path | None = None, digest: str | None = None,
                   laws: list | None = None) -> list[str]:
    """Check freshness and the proof interface, never trusting a manifest status string.
    ``digest``: :func:`input_digest` of ``c``, and ``laws``: the list of :func:`projection_laws`
    of ``c``, when the caller has them (checking several studies)."""
    data = s.sparse.manifest
    problems = []
    if digest is None:
        digest = input_digest(c)
    if digest != data["input_sha256"]:
        problems.append("sparse certificate has stale canonical mathematical inputs")
    try:
        validate_manifest(data, s.properties, s.ambient)
        config = load_witnesses_config(s.sparse.path, s.properties)
        if sorted(config["witnesses"], key=lambda w: w["pattern"]) != sorted(
                data["witnesses"], key=lambda w: w["pattern"]):
            raise ValueError("selections differ from the tracked inventory")
        check_projection(c, s.properties, s.ambient, data["candidate_patterns"],
                         laws_of(c, digest) if laws is None else laws)
    except (OSError, ValueError, IndexError, KeyError, TypeError) as exc:
        problems.append(f"sparse study verification: {exc}")
    return problems


def recipe_expression(c, recipe: str, axioms=()):
    """The expression of a recipe that may be evaluated under ``axioms``: what
    :func:`recipe_pattern` checks before it derives the row."""
    from .content import parse_expr, consistency_covered
    from .recipe_validation import validate_recipe
    expression = parse_expr(recipe)
    for literal in axioms:
        axiom = c.axioms.get(literal.lstrip("~"))
        if axiom is None or axiom.lean is None:
            raise ValueError(f"recipe axiom has no Lean statement: {literal}")
    validate_recipe(c, expression, axioms)
    if not consistency_covered(c, axioms):
        raise ValueError("recipe axioms have no recorded joint consistency")
    return expression


def prefetch_recipes(c, recipes) -> dict:
    """Derive together the rows of these recipes, each ``(recipe, axioms)``, that pass
    :func:`recipe_expression` (``content.prefetch_rows``): :func:`recipe_pattern` then finds
    them. Returns the expressions of those, by ``(recipe, axioms)``, for its ``checked``."""
    from .content import axiom_closure, consistency_covered, parse_expr, prefetch_rows
    from .recipe_validation import validate_recipe

    checked = {}
    ax_info: dict[tuple[str, ...], tuple[frozenset[str], set[str]] | None] = {}
    c_axioms = c.axioms
    for recipe, axioms in recipes:
        ax = axioms if type(axioms) is tuple else tuple(axioms)
        key = (recipe, ax)
        if key in checked:
            continue
        info = ax_info.get(ax)
        if info is None and ax not in ax_info:
            ok = True
            for literal in ax:
                axiom = c_axioms.get(literal.lstrip("~"))
                if axiom is None or axiom.lean is None:
                    ok = False
                    break
            if ok:
                try:
                    ok = consistency_covered(c, ax)
                except (ValueError, KeyError):
                    ok = False
            if ok:
                closed = axiom_closure(c, ax) if ax else frozenset()
                info = (closed, set())
            else:
                info = None
            ax_info[ax] = info
        if info is None:
            continue  # (recipe_pattern says what is wrong with it)
        closed_ax, done_spaces = info
        try:
            expression = parse_expr(recipe)
            validate_recipe(c, expression, ax, _done=done_spaces, _axioms=closed_ax)
            checked[key] = expression
        except (ValueError, KeyError):
            pass  # (recipe_pattern says what is wrong with it)
    prefetch_rows(c, [(expression, key[1]) for key, expression in checked.items()])
    return checked


_PATTERN_IDX_CACHE: dict[tuple, tuple[list[int | None], list[int | None]]] = {}


def recipe_pattern(c, properties, recipe: str, axioms=(), ambient=(), checked=None) -> tuple[int, Any]:
    """``checked``: what :func:`prefetch_recipes` returned for this content as it is, if the
    recipe may be among those it checked."""
    from .content import STATUS_RANK, evaluate
    from .profile_seeds import witness_values
    ax = axioms if type(axioms) is tuple else tuple(axioms)
    expression = None if checked is None else checked.get((recipe, ax))
    if expression is None:
        expression = recipe_expression(c, recipe, ax)
    row = evaluate(c, expression, ax)
    if not isinstance(expression, str) and not row.contradictions:
        state = row.__dict__
        if "derivations" not in state and "_native" in state:
            given, result, prop_index, _ = state["_native"]
            if not given and len(properties) <= 64 and hasattr(result, "verified_pattern_bits"):
                props_t = properties if type(properties) is tuple else tuple(properties)
                amb_t = ambient if type(ambient) is tuple else tuple(ambient)
                ckey = (id(prop_index), props_t, amb_t)
                idxs = _PATTERN_IDX_CACHE.get(ckey)
                if idxs is None:
                    if len(_PATTERN_IDX_CACHE) >= 256:
                        _PATTERN_IDX_CACHE.clear()
                    idxs = ([prop_index.get(p) for p in props_t], [prop_index.get(p) for p in amb_t])
                    _PATTERN_IDX_CACHE[ckey] = idxs
                bits = result.verified_pattern_bits(idxs[0], idxs[1], STATUS_RANK["lean"])
                if bits is not None:
                    return bits, expression
    req = (*properties, *ambient) if ambient else properties
    values = witness_values(c, expression, row, req)
    for ap in ambient:
        if not values.get(ap):
            raise ValueError(f"sparse witness recipe does not satisfy ambient hypothesis {ap!r}")
    bits = 0
    for i, p in enumerate(properties):
        v = values.get(p)
        if v is None:
            raise ValueError("sparse witness recipe has an unverified or unknown property")
        if v:
            bits |= 1 << i
    return bits, expression


def conditional_witnesses(c, s, checked=None) -> dict[int, list]:
    from .slices import Witness
    out = {}
    for entry in s.sparse.conditional_recipes:
        row, expression = recipe_pattern(c, s.properties, entry.recipe, entry.axioms, s.ambient, checked)
        out.setdefault(row, []).append(Witness(expression, entry.axioms))
    return out


def check_witness(c, s, witness, checked=None, *, catalogue=None):
    """Revalidate an unconditional manifest witness against its exact signed row."""
    recipe, pattern = witness["recipe"], witness["pattern"]
    if problem_id := solution_id(recipe):
        check_solution(c, problem_id, s.properties, pattern, s.ambient, catalogue=catalogue)
        return
    if ids := solution_ids(recipe):
        if catalogue is None:
            catalogue = solution_catalogue(c, [witness])
        recipe = substitute(c, recipe)
        c = (catalogue.carriers if isinstance(catalogue, _SolutionBatch)
             else with_carriers(c, catalogue, ids))
        checked = None  # (what was prefetched is of the content without the carriers)
    if recipe_pattern(c, s.properties, recipe, ambient=s.ambient, checked=checked)[0] != word(pattern):
        raise ValueError("sparse witness pattern does not match its recipe")


def decide_sparse(c, s, row, *, checked=False, candidates=None, witnesses=None,
                  conditional=None, refutations=None, problem_masks=None, parsed_recipes=None):
    from .slices import Refuted, Witness, Independent, Open, Unresolved, row_problems, SolutionExpression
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
        return Refuted("SAT", certificate=s.id)
    witness = witnesses.get(row)
    if witness is not None:
        if not checked:
            check_witness(c, s, witness)
        recipe = witness["recipe"]
        if parsed_recipes is not None:
            expr = parsed_recipes.get((recipe, ()))
            if expr is not None:
                return Witness(expr)
        if solution_ids(recipe):
            return Witness(SolutionExpression(s.id, recipe))
        from .content import parse_expr
        return Witness(parse_expr(recipe))
    conditional = (conditional_witnesses(c, s) if conditional is None else conditional).get(row, [])
    refutations = (conditional_refutations(c, s) if refutations is None else refutations).get(row, [])
    if conditional and refutations:
        from .content import consistency_covered
        t = refutations[0]  # conditional_refutations retains the study-clause priority order
        if consistency_covered(c, t.axioms):
            return Independent(conditional[0], t)
    if problem_masks is not None:
        for pid, mask, want in problem_masks:
            if (row & mask) == want:
                return Open(pid)
        return Unresolved("candidate has no recorded unconditional witness or researched question")
    questions = row_problems(c, s, row)
    return Open(questions[0][0]) if questions else Unresolved("candidate has no recorded unconditional witness or researched question")


def check_sparse(c, s, *, lean_dir: Path | None = None, prechecked_problems: list[str] | None = None,
                 digest: str | None = None, catalogue=None, prefetched: dict | None = None):
    """``digest``: :func:`input_digest` of ``c``, when the caller has it (checking several studies)."""
    from .slices import SliceReport, Unresolved, Refuted
    problems = (list(prechecked_problems) if prechecked_problems is not None
                else proof_problems(c, s, lean_dir, digest))
    rep = SliceReport(s.id, {}, problems)
    candidates, witnesses = s.sparse.candidates, s.sparse.witnesses
    if catalogue is None:
        catalogue = solution_catalogue(c, witnesses.values())
    elif not isinstance(catalogue, _SolutionBatch):
        catalogue = solution_catalogue(c, witnesses.values(), base_catalogue=catalogue)
    # the rows of the examples, thousands that do not depend on one another, are derived
    # together; each is then checked as it would be alone
    if prefetched is not None:
        checked = prefetched
    else:
        checked = prefetch_recipes(c, [(w["recipe"], ()) for w in witnesses.values() if not solution_ids(w["recipe"])]
                                   + [(entry.recipe, entry.axioms) for entry in s.sparse.conditional_recipes])
    carrier_checked = None
    if isinstance(catalogue, _SolutionBatch) and catalogue.carriers is not None:
        carrier_checked = prefetch_recipes(
            catalogue.carriers,
            [
                (substitute(c, w["recipe"]), ())
                for w in witnesses.values()
                if solution_ids(w["recipe"]) and not solution_id(w["recipe"])
            ],
        )
    for row, witness in witnesses.items():
        try:
            if (carrier_checked is not None and solution_ids(witness["recipe"])
                    and not solution_id(witness["recipe"])):
                sub_recipe = substitute(c, witness["recipe"])
                if recipe_pattern(
                    catalogue.carriers, s.properties, sub_recipe,
                    ambient=s.ambient, checked=carrier_checked,
                )[0] != word(witness["pattern"]):
                    raise ValueError("sparse witness pattern does not match its recipe")
            else:
                check_witness(c, s, witness, checked, catalogue=catalogue)
        except (ValueError, KeyError) as exc:
            problems.append(f"{witness['pattern']}: {exc}")
    try:
        conditional = conditional_witnesses(c, s, checked)
        if set(conditional) - set(candidates):
            problems.append("conditional witness lies outside the candidate cover")
    except (ValueError, KeyError) as exc:
        problems.append(f"conditional sparse witness: {exc}")
        conditional = {}
    refutations = conditional_refutations(c, s)
    from .slices import Open, _open_problems, slice_problems
    idx = {p: i for i, p in enumerate(s.properties)}
    problem_masks = [
        (pid, sum(1 << idx[p] for p, _ in cl), sum(1 << idx[p] for p, v in cl if v))
        for pid, cl in slice_problems(c, s)
    ]
    for row, pattern in candidates.items():
        try:
            result = decide_sparse(c, s, row, checked=True, candidates=candidates, witnesses=witnesses,
                                   conditional=conditional, refutations=refutations,
                                   problem_masks=problem_masks, parsed_recipes=checked)
        except (ValueError, KeyError) as exc:
            problems.append(f"{pattern}: {exc}")
            continue
        rep.results[row] = result
        if isinstance(result, Unresolved) and not s.in_progress and not s.sparse.allow_unresolved:
            problems.append(f"{pattern}: {result.reason}")
        if isinstance(result, Refuted):
            problems.append(f"{pattern}: candidate is unexpectedly refuted")
    problems += _open_problems(c, s, rep, {r for r, x in rep.results.items() if isinstance(x, Open)})
    # SAT excludes the complement symbolically. Only the
    # sparse candidates are stored. Derived counts must include its complement.
    rep.notes.append(f"sparse: {len(candidates)} candidates; {(1 << len(s.properties)) - len(candidates)} outside the cover")
    return rep


def sparse_spaces(c, s) -> list[str]:
    from .content import parse_expr, expr_spaces
    recipes = [w["recipe"] for w in s.sparse.manifest["witnesses"]]
    recipes += [w.recipe for w in s.sparse.conditional_recipes]
    return list(dict.fromkeys(x for recipe in recipes for x in sorted(expr_spaces(parse_expr(recipe)))
                              if x in c.spaces))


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


@lru_cache(maxsize=16)
def _context_conflicts(backend, nvars, clauses, coordinates, rows, selectors, budget):
    """Indices to recheck per context, or None for a complete PySAT pass.

    Validation, status reports and the site ask the same questions. Key the cache by
    the actual SAT problem, since the content and its study records can be edited in place.
    The cache holds neither proofs nor decisions about which contexts are consistent.
    """
    projector = backend(nvars, clauses)
    assumptions = [[v if (row >> i) & 1 else -v for i, v in enumerate(coordinates)] for row in rows]
    indices = range(len(rows))
    if len(selectors) > 1:
        # A model with every selector enabled also works in each individual context.
        # Only a *model* here means anything: the union need not be a consistent
        # axiom context. Revisit all other rows with the actual selector sets.
        union = sorted(set().union(*selectors))
        screened = projector.inconsistent_rows(assumptions, [union], budget)
        if screened is None:
            return None
        indices = screened[0]
        assumptions = [assumptions[i] for i in indices]
    failed = projector.inconsistent_rows(assumptions, selectors, budget)
    if failed is None:
        return None
    return tuple(tuple(indices[j] for j in group) for group in failed)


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
    from .content import axiom_closure, consistency_covered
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

    var, base_clauses = _implication_theory(c)

    def v(name: str) -> int:
        return var.setdefault(name, len(var) + 1)

    coords = tuple(v(p) for p in s.properties)
    base_clauses.extend([v(p)] for p in s.ambient)

    # A selector enables each conditional implication. Keep the reference solver's clause
    # order: its unsatisfiable cores supply the actual theorem and axiom provenance.
    sel_to_thm = {}
    for t in eligible:
        sel = v("$cond_sel:" + t.id)
        sel_to_thm[sel] = t
        base_clauses.append(
            [v(p) if val else -v(p) for p, val in t.implication_clause()]
            + [-v("?" + cid) for _, cid in t.conditions]
            + [-sel]
        )
    rows = tuple(s.sparse.candidates)
    selectors = tuple(tuple(sel for sel, t in sel_to_thm.items() if set(t.axioms) <= closure)
                      for _, closure in contexts)

    # Only skip pairs admitting a model. Recheck every possible conflict with PySAT,
    # falling back to all pairs when the bounded native search cannot finish.
    conflicts = None
    if hasattr(_NATIVE_PROJECTOR, "inconsistent_rows"):
        try:
            conflicts = _context_conflicts(
                _NATIVE_PROJECTOR, len(var), tuple(map(tuple, base_clauses)),
                coords, rows, selectors, _PROJECTION_BUDGET,
            )
        except (TypeError, ValueError, OverflowError):
            pass
    if conflicts is not None and not any(conflicts):
        return out

    with Solver(bootstrap_with=base_clauses) as solver:
        for i, (_, cl_closure) in enumerate(contexts):
            active_sels = selectors[i]
            if not active_sels:
                continue
            pending = range(len(rows)) if conflicts is None else conflicts[i]
            for j in pending:
                row = rows[j]
                if any(prev <= cl_closure for prev in refuted_closures.get(row, ())):
                    continue
                row_lits = [v if (row >> k) & 1 else -v for k, v in enumerate(coords)]
                if not solver.solve(assumptions=[*row_lits, *active_sels]):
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
    each context is checked independently.
    """
    from .slices import Open
    kinds = {k: sum(r.kind == k for r in report.results.values())
             for k in ("witness", "refuted", "independent", "open", "unresolved")}
    total, candidates = 1 << len(s.properties), len(s.sparse.candidates)
    kinds["refuted"] += total - candidates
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
    checked = report.ok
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
            "algorithm": {"status": "SAT"},
            "open_problems": sorted({r.problem for r in report.results.values() if isinstance(r, Open)}),
            "conditional_witnesses": conditional}


_PIBASE_PROJECTOR_CACHE: dict[int, tuple[Any, dict[str, int], Any]] = {}


def _pibase_projector(pibase):
    """Cached Rust ``Projector`` for a pi-Base snapshot's theorems."""
    if _NATIVE_PROJECTOR is None or not hasattr(_NATIVE_PROJECTOR, "project_signed"):
        return None
    key = id(pibase)
    hit = _PIBASE_PROJECTOR_CACHE.get(key)
    if hit is not None and hit[0] is pibase:
        return hit[1], hit[2]
    from .pibase import And, Atom, Or
    prop_var: dict[str, int] = {}
    formula_lit: dict = {}
    clauses: list[list[int]] = []
    top = 0

    def new_var() -> int:
        nonlocal top
        top += 1
        return top

    def var(prop: str) -> int:
        v = prop_var.get(prop)
        if v is None:
            v = prop_var[prop] = new_var()
        return v

    def lit(f) -> int:
        if isinstance(f, Atom):
            v = var(f.property)
            return v if f.value else -v
        hit_f = formula_lit.get(f)
        if hit_f is not None:
            return hit_f
        subs = [lit(s) for s in f.subs]
        if len(subs) == 1:
            out = subs[0]
        else:
            out = new_var()
            if isinstance(f, And):
                for s in subs:
                    clauses.append([-out, s])
                clauses.append([out] + [-s for s in subs])
            else:
                for s in subs:
                    clauses.append([out, -s])
                clauses.append([-out] + subs)
        formula_lit[f] = out
        return out

    for t in pibase.theorem_list():
        w_atoms = ([t.when] if isinstance(t.when, Atom)
                   else list(t.when.subs) if isinstance(t.when, And) and all(isinstance(x, Atom) for x in t.when.subs)
                   else None)
        t_atoms = ([t.then] if isinstance(t.then, Atom)
                   else list(t.then.subs) if isinstance(t.then, Or) and all(isinstance(x, Atom) for x in t.then.subs)
                   else None)
        if w_atoms is not None and t_atoms is not None:
            clauses.append([-lit(x) for x in w_atoms] + [lit(x) for x in t_atoms])
        else:
            clauses.append([-lit(t.when), lit(t.then)])
    try:
        proj = _NATIVE_PROJECTOR(top, clauses)
    except (TypeError, ValueError, OverflowError):
        return None
    if len(_PIBASE_PROJECTOR_CACHE) >= 4:
        _PIBASE_PROJECTOR_CACHE.clear()
    _PIBASE_PROJECTOR_CACHE[key] = (pibase, prop_var, proj)
    return prop_var, proj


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
    native = _pibase_projector(refs.pibase)
    if native is not None:
        prop_var, proj = native
        top = len(prop_var)
        extra_vars: dict[str, int] = {}

        def signed(p: str, v: bool) -> int:
            nonlocal top
            num = prop_var.get(p)
            if num is None:
                num = extra_vars.get(p)
                if num is None:
                    top += 1
                    num = extra_vars[p] = top
            return num if v else -num

        coords = [signed(p, v) for p, v in literals]
        amb_units = [signed(p, v) for p, v in ambient_literals]
        try:
            found = proj.project_signed(coords, amb_units, limit, _PROJECTION_BUDGET)
        except (TypeError, ValueError, OverflowError):
            found = None
        if found == "limit":
            raise ValueError("sparse pi-Base projection limit exceeded; comparison is incomplete")
        if isinstance(found, list):
            theirs = {word(pat) for pat in found}
            ours = set(s.sparse.candidates)
            if ours == theirs:
                return []
            n = len(s.properties)
            return [diff("consistent-rows", [row_str(r, n) for r in sorted(ours - theirs)],
                         [row_str(r, n) for r in sorted(theirs - ours)])]
    theory = Theory(refs.pibase.theorem_list())
    try:
        for p, v in ambient_literals:
            theory.solver.add_clause([theory.lit(Atom(p, v))])
        coords = [theory.lit(Atom(p, v)) for p, v in literals]
        for v in coords:
            theory.solver.add_clause([v, -v])
        # (every theorem is used in every model asked for, so each is asserted once, not assumed
        # again at every call: no core is wanted here)
        for selector in theory.selectors:
            theory.solver.add_clause([selector])
        theirs = set()
        while theory.solver.solve():
            model = theory.solver.get_model()  # (the literal of variable v is at v - 1)
            holds = [model[abs(v) - 1] == v for v in coords]
            theirs.add(sum(1 << i for i, h in enumerate(holds) if h))
            if len(theirs) > limit:
                raise ValueError("sparse pi-Base projection limit exceeded; comparison is incomplete")
            theory.solver.add_clause([-v if h else v for v, h in zip(coords, holds)])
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
