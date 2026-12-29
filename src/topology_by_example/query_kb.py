"""Compile the canonical repository knowledge base into the JSON snapshot
consumed by both the Rust/PyO3 query engine and the WebAssembly site engine.

Carries exact Lean 4 proof terms and minimal hand-written module import lists
(reusing :mod:`topology_by_example.content_lean`) so emitted Lean proofs compile
cleanly under ``lake env lean``.
"""
from __future__ import annotations

import hashlib
import json
import re
from collections.abc import Iterable
from functools import lru_cache
from pathlib import Path
from typing import Any

from . import REPO_ROOT
from . import cardinals as card_mod
from .content import (
    CONTENT_DIR,
    CONSISTENCY_NOTE,
    NEGATION_CONSISTENCY_NOTE,
    Content,
    Space,
    applicable_family_values,
    condition_closure,
    load_content,
    space_requirements,
    space_row,
    substitute,
)
from .content_lean import (
    FAMILY_CLASS_RE,
    LEAN_DIR,
    _DOTTED_REF_RE,
    _TBE_REF_RE,
    _hand_written_index,
    kb_reference,
    one_module_listing,
    required_axiom_name,
)
from .mathlib_crosswalk import CLASS_EXPR_RE
from .query_relations import CONCRETE_RELATIONS, RELATIONAL_TRANSFERS


def _proof(lean: str, lean_proof: str | None) -> str:
    if lean_proof is not None:
        return lean_proof
    return "inferInstance" if lean == "instance" else lean


def _cond_name(cid: str) -> str:
    return "h_" + cid.replace("-", "_")


def _family_value_proof(f, v) -> str:
    proof = _proof(v.lean, v.lean_proof)
    if v.lean_proof is None and v.lean != "instance":
        explicit = [_cond_name(x) for x in v.when if not FAMILY_CLASS_RE.match(f.conditions[x].lean)]
        proof = " ".join([proof] + explicit)
    return proof

KB_VERSION = 2

_PARAMETRIC_FAMILIES = {
    "discrete-spaces": "discrete",
    "indiscrete-spaces": "indiscrete",
    "cofinite-topology": "cofinite",
    "cocountable-topology": "cocountable",
    "fort-spaces": "fort",
    "fortissimo-spaces": "fortissimo",
    "countable-ordinal-spaces": "ordinal",
    "particular-point-topologies": "particular-point",
    "excluded-point-topologies": "excluded-point",
}


_CANONICAL_SIMPLE_SPACES: dict[str, int] = {
    "empty-space": 1,
    "one-point-space": 2,
    "finite-discrete": 3,
    "indiscrete-pair": 4,
    "sierpinski-space": 5,
    "discrete-naturals": 6,
    "discrete-reals": 7,
    "real-line": 8,
    "unit-interval": 9,
    "circle": 10,
    "rationals": 11,
    "irrationals": 12,
    "cantor-set": 13,
    "plane": 14,
    "baire-space": 15,
    "hilbert-cube": 16,
    "cofinite-naturals": 17,
    "cocountable-reals": 18,
    "sorgenfrey-line": 19,
    "sorgenfrey-plane": 20,
    "omega-one": 21,
    "closed-omega-one": 22,
    "long-line": 23,
    "stone-cech-naturals": 24,
    "moore-plane": 25,
    "niemytzki-plane": 26,
}

_ELEMENTARY_FAMILY_RANK: dict[str, int] = {
    "discrete-spaces": 100,
    "indiscrete-spaces": 120,
    "cofinite-topology": 140,
    "cocountable-topology": 160,
    "particular-point-topologies": 180,
    "excluded-point-topologies": 200,
    "fort-spaces": 220,
    "fortissimo-spaces": 240,
    "countable-ordinal-spaces": 260,
    "closed-ray-topologies": 280,
    "right-order-topologies": 285,
    "lines-with-origins": 290,
}


def _space_simplicity_rank(sp, reqs: list[str]) -> int:
    """Lower rank = simpler, more standard space preferred as a witness."""
    if sp.id in _CANONICAL_SIMPLE_SPACES:
        return _CANONICAL_SIMPLE_SPACES[sp.id]
    if sp.family in _ELEMENTARY_FAMILY_RANK:
        base = _ELEMENTARY_FAMILY_RANK[sp.family]
        order = sp.order if isinstance(sp.order, int) else 10
        return base + max(0, min(order + 2, 18))
    cross = sp.cross_ids or {}
    ss = cross.get("steen-seebach")
    if ss:
        nums = [x for x in (ss if isinstance(ss, list) else [ss]) if isinstance(x, int)]
        if nums:
            return 300 + min(nums)
    if sp.id.startswith(("cantor-cube-", "tychonoff-cube-")):
        return 480 + min(len(sp.id), 19)
    pb = cross.get("pi-base")
    if pb:
        items = pb if isinstance(pb, list) else [pb]
        pnums = []
        for s in items:
            m = re.match(r"^S(\d+)$", str(s))
            if m:
                pnums.append(int(m.group(1)))
        if pnums:
            return 500 + min(min(pnums), 399)
    return 900 + (150 if sp.operator else 0) + 40 * len(reqs) + min(len(sp.id), 99)


def _forms_dict(forms) -> dict[str, Any]:
    if forms is None:
        return {
            "predicate": "",
            "negation": "",
            "plural": "",
            "plural_negation": "",
            "adjective": None,
            "noun": None,
        }
    return {
        "predicate": forms.predicate,
        "negation": forms.negation,
        "plural": forms.plural,
        "plural_negation": forms.plural_negation,
        "adjective": forms.adjective,
        "noun": forms.noun,
    }


def _has_consistency_note(axiom, prefix: str) -> bool:
    p = prefix.lower()
    for ref in axiom.references:
        if isinstance(ref.note, str) and ref.note.lower().startswith(p):
            return True
    return False


def _implication_lean_expr(content: Content, th) -> str | None:
    if th.status != "lean" or (th.lean is None and th.lean_proof is None):
        return None
    proof = _proof(th.lean or "instance", th.lean_proof)
    if th.lean_proof is None and th.lean != "instance":
        explicit = [f"a{i}" for i in range(1, len(th.axioms) + 1)]
        for i, (p, v) in enumerate(th.hypotheses, start=1):
            is_cls = v and bool(CLASS_EXPR_RE.match(content.properties[p].lean or ""))
            if not is_cls:
                explicit.append(f"h{i}")
        for i, (_, cid) in enumerate(th.conditions, start=1):
            is_cls = bool(CLASS_EXPR_RE.match(content.conditions[cid].lean or ""))
            if not is_cls:
                explicit.append(f"c{i}")
        if explicit:
            proof = " ".join([proof, *explicit])
    return proof


def _member_inherited_proof(content: Content, sid: str, fv, _cache: dict[str, Any] | None = None) -> str | None:
    """Build a self-contained Lean tactic/term proving an inherited family value at a member's witness.

    Each proof is stated as the catalogue check states it: the family's own proofs about its
    parameters, as local lemmas, and a member's proofs with its data bound by ``let``. A tactic
    proof need not survive replacing a parameter by its value. Every proof is bracketed, because
    a tactic proof would otherwise take in the steps joined after it by ``;``."""
    sp = content.spaces[sid]
    if not sp.family or sp.family not in content.families:
        return None
    fam = content.families[sp.family]
    if not fam.lean or not sp.witness:
        return None
    binders = re.sub(r"\bType u\b", "Type", fam.lean["binders"])
    at_witness = " ".join(f"({k} := {v})" for k, v in sp.witness.items())

    def is_class(cid: str) -> bool:
        return bool(FAMILY_CLASS_RE.match(fam.conditions[cid].lean))

    def given(cid: str, proof: str) -> list[str]:
        name = _cond_name(cid)
        out = [f"have {name} : {substitute(fam.conditions[cid].lean, sp.witness)} := {proof}"]
        return [*out, f"let := {name}"] if is_class(cid) else out

    def general(name: str, premises: Iterable[str], goal: str, proof: str) -> tuple[str, str]:
        """A local lemma about the family's parameters, and its value at the witness."""
        premises = list(premises)
        hyps = " ".join(
            ("[{} : {}]" if is_class(x) else "({} : {})").format(_cond_name(x), fam.conditions[x].lean)
            for x in premises)
        explicit = " ".join(_cond_name(x) for x in premises if not is_class(x))
        return (f"have {name} {binders} {hyps} : {goal} := ({proof})",
                f"{name} {at_witness} {explicit}".rstrip())

    cached = None if _cache is None else _cache.get(sid)
    if cached is None:
        closure = condition_closure(fam, sp.hypothesis)
        base_lines: list[str] = []
        for cid in sp.hypothesis:
            goal = fam.conditions[cid].lean
            for k, v in sp.witness.items():
                goal = f"let {k} := {v}; {goal}"
            base_lines += given(cid, f"(show ({goal}) from {sp.witness_proofs.get(cid, 'inferInstance')})")
        step_lines: dict[str, list[str]] = {}
        cached = (closure, base_lines, step_lines)
        if _cache is not None:
            _cache[sid] = cached
    else:
        closure, base_lines, step_lines = cached

    lines = list(base_lines)
    need: list[str] = []

    def add(x: str) -> None:
        if x in need or closure.get(x) is None:
            return
        add(closure[x])
        need.append(x)

    for x in fv.when:
        add(x)

    for x in need:
        sl = step_lines.get(x)
        if sl is None:
            parent = closure[x]
            lemma, value = general(f"_from_{_cond_name(x)}", [parent], fam.conditions[x].lean,
                                   fam.conditions[parent].implies_proof or "inferInstance")
            sl = step_lines[x] = [lemma, *given(x, value)]
        lines.extend(sl)

    stated = content.properties[fv.property].lean if fv.property else content.conditions[fv.condition].lean
    goal = substitute(stated, {"X": fam.lean["space"]})
    if fv.property and not fv.value:
        goal = f"¬({goal})"
    lemma, value = general("_family", fv.when, goal, _family_value_proof(fam, fv))
    return f"(by {'; '.join([*lines, lemma])}; exact {value})"


#: what the two readers below last read, with the signature of the files it was read from: a
#: process that compiles the query data for many sites (the test suite) reads the repository's
#: catalogue and its solutions once, and again only when one of those files has changed
_READ: dict[str, tuple[Any, Any]] = {}


def _resolved_solution_ids(sol_dir: Path) -> frozenset[str]:
    """The problems with a solution file that fully resolves them (a half award leaves one open)."""
    import os

    if not sol_dir.is_dir():
        return frozenset()
    directory = os.path.abspath(str(sol_dir))
    from .open_problems import (
        _NATIVE_STAT_FP,
        _SOLUTION_DIR_FP_CACHE,
        _SOLUTION_TEXTS,
        load_solutions,
        solution_closes,
    )

    if _NATIVE_STAT_FP is not None:
        cached_dir_fp = _SOLUTION_DIR_FP_CACHE.get(directory)
        if cached_dir_fp is None:
            # Cold path: avoid a redundant full-directory stat scan before `load_solutions`,
            # because `_LOAD_SOLUTIONS_DIR` stats, parses, and computes the exact same fingerprint
            # in a single parallel Rust pass and stores it in `_SOLUTION_DIR_FP_CACHE`.
            try:
                load_solutions(sol_dir)
            except ValueError:
                pass
            else:
                seen = _SOLUTION_TEXTS.get(directory)
                cached_dir_fp = _SOLUTION_DIR_FP_CACHE.get(directory)
                if seen is not None and cached_dir_fp is not None:
                    result = frozenset(
                        name[:-len(".yaml")]
                        for name, (_mt, _sz, closes) in seen.items()
                        if name.endswith(".yaml") and closes
                    )
                    _READ["solutions"] = (("fp", directory, cached_dir_fp[0]), result)
                    return result
        try:
            fp = _NATIVE_STAT_FP("solutions-dir", [directory])
        except OSError:
            fp = None
        if fp is not None:
            sig = ("fp", directory, fp)
            known = _READ.get("solutions")
            if known is not None and known[0] == sig:
                return known[1]
            # If `load_solutions` already loaded this exact directory snapshot, read directly
            # from `_SOLUTION_TEXTS` without re-statting the directory a second time.
            if cached_dir_fp is not None and cached_dir_fp[0] == fp:
                seen = _SOLUTION_TEXTS.get(directory)
                if seen is not None:
                    result = frozenset(
                        name[:-len(".yaml")]
                        for name, (_mt, _sz, closes) in seen.items()
                        if name.endswith(".yaml") and closes
                    )
                    _READ["solutions"] = (sig, result)
                    return result
            try:
                load_solutions(sol_dir)
            except ValueError:
                pass
            else:
                seen = _SOLUTION_TEXTS.get(directory)
                if seen is not None:
                    result = frozenset(
                        name[:-len(".yaml")]
                        for name, (_mt, _sz, closes) in seen.items()
                        if name.endswith(".yaml") and closes
                    )
                    _READ["solutions"] = (sig, result)
                    return result
    try:
        with os.scandir(sol_dir) as entries:
            files = sorted((e.name, (st := e.stat()).st_mtime_ns, st.st_size) for e in entries
                           if e.name.endswith(".yaml"))
    except OSError:
        return frozenset()
    signature = (directory, tuple(files))
    known = _READ.get("solutions")
    if known is not None and known[0] == signature:
        return known[1]

    resolved: set[str] = set()
    if len(files) >= 50:
        first = files[0]
        if solution_closes(directory, first[0], first[1], first[2]) is None:
            load_solutions(sol_dir)
    for name, mtime_ns, size in files:
        stem = name[:-len(".yaml")]
        # (what the catalogue's loader read of the file, if it read it as it is now)
        closes = solution_closes(directory, name, mtime_ns, size)
        if closes is not None:
            if closes:
                resolved.add(stem)
            continue
        try:
            txt = (sol_dir / name).read_text(encoding="utf-8")
            # Only count full resolutions as resolved; half-solved remain open.
            if "side: consistent" in txt and "awards:" not in txt:
                continue
            resolved.add(stem)
        except Exception:
            resolved.add(stem)
    result = frozenset(resolved)
    _READ["solutions"] = (signature, result)
    return result


def _catalogue_meta(catalogue_path: Path) -> dict[str, dict[str, Any]]:
    """The catalogue's entries by id (read only: the same mapping is handed to every caller)."""
    try:
        st = catalogue_path.stat()
    except OSError:
        return {}
    signature = (str(catalogue_path), st.st_mtime_ns, st.st_size)
    known = _READ.get("catalogue")
    if known is not None and known[0] == signature:
        return known[1]
    meta_by_id: dict[str, dict[str, Any]] = {}
    try:
        from .content_lean import kb_reference
        from .open_problems import read_catalogue_json_digest, read_catalogue_meta_fast

        fast_res = None if kb_reference() else read_catalogue_meta_fast(catalogue_path)
        if fast_res is not None:
            meta_by_id, digest = fast_res
            _READ["catalogue-digest"] = (meta_by_id, digest)
        else:
            cat, digest = read_catalogue_json_digest(catalogue_path)
            for item in cat.get("problems", ()):
                meta_by_id[item["id"]] = item
            _READ["catalogue-digest"] = (meta_by_id, digest)
    except Exception:
        pass
    _READ["catalogue"] = (signature, meta_by_id)
    return meta_by_id


def _statement_files(meta_by_id: dict[str, dict[str, Any]]) -> list[str]:
    """The Lean files the catalogue's statements are in (repository-relative, sorted)."""
    known = _READ.get("statement-files")
    if known is None or known[0] is not meta_by_id:
        known = (meta_by_id, sorted({lf for meta in meta_by_id.values() if (lf := meta.get("lean_file"))}))
        _READ["statement-files"] = known
    return known[1]


def _catalogue_bodies(meta_by_id: dict[str, dict[str, Any]]) -> dict[str, str]:
    """The right-hand side of each catalogue problem's Lean statement, on one line, by problem id
    (the problems whose statement is not found are left out)."""
    from .content_lean import kb_reference

    if not kb_reference():
        try:
            from ._query import extract_catalogue_bodies
        except ImportError:
            extract_catalogue_bodies = None
        if extract_catalogue_bodies is not None:
            by_file: dict[str, list[tuple[str, int]]] = {}
            for qid, meta in meta_by_id.items():
                lf = meta.get("lean_file")
                if lf:
                    by_file.setdefault(lf, []).append((qid, int(meta.get("lean_line", 1))))
            if not by_file:
                return {}
            return dict(extract_catalogue_bodies(str(REPO_ROOT), list(by_file.items())))
    file_cache: dict[str, list[str]] = {}
    bodies: dict[str, str] = {}
    for qid, meta in meta_by_id.items():
        lf = meta.get("lean_file")
        if not lf:
            continue
        if lf not in file_cache:
            path = REPO_ROOT / lf
            file_cache[lf] = path.read_text(encoding="utf-8").splitlines() if path.exists() else []
        lines = file_cache[lf]
        if not lines:
            continue
        ln = max(0, int(meta.get("lean_line", 1)) - 1)
        out_lines = []
        for i in range(ln, min(len(lines), ln + 25)):
            line = lines[i]
            if i > ln and line.startswith(("def ", "theorem ", "/--", "end ", "section ", "noncomputable def ")):
                break
            out_lines.append(line)
        joined = "\n".join(out_lines)
        pos = joined.find(":=")
        if pos >= 0:
            bodies[qid] = " ".join(joined[pos + 2:].split())
    return bodies


def _catalogue_shapes(meta_by_id: dict[str, dict[str, Any]]) -> list[tuple]:
    """:func:`_problem_shapes` of the catalogue's statements as its Lean files have them.

    The shapes are a function of the catalogue and of those files (and of this module). A
    process takes them apart once for the files as they are (their times and sizes): one that
    compiles the query data of many small sites (the test suite) meets the same ones again. And
    they are kept from one process to the next in ``work/query_kb_cache/``, in a file named by
    a digest of the bytes they are made from (unless ``TBX_SITE_CACHE=0``)."""
    import os

    names = _statement_files(meta_by_id)
    stats = []
    for lf in names:
        try:
            st = os.stat(REPO_ROOT / lf)
            stats.append((lf, st.st_mtime_ns, st.st_size))
        except OSError:
            stats.append((lf, None, None))
    known = _READ.get("shapes")
    if known is not None and known[0][0] is meta_by_id and known[0][1] == stats:
        return known[1]
    shapes = None
    kept = _READ.get("catalogue-digest")
    store: Path | None = None
    if (os.environ.get("TBX_SITE_CACHE", "1") != "0" and not kb_reference()
            and kept is not None and kept[0] is meta_by_id):
        key = _shapes_key(kept[1], names)
        store = REPO_ROOT / "work" / "query_kb_cache" / f"shapes_{key}.json"
        try:
            stored = json.loads(store.read_text(encoding="utf-8"))
            shapes = [(qid, meta_by_id[qid], *rest) for qid, *rest in stored]
            store = None
        except (OSError, ValueError, KeyError, TypeError):
            shapes = None
    if shapes is None:
        raw_shapes = None
        if _problem_shapes is _DEFAULT_PROBLEM_SHAPES and not kb_reference():
            try:
                from . import _query as _q
                extract_catalogue_shapes = getattr(_q, "extract_catalogue_shapes", None)
            except ImportError:
                extract_catalogue_shapes = None
            if extract_catalogue_shapes is not None:
                by_file: dict[str, list[tuple[str, int]]] = {}
                for qid, meta in meta_by_id.items():
                    lf = meta.get("lean_file")
                    if lf:
                        by_file.setdefault(lf, []).append((qid, int(meta.get("lean_line", 1))))
                if not by_file:
                    raw_shapes = []
                else:
                    raw_shapes = extract_catalogue_shapes(str(REPO_ROOT), list(by_file.items()))
        if raw_shapes is not None:
            shapes = [(qid, meta_by_id[qid], *rest) for qid, *rest in raw_shapes]
        else:
            shapes = _problem_shapes(meta_by_id, _catalogue_bodies(meta_by_id))
        # (kept under the digest only if the files read were those the digest is of)
        if store is not None and kept is not None and store.name == f"shapes_{_shapes_key(kept[1], names)}.json":
            try:
                store.parent.mkdir(parents=True, exist_ok=True)
                for old in store.parent.glob("shapes_*.json"):
                    old.unlink(missing_ok=True)
                tmp = store.with_name(f"{store.name}.{os.getpid()}.tmp")
                tmp.write_text(json.dumps([[qid, *rest] for qid, _meta, *rest in shapes], ensure_ascii=False),
                               encoding="utf-8")
                tmp.replace(store)
            except OSError:
                pass
    _READ["shapes"] = ((meta_by_id, stats), shapes)
    return shapes


def _shapes_key(catalogue_digest: bytes, names: list[str]) -> str:
    """A digest of everything the shapes of the catalogue's statements are made from: the
    catalogue's bytes (by their digest), each Lean file named and its bytes, this module, and the
    extension that takes the statements apart (its time and size)."""
    global _OWN_SOURCE_DIGEST
    if _OWN_SOURCE_DIGEST is None:
        own = hashlib.blake2b(Path(__file__).read_bytes(), digest_size=20)
        try:
            from . import _query

            st = Path(_query.__file__).stat()
            own.update(f"\0{st.st_mtime_ns}\0{st.st_size}".encode())
        except (ImportError, OSError):
            pass
        _OWN_SOURCE_DIGEST = own.digest()
    h = hashlib.blake2b(digest_size=20)
    h.update(_OWN_SOURCE_DIGEST)
    h.update(catalogue_digest)
    for lf in names:
        try:
            data = (REPO_ROOT / lf).read_bytes()
        except OSError:
            data = None
        h.update(f"{lf}\0{-1 if data is None else len(data)}\0".encode())
        if data is not None:
            h.update(data)
    return h.hexdigest()


_OWN_SOURCE_DIGEST: bytes | None = None


def _extract_catalogue_profiles(
    content: Content,
    meta_by_id: dict[str, dict[str, Any]],
    seen_ids: set[str],
) -> list[dict[str, Any]]:
    """Statically extract single-space existence/universal and ground-cell profiles from catalogue.json."""
    valid_props = set(content.properties.keys())
    # Map exact Lean predicate string (on variable X) -> list of (prop_id, bool) literals.
    lean_to_lits: dict[str, list[tuple[str, bool]]] = {}
    head_to_prop: dict[str, str] = {}
    for pid, prop in content.properties.items():
        l = (prop.lean or "").strip()
        if not l:
            continue
        norm = " ".join(l.split())
        lean_to_lits[norm] = [(pid, True)]
        if norm.endswith(" X") and not norm.startswith("¬"):
            head = norm[:-2].strip()
            head_to_prop[head] = pid
            short = head.split(".")[-1]
            head_to_prop.setdefault(short, pid)
            lean_to_lits.setdefault(short + " X", [(pid, True)])

    # Verified aliases used in OpenProblems/ Lean statements.
    extra_lits: dict[str, list[tuple[str, bool]]] = {
        "T35Space X": [("tychonoff-space", True)],
        "TychonoffSpace X": [("tychonoff-space", True)],
        "Infinite X": [("finite", False)],
        "Nonempty X": [("empty-space-property", False)],
        "IsHomogeneousSpace X": [("homogeneous", True)],
        "IsCollectionwiseNormal X": [("collectionwise-normal", True)],
        "IsMooreSpace X": [("moore-space", True)],
        "IsDowkerSpace X": [("dowker", True)],
        "IsMetaLindelof X": [("meta-lindelof", True)],
        "IsParaLindelof X": [("para-lindelof", True)],
        "IsSubparacompact X": [("subparacompact", True)],
        "IsCollectionwiseHausdorff X": [("collectionwise-hausdorff", True)],
        "IsCountablyDenseHomogeneous X": [("separable", True), ("countable-dense-homogeneous", True)],
        "IsMetricContinuum X": [
            ("compact", True),
            ("t2", True),
            ("connected", True),
            ("metrizable", True),
            ("empty-space-property", False),
        ],
        "IsContinuum X": [
            ("compact", True),
            ("t2", True),
            ("connected", True),
            ("empty-space-property", False),
        ],
        "CountablyTightSpace X": [("countable-tightness", True)],
        "CountableTightness X": [("countable-tightness", True)],
        "HasCountableTightness X": [("countable-tightness", True)],
        "IsCountablyTight X": [("countable-tightness", True)],
        "IsCompletelyMetrizableSpace X": [("completely-metrizable", True)],
        "SeqCompactSpace X": [("sequentially-compact", True)],
        "HasFixedPointProperty X": [("fixed-point-property", True)],
        "HasNontrivialConvergentSequence X": [("has-nontrivial-convergent-sequence", True)],
        "ContainsBetaNat X": [("contains-beta-nat", True)],
        "WeaklyInfiniteDimensional X": [("weakly-infinite-dimensional", True)],
        "StronglyZeroDimensional X": [("strongly-zero-dimensional", True)],
        "HereditarilyNormalSpace X": [("completely-normal", True)],
        "CountableChainCondition X": [("countable-chain-condition", True)],
        "KCSpace X": [("kc-space", True)],
        "Nontrivial X": [("nondegenerate", True)],
    }
    for k, lits in extra_lits.items():
        if all(p in valid_props for p, _ in lits):
            lean_to_lits.setdefault(k, lits)

    space_by_lean: dict[str, str] = {}
    for sid, sp in content.spaces.items():
        raw_lean = sp.lean.get("type", "") if isinstance(sp.lean, dict) else (sp.lean or "")
        lt = raw_lean.strip() if isinstance(raw_lean, str) else ""
        if lt:
            norm = " ".join(lt.split())
            space_by_lean[norm] = sid
            if norm.startswith("TopologyByExample."):
                space_by_lean[norm.removeprefix("TopologyByExample.")] = sid

    # The catalogue's statements are read, and taken apart, once for the catalogue's files as
    # they are (:func:`_catalogue_shapes`): what is left for a content is to look the parts up
    # in its three tables above. The resolved problems are left out afterwards: when nothing is
    # extracted (a content that shares no statement with the catalogue), the solutions are not
    # looked at.
    extracted = _extract_profiles(_catalogue_shapes(meta_by_id), seen_ids, lean_to_lits, head_to_prop,
                                  space_by_lean)
    if not extracted:
        return []
    resolved_ids = _resolved_solution_ids(REPO_ROOT / "data" / "open-problems" / "solutions")
    extracted = [e for e in extracted if e["id"] not in resolved_ids]
    seen_ids.update(e["id"] for e in extracted)
    return extracted


_EXISTS_SHAPE_RE = re.compile(
    r"^∃\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*\(_\s*:\s*TopologicalSpace\s+\1\)\s*,\s*(.*)$")
_FORALL_SHAPE_RE = re.compile(
    r"^∀\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*[\[\(](?:_\s*:\s*)?TopologicalSpace\s+\1[\]\)]\s*((?:\[[^\]]+\]\s*)*),\s*(.*)$")
_INSTANCE_BINDER_RE = re.compile(r"\[([^\]]+)\]")

#: an atom of a statement as it is looked up: the atom on the variable X, and (for a negation)
#: what it negates
_Atom = tuple[str, str | None]


def _problem_shapes(meta_by_id: dict[str, dict[str, Any]], bodies: dict[str, str]) -> list[tuple]:
    """Each catalogue problem whose statement has one of the three shapes the extraction reads,
    in the order of the ids, as ``(id, entry, kind, ...)``: what of
    :func:`_extract_catalogue_profiles` does not depend on the content.

    * ``"exists"``, atoms: ``∃ (X : Type) (_ : TopologicalSpace X), P1 ∧ P2 ∧ ...``
    * ``"forall"``, atoms of the hypotheses, atoms of the conclusion:
      ``∀ (X : Type) [TopologicalSpace X] ..., H1 → ... → (C1 ∨ C2)``
    * ``"cell"``, negated, the property's head, the space's type: ``[¬] PropHead SpaceType``
    """
    var_res: dict[str, re.Pattern[str]] = {}

    def atom(raw: str, var_re: re.Pattern[str] | None) -> _Atom:
        s = raw.strip("() ")
        sx = s if var_re is None else var_re.sub("X", s)
        return sx, sx[1:].strip("() ") if sx.startswith("¬") else None

    def get_var_re(var: str) -> re.Pattern[str] | None:
        if var == "X":
            return None
        pat = var_res.get(var)
        if pat is None:
            pat = var_res[var] = re.compile(rf"\b{re.escape(var)}\b")
        return pat

    shapes: list[tuple] = []
    for qid, meta in sorted(meta_by_id.items()):
        b = bodies.get(qid)
        if b is None:
            continue
        # (a statement has at most one of the shapes: they begin differently)
        m_ex = _EXISTS_SHAPE_RE.match(b)
        if m_ex:
            var, rest = m_ex.group(1), m_ex.group(2)
            if not any(tok in rest for tok in ("∀", "∃", "∨", "→")):
                var_re = get_var_re(var)
                shapes.append((qid, meta, "exists", [atom(part, var_re) for part in rest.split("∧")]))
            continue
        m_all = _FORALL_SHAPE_RE.match(b)
        if m_all:
            var, inst_binders, rest = m_all.group(1), m_all.group(2), m_all.group(3)
            if not any(tok in rest for tok in ("∀", "∃")):
                arrows = [seg.strip() for seg in rest.split("→")]
                # (a disjunction among the hypotheses is not read)
                if len(arrows) >= 2 and not any("∨" in seg for seg in arrows[:-1]):
                    var_re = get_var_re(var)
                    hyps = [atom(ib, var_re) for ib in _INSTANCE_BINDER_RE.findall(inst_binders)]
                    hyps += [atom(sub, var_re) for seg in arrows[:-1] for sub in seg.split("∧")]
                    shapes.append((qid, meta, "forall", hyps,
                                   [atom(disj, var_re) for disj in arrows[-1].split("∨")]))
            continue
        if not b.startswith(("∀", "∃", "let")):
            neg = False
            s = b.strip("() ")
            if s.startswith("¬"):
                neg = True
                s = s[1:].strip("() ")
            parts = s.split(None, 1)
            if len(parts) == 2:
                shapes.append((qid, meta, "cell", neg, parts[0], parts[1].strip("() ")))
    return shapes


_DEFAULT_PROBLEM_SHAPES = _problem_shapes


def _extract_profiles(
    shapes: list[tuple],
    taken: set[str],
    lean_to_lits: dict[str, list[tuple[str, bool]]],
    head_to_prop: dict[str, str],
    space_by_lean: dict[str, str],
) -> list[dict[str, Any]]:
    """The profiles of :func:`_extract_catalogue_profiles`, from the shapes of the catalogue's
    statements and the tables it makes of a content (``taken``: the ids that already have a
    profile; the resolved problems are not left out here)."""

    def literals(atoms: list[_Atom]) -> list[tuple[str, bool]] | None:
        lits: list[tuple[str, bool]] = []
        for sx, inner in atoms:
            # Check exact match FIRST (important for properties like `dispersion-free` whose
            # Lean is `¬ HasDispersionPoint X`!).
            parsed = lean_to_lits.get(sx)
            if parsed is None:
                if inner is None:
                    return None
                negated = lean_to_lits.get(inner)
                if negated is None or len(negated) != 1:
                    return None
                parsed = [(negated[0][0], not negated[0][1])]
            lits.extend(parsed)
        return lits

    extracted: list[dict[str, Any]] = []
    for shape in shapes:
        qid, meta, kind = shape[0], shape[1], shape[2]
        if qid in taken:
            continue
        carrier = None
        counterexample = False
        if kind == "exists":
            # 1. Single-space existential
            lits = literals(shape[3])
            if not lits:
                continue
            facts = [[p, v] for p, v in lits]
        elif kind == "forall":
            # 2. Single-space universal: a counterexample has the hypotheses and, of a
            # conclusion `C1 ∨ C2`, `¬C1 ∧ ¬C2`.
            lits = literals(shape[3])
            if lits is None:
                continue
            facts = [[p, v] for p, v in lits]
            ok = True
            for one in shape[4]:
                parsed = literals([one])
                if parsed is None or len(parsed) != 1:
                    ok = False
                    break
                facts.append([parsed[0][0], not parsed[0][1]])
            if not ok or not facts:
                continue
            counterexample = True
        else:
            # 3. Ground cell
            prop_id = head_to_prop.get(shape[4])
            carrier = space_by_lean.get(shape[5])
            if not prop_id or not carrier:
                continue
            facts = [[prop_id, not shape[3]]]
        extracted.append({
            "id": qid,
            "title": meta.get("title", qid),
            "kind": "cell" if kind == "cell" else "existence",
            "facts": facts,
            "carrier": carrier,
            "counterexample": counterexample,
            "necessary_only": False,
            "resolved": None,
            "domain": meta.get("domain", ""),
            "tier": meta.get("tier", ""),
        })
    return extracted


def _load_checked_links_from_lean() -> list[dict[str, Any]]:
    """The links between open problems proved in ``OpenProblems/Links.lean`` (read again only
    when that file has changed)."""
    links_path = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Links.lean"
    try:
        st = links_path.stat()
    except OSError:
        return []
    signature = (str(links_path), st.st_mtime_ns, st.st_size)
    known = _READ.get("links")
    if known is not None and known[0] == signature:
        return [dict(link) for link in known[1]]
    out: list[dict[str, Any]] = []
    link_re = re.compile(r"^\s*(?:public\s+)?theorem\s+(implies|incompatible|exhaustive)([0-9]+)_([0-9]+)\b")
    for line in links_path.read_text(encoding="utf-8").splitlines():
        m = link_re.match(line)
        if not m:
            continue
        kind, left, right = m.groups()
        a, b = f"TBE-OP-{left}", f"TBE-OP-{right}"
        proof = f"TopologyByExample.OpenProblems.Links.{kind}{left}_{right}"
        if kind == "implies":
            out.append({"from": a, "to": b, "proof": proof})
        elif kind == "exhaustive":
            out.append({"from": "~" + a, "to": b, "proof": proof})
        elif kind == "incompatible":
            out.append({"from": a, "to": "~" + b, "proof": proof})
    _READ["links"] = (signature, out)
    return [dict(link) for link in out]


def _load_open_problems_for_kb(content: Content) -> tuple[list[dict[str, Any]], list[dict[str, Any]]]:
    problems: list[dict[str, Any]] = []
    links: list[dict[str, Any]] = []
    seen_ids: set[str] = set()

    for pid, prob in sorted(content.open_problems.items()):
        resolved = None if prob.status == "open" else True
        for idx, combo in enumerate(prob.combinations):
            qid = f"content-problem:{pid}" if len(prob.combinations) == 1 else f"content-problem:{pid}#{idx + 1}"
            seen_ids.add(qid)
            problems.append({
                "id": qid,
                "title": prob.name,
                "kind": "existence",
                "facts": [[p, v] for p, v in combo],
                "carrier": None,
                "counterexample": False,
                "necessary_only": False,
                "resolved": resolved,
                "domain": "canonical",
                "tier": "A",
            })
        for space_id, prop_id in prob.cells:
            qid = f"content-problem:{pid}:{space_id}:{prop_id}"
            seen_ids.add(qid)
            problems.append({
                "id": qid,
                "title": f"{prob.name} ({space_id}: {prop_id})",
                "kind": "cell",
                "facts": [[prop_id, True]],
                "carrier": space_id,
                "counterexample": False,
                "necessary_only": False,
                "resolved": resolved,
                "domain": "canonical",
                "tier": "A",
            })

    snapshot_path = REPO_ROOT / "work" / "theory" / "snapshot.json"
    catalogue_path = REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json"
    meta_by_id = _catalogue_meta(catalogue_path)

    if snapshot_path.exists():
        try:
            snap = json.loads(snapshot_path.read_text(encoding="utf-8"))
            known_set = set(snap.get("known", ()))
            for qid, q in sorted(snap.get("questions", {}).items()):
                if qid in seen_ids or "/" in qid:
                    continue
                seen_ids.add(qid)
                meta = meta_by_id.get(qid, {})
                resolved = None
                if qid in known_set:
                    resolved = True
                elif ("~" + qid) in known_set:
                    resolved = False
                problems.append({
                    "id": qid,
                    "title": meta.get("title", qid),
                    "kind": "cell" if q.get("carrier") else ("projection" if q.get("necessary_only") else ("existence" if q.get("facts") else "opaque")),
                    "facts": [[p, bool(v)] for p, v in q.get("facts", ())],
                    "carrier": q.get("carrier"),
                    "counterexample": bool(q.get("counterexample", False)),
                    "necessary_only": bool(q.get("necessary_only", False)),
                    "resolved": resolved,
                    "domain": meta.get("domain", ""),
                    "tier": meta.get("tier", ""),
                })
            raw_links = snap.get("links", {})
            for e in raw_links.get("edges", ()):
                links.append({
                    "from": e["from"],
                    "to": e["to"],
                    "proof": e.get("proof", ""),
                })
            for e in raw_links.get("dual_relations", ()):
                a, b, rel = e["universal"], e["existential"], e["relation"]
                if rel == "exhaustive":
                    links.append({"from": "~" + a, "to": b, "proof": e.get("proof", "")})
                elif rel == "incompatible":
                    links.append({"from": a, "to": "~" + b, "proof": e.get("proof", "")})
        except Exception:
            pass

    if meta_by_id:
        problems.extend(_extract_catalogue_profiles(content, meta_by_id, seen_ids))
    if not links:
        links.extend(_load_checked_links_from_lean())

    return problems, links


class _DeclModules:
    """The modules of each declaration, read from the Rust-held index (as much of the mapping
    of ``_hand_written_index`` as the compilation asks: ``get``)."""

    __slots__ = ("_index",)

    def __init__(self, index: Any) -> None:
        self._index = index

    def get(self, decl: str, default: Any = None) -> Any:
        mods = self._index.mods(decl)
        return default if mods is None else mods


class _DeclSignatures:
    """The signatures of the theorems of the Rust-held index, by ``(module, declaration)``."""

    __slots__ = ("_index",)

    def __init__(self, index: Any) -> None:
        self._index = index

    def __bool__(self) -> bool:
        return True

    def get(self, key: tuple[str, str], default: Any = None) -> Any:
        sig = self._index.sig(*key)
        return default if sig is None else sig


def _python_mod_resolver(decl_to_mods: Any, space_ext: Any):
    """The reference for ``LeanIndex.resolve``: the modules a Lean expression needs."""
    text_memo: dict[str, tuple[str, ...]] = {}
    extra_memo: dict[tuple[str, tuple[str, ...]], list[str]] = {}
    tbe_findall = _TBE_REF_RE.findall
    dotted_findall = _DOTTED_REF_RE.findall
    single_dotted_fullmatch = _DOTTED_REF_RE.fullmatch
    decl_get = decl_to_mods.get
    space_ext_get = space_ext.get

    def _resolve_text(text: str) -> tuple[str, ...]:
        hit = text_memo.get(text)
        if hit is not None:
            return hit
        if not text or "." not in text:
            text_memo[text] = ()
            return ()
        direct = decl_get(text)
        if direct is not None and single_dotted_fullmatch(text) is not None:
            res = tuple(direct)
            text_memo[text] = res
            return res
        if direct is None and "TopologyByExample." not in text and single_dotted_fullmatch(text) is not None:
            text_memo[text] = ()
            return ()
        found: set[str] = set()
        if "TopologyByExample." in text:
            for ref in tbe_findall(text):
                parts = ref.split(".")
                for k in range(len(parts), 1, -1):
                    pref = ".".join(parts[:k])
                    mods = decl_get(pref)
                    if mods is not None:
                        found.update(mods)
                        break
        for ref in dotted_findall(text):
            mods = decl_get(ref)
            if mods is not None:
                found.update(mods)
        res = tuple(found)
        text_memo[text] = res
        return res

    def resolve(text: str, extra: tuple[str, ...] = ()) -> list[str]:
        key = (text, extra)
        hit = extra_memo.get(key)
        if hit is not None:
            return hit
        base = _resolve_text(text)
        if not base and not extra:
            out: list[str] = []
            extra_memo[key] = out
            return out
        if len(base) == 1 and not extra:
            mod = base[0]
            ext = space_ext_get(mod)
            out = [mod] if ext is None else sorted({mod, *ext})
            extra_memo[key] = out
            return out
        if not base and len(extra) == 1:
            mod = extra[0]
            if not mod:
                out = []
            else:
                ext = space_ext_get(mod)
                out = [mod] if ext is None else sorted({mod, *ext})
            extra_memo[key] = out
            return out
        selected: set[str] = set(base)
        for m in extra:
            if m:
                selected.add(m)
        for mod in list(selected):
            ext = space_ext_get(mod)
            if ext is not None:
                selected.update(ext)
        out = sorted(selected)
        extra_memo[key] = out
        return out

    return resolve


class _LazyDeclModules:
    """Lazy wrapper around `_DeclModules` / `decl_to_mods` so synthetic KBs with no Lean
    declarations never walk `lean/` to build the hand-written index."""

    __slots__ = ("_init", "_target")

    def __init__(self, init) -> None:
        self._init = init
        self._target = None

    def _ensure(self):
        t = self._target
        if t is None:
            _, t = self._init()
            self._target = t
        return t

    def get(self, name: str, default=None):
        return self._ensure().get(name, default)

    def __contains__(self, name: str) -> bool:
        return name in self._ensure()

    def __getitem__(self, name: str):
        return self._ensure()[name]


_NATIVE_RESOLVE_MEMO: dict[int, tuple[Any, dict[str, list[str]], dict[tuple[str, tuple[str, ...]], list[str]]]] = {}


def _make_mod_resolver(lean_dir: Path | None = LEAN_DIR):
    """``(resolve, decl_to_mods)``: the function giving the modules a Lean expression needs, and
    the modules of each declaration (asked by ``get``).

    Both read the index the Rust kernel holds (:func:`.content_lean.native_index`), which
    answers without the Python tables being made; where it is not available, or for a text it
    leaves to Python (a letter of another script directly before a name), the tables of
    ``_hand_written_index`` are read by the reference above. Initialized lazily on first use.
    When ``lean_dir is None``, returns a no-op resolver without scanning the repository."""
    if lean_dir is None:
        def _empty_resolve(text: str, extra: tuple[str, ...] = ()) -> list[str]:
            return sorted({m for m in extra if m}) if extra else []

        return _empty_resolve, {}
    state: list[Any] = []
    fast_plain: list[dict[str, list[str]]] = []
    fast_extra: list[dict[tuple[str, tuple[str, ...]], list[str]]] = []

    def _init():
        if state:
            return state[0]
        from .content_lean import native_index

        index = native_index(lean_dir)
        if index is None:
            decl_to_mods, _core_inst, _mod_imports, space_ext = _hand_written_index(lean_dir)
            py_resolve = _python_mod_resolver(decl_to_mods, space_ext)
            plain_memo: dict[str, list[str]] = {}
            extra_memo: dict[tuple[str, tuple[str, ...]], list[str]] = {}
            fast_plain.append(plain_memo)
            fast_extra.append(extra_memo)

            def _resolve_py(text: str, extra: tuple[str, ...] = ()) -> list[str]:
                if extra and not any(extra):
                    extra = ()
                if not extra:
                    hit = plain_memo.get(text)
                    if hit is not None:
                        return hit
                    found = py_resolve(text, ())
                    plain_memo[text] = found
                    return found
                key = (text, extra)
                hit = extra_memo.get(key)
                if hit is not None:
                    return hit
                found = py_resolve(text, extra)
                extra_memo[key] = found
                return found

            pair = (_resolve_py, decl_to_mods)
        else:
            reference: list[Any] = []
            native = index.resolve
            idx_key = id(index)
            held = _NATIVE_RESOLVE_MEMO.get(idx_key)
            if held is not None and held[0] is index:
                plain_memo, extra_memo = held[1], held[2]
            else:
                if len(_NATIVE_RESOLVE_MEMO) >= 16:
                    _NATIVE_RESOLVE_MEMO.clear()
                plain_memo, extra_memo = {}, {}
                _NATIVE_RESOLVE_MEMO[idx_key] = (index, plain_memo, extra_memo)
            fast_plain.append(plain_memo)
            fast_extra.append(extra_memo)

            def _resolve_native(text: str, extra: tuple[str, ...] = ()) -> list[str]:
                if extra and not any(extra):
                    extra = ()
                if not extra:
                    hit = plain_memo.get(text)
                    if hit is not None:
                        return hit
                    found = native(text, ())
                    if found is None:
                        if not reference:
                            decl_to_mods, _core_inst, _mod_imports, space_ext = _hand_written_index(lean_dir)
                            reference.append(_python_mod_resolver(decl_to_mods, space_ext))
                        found = reference[0](text, ())
                    plain_memo[text] = found
                    return found
                key = (text, extra)
                hit = extra_memo.get(key)
                if hit is not None:
                    return hit
                found = native(text, extra)
                if found is None:
                    if not reference:
                        decl_to_mods, _core_inst, _mod_imports, space_ext = _hand_written_index(lean_dir)
                        reference.append(_python_mod_resolver(decl_to_mods, space_ext))
                    found = reference[0](text, extra)
                extra_memo[key] = found
                return found

            pair = (_resolve_native, _DeclModules(index))
        state.append(pair)
        return pair

    def resolve(text: str, extra: tuple[str, ...] = ()) -> list[str]:
        if not text and not extra:
            return []
        if fast_plain:
            if not extra:
                hit = fast_plain[0].get(text)
                if hit is not None:
                    return hit
            else:
                hit = fast_extra[0].get((text, extra))
                if hit is not None:
                    return hit
            return state[0][0](text, extra)
        return _init()[0](text, extra)

    def prewarm(pairs: list[tuple[str, tuple[str, ...]]]) -> None:
        if not pairs:
            return
        _init()
        if not fast_plain:
            return
        from .content_lean import native_index

        index = native_index(lean_dir)
        if index is None or not hasattr(index, "resolve_many_pairs"):
            return
        held = _NATIVE_RESOLVE_MEMO.get(id(index))
        if held is None or held[0] is not index:
            return
        plain_memo, extra_memo = held[1], held[2]
        todo_plain: list[str] = []
        seen_plain: set[str] = set()
        todo_extra: list[tuple[str, tuple[str, ...]]] = []
        seen_extra: set[tuple[str, tuple[str, ...]]] = set()
        for text, extra in pairs:
            if not text and not extra:
                continue
            if not extra or not any(extra):
                if text not in plain_memo and text not in seen_plain:
                    seen_plain.add(text)
                    todo_plain.append(text)
            else:
                key = (text, extra)
                if key not in extra_memo and key not in seen_extra:
                    seen_extra.add(key)
                    todo_extra.append(key)
        batch: list[tuple[str, list[str]]] = [(t, []) for t in todo_plain]
        batch.extend((t, list(ex)) for t, ex in todo_extra)
        if not batch:
            return
        results = index.resolve_many_pairs(batch)
        n_plain = len(todo_plain)
        for i in range(n_plain):
            found = results[i]
            if found is not None:
                plain_memo[todo_plain[i]] = found
        for i, key in enumerate(todo_extra):
            found = results[n_plain + i]
            if found is not None:
                extra_memo[key] = found

    resolve.prewarm = prewarm  # type: ignore[attr-defined]
    return resolve, _LazyDeclModules(_init)


_LEAN_DECL_START_RE = re.compile(
    r"^(?:@\[.*?\]\s*)*(?:(?:public|private|protected|noncomputable|scoped|local)\s+)*"
    r"(?:theorem|lemma)\s+([A-Za-z0-9_.']+)(.*)$"
)


def _decl_sigs() -> Any:
    """The pre-indexed signatures of the hand-written library (checking that the index is
    current walks the library, so a loop over declarations takes them once)."""
    from .content_lean import _hand_written_decl_sigs, native_index

    index = native_index(LEAN_DIR)
    if index is not None:
        return _DeclSignatures(index)
    return _hand_written_decl_sigs(LEAN_DIR)


def _extract_exact_decl_sig(mod: str, full_decl: str,
                            sigs: Any = None) -> str | None:
    """Return the normalized signature text (between declaration name and `:=`/`where`)
    for the exact namespace-qualified Lean theorem `full_decl` in module `mod` (``sigs``:
    :func:`_decl_sigs`, when the caller has them)."""
    if sigs is None:
        sigs = _decl_sigs()
    if sigs:
        hit = sigs.get((mod, full_decl))
        if hit is not None:
            return hit
    path = LEAN_DIR.joinpath(*mod.split(".")).with_suffix(".lean")
    try:
        st = path.stat()
    except OSError:
        return None
    # (a declaration that is not indexed is looked for by the patterns below, once for a file
    # as it is: the two discoveries ask for the same declarations, and so does every compilation)
    stamp = (st.st_mtime_ns, st.st_size)
    known = _SIG_SCANS.get((mod, full_decl))
    if known is not None and known[0] == stamp:
        return known[1]
    found = _scan_exact_decl_sig(path, full_decl)
    if len(_SIG_SCANS) >= 4096:
        _SIG_SCANS.clear()
    _SIG_SCANS[mod, full_decl] = (stamp, found)
    return found


#: what :func:`_scan_exact_decl_sig` found for (module, declaration), with the file's time and size
_SIG_SCANS: dict[tuple[str, str], tuple[tuple[int, int], str | None]] = {}


_NS_LINE_RE = re.compile(r"^namespace\s+([A-Za-z0-9_.]+)")
_SEC_LINE_RE = re.compile(
    r"^(?:(?:@\[[^\]]*\]\s+)*(?:public\s+|noncomputable\s+)*)section(?:\s+([A-Za-z0-9_.]+))?\s*$"
)
_END_LINE_RE = re.compile(r"^end(?:\s+([A-Za-z0-9_.]+))?\s*$")
_STOP_SIG_RE = re.compile(r"(?::=|\bwhere\b)")


def _scan_exact_decl_sig(path: Path, full_decl: str) -> str | None:
    """The signature of the theorem ``full_decl`` as the lines of the file ``path`` declare it."""
    text = path.read_text(encoding="utf-8", errors="ignore")
    # (a declaration found below is a line "theorem <name>" whose name ends with the last part
    # of ``full_decl``: most files asked about have no such line)
    last_plain = full_decl.rsplit(".", 1)[-1]
    if last_plain not in text:
        return None
    last = re.escape(last_plain)
    if not re.search(rf"(?:theorem|lemma)\s+(?:[A-Za-z0-9_.']*\.)?{last}(?![A-Za-z0-9_.'])", text):
        return None
    lines = text.splitlines()

    stack: list[tuple[str, str | None]] = []
    n = len(lines)
    for idx, raw_line in enumerate(lines):
        s = raw_line.strip()
        m_ns = _NS_LINE_RE.match(s)
        if m_ns:
            for seg in m_ns.group(1).split("."):
                stack.append(("ns", seg))
            continue
        m_sec = _SEC_LINE_RE.match(s)
        if m_sec:
            stack.append(("sec", m_sec.group(1)))
            continue
        m_end = _END_LINE_RE.match(s)
        if m_end and stack:
            target_end = m_end.group(1)
            if target_end is None:
                stack.pop()
            else:
                for seg in reversed(target_end.split(".")):
                    while stack:
                        _, nm = stack.pop()
                        if nm == seg:
                            break
            continue
        m_d = _LEAN_DECL_START_RE.match(s)
        if not m_d:
            continue
        name = m_d.group(1)
        ns = [nm for kind, nm in stack if kind == "ns" and nm is not None]
        qual = name.removeprefix("_root_.") if name.startswith("_root_.") else ".".join([*ns, name])
        if qual != full_decl:
            continue
        # Accumulate signature up to top-level `:=` or `where`.
        chunk = [m_d.group(2)]
        for j in range(idx + 1, min(n, idx + 16)):
            chunk.append(lines[j])
            joined = " ".join(" ".join(chunk).split())
            if " :=" in joined or joined.endswith(":=") or " where" in joined:
                break
        joined = " ".join(" ".join(chunk).split())
        m_stop = _STOP_SIG_RE.search(joined)
        return joined[: m_stop.start()].strip() if m_stop else joined
    return None


_COLON_BRACKET_RE = re.compile(r"[()\[\]{}:]")


def _split_top_level_colon(sig: str) -> tuple[str, str] | None:
    depth = 0
    for m in _COLON_BRACKET_RE.finditer(sig):
        ch = m.group(0)
        if ch == ":":
            if depth == 0:
                i = m.start()
                return sig[:i].strip(), sig[i + 1 :].strip()
        elif ch in "([{":
            depth += 1
        elif depth > 0:
            depth -= 1
    return None


def _parse_binders(params: str) -> list[tuple[str, str]] | None:
    """Parse a Lean binder list into `(kind, inner_text)` where `kind` is `'('`, `'['`, or `'{'`."""
    out: list[tuple[str, str]] = []
    i = 0
    n = len(params)
    while i < n:
        while i < n and params[i].isspace():
            i += 1
        if i >= n:
            break
        ch = params[i]
        if ch not in "([{":
            return None
        close = {"(": ")", "[": "]", "{": "}"}[ch]
        depth = 1
        j = i + 1
        while j < n and depth > 0:
            if params[j] == ch:
                depth += 1
            elif params[j] == close:
                depth -= 1
            j += 1
        if depth != 0:
            return None
        out.append((ch, params[i + 1 : j - 1].strip()))
        i = j
    return out


@lru_cache(maxsize=256)
def _section_contexts(path: Path, mtime_ns: int, size: int) -> dict[str, tuple[str, ...]]:
    """Read section variables only for files with a candidate transfer.

    The fast declaration index records just the text after the theorem name.
    An instance in scope can be an additional hypothesis even when the
    theorem never mentions it explicitly.
    """
    from .lean_index import parse_lean_file

    return {d.name: d.context_variables for d in parse_lean_file(path).decls}


def _section_instances(mod: str, decl: str) -> list[str] | None:
    """Return ambient instance binders other than topologies, or fail closed."""
    path = LEAN_DIR.joinpath(*mod.split(".")).with_suffix(".lean")
    try:
        st = path.stat()
        context = _section_contexts(path, st.st_mtime_ns, st.st_size).get(decl)
    except OSError:
        return None
    if context is None:
        return None
    binders = _parse_binders(" ".join(context))
    if binders is None:
        return None
    # `include` can put an explicit section hypothesis in force as well.
    if any(
        kind == "(" and not re.search(r":\s*(?:Type\b|\w+\s*→)", group)
        for kind, group in binders
    ):
        return None
    return [
        group for kind, group in binders
        if kind == "[" and not re.fullmatch(r"(?:\w+\s*:\s*)?TopologicalSpace\s+\w+", group)
    ]


def _merge_discovered_relational_transfers(
    content: Content,
    base_transfers: list[dict[str, Any]],
    decl_to_mods: dict[str, set[str]],
) -> list[dict[str, Any]]:
    """Auto-discover relational property transfers (hereditary, closed/open/dense-hereditary,
    continuous/open/closed/quotient image) directly from verified `general` theorems in
    `content/theorems/` by inspecting their Lean signatures."""
    prop_by_head: dict[str, str] = {}
    for pid, prop in content.properties.items():
        if not prop.lean:
            continue
        s = " ".join(prop.lean.strip().split())
        # Explicit Prop arguments have parenthesised applications in the
        # catalogue to distinguish them from typeclass parameters.
        if s.startswith("(") and s.endswith(")"):
            s = s[1:-1].strip()
        if match := re.fullmatch(r"([A-Za-z0-9_.]+) X", s):
            head = match.group(1)
            prop_by_head[head] = pid
            prop_by_head[head.split(".")[-1]] = pid

    def sig_key(tr: dict[str, Any]) -> tuple:
        eq = tr.get("embed_quals") or {}
        mq = tr.get("map_quals") or {}
        return (
            tr["relation"],
            bool(tr.get("embedding_forward")),
            tuple(sorted(key for key, value in eq.items() if value)),
            bool(mq.get("open")),
            bool(mq.get("closed")),
            bool(mq.get("quotient")),
            bool(mq.get("perfect")),
            tr["premise_prop"],
            tr["conclusion_prop"],
            tuple(tuple(g) for g in tr.get("guards", ())),
        )

    out = list(base_transfers)
    seen = {sig_key(tr) for tr in out}

    decl_sigs = None
    for tid, th in sorted(content.theorems.items()):
        if th.kind != "general" or th.status != "lean" or not th.lean or th.axioms:
            continue
        decl = th.lean.strip()
        mods = decl_to_mods.get(decl, set())
        if not mods:
            continue
        if decl_sigs is None:
            decl_sigs = _decl_sigs()
        mod = sorted(mods)[0]
        sig = _extract_exact_decl_sig(mod, decl, decl_sigs)
        if not sig:
            continue
        split = _split_top_level_colon(sig)
        if split is None:
            continue
        params_str, ret = split
        m_ret = re.match(r"^([A-Za-z0-9_.]+)\s+([A-Za-z0-9_]+)$", ret)
        if not m_ret or m_ret.group(1) not in prop_by_head:
            continue
        concl_prop = prop_by_head[m_ret.group(1)]
        concl_var = m_ret.group(2)

        binders = _parse_binders(params_str)
        if binders is None:
            continue

        # Identify map variable `f : S → T`, map qualifier binders, and property binders.
        map_var: str | None = None
        src_var: str | None = None
        tgt_var: str | None = None
        rel_kind: str | None = None
        has_cont = False
        has_surj = False
        has_open_map = False
        has_closed_map = False
        has_closed_range = False
        has_dense_range = False
        has_quot = False
        explicit_args: list[str] = []
        prop_binders: list[tuple[str, str, str]] = []  # (kind, prop_id, var_name)
        valid = True

        for kind, grp in binders:
            # Type / TopologicalSpace binders
            if re.match(r"^[A-Za-z0-9_ ]+\s*:\s*Type(?:\s*[*u0-9{}]+)?$", grp):
                continue
            if re.match(r"^(?:[A-Za-z0-9_]+\s*:\s*)?TopologicalSpace\s+[A-Za-z0-9_]+$", grp):
                continue
            # Bare map variable `{f : X → Y}` or `(f : X → Y)`
            m_fn = re.match(r"^([A-Za-z0-9_]+)\s*:\s*([A-Za-z0-9_]+)\s*→\s*([A-Za-z0-9_]+)$", grp)
            if m_fn:
                if map_var is not None:
                    valid = False
                    break
                map_var, src_var, tgt_var = m_fn.group(1), m_fn.group(2), m_fn.group(3)
                if kind == "(":
                    explicit_args.append("f")
                continue
            # An inducing map with closed range includes every closed embedding.
            # Require the range to be that of the same function.
            if m := re.fullmatch(
                r"(?:[A-Za-z0-9_]+\s*:\s*)?IsClosed\s+\((?:Set\.)?range\s+(\w+)\)", grp
            ):
                if map_var is None or m.group(1) != map_var or kind != "(":
                    valid = False
                    break
                has_closed_range = True
                explicit_args.append("hf.isClosed_range")
                continue
            # Map qualifier binders
            m_map_pred = re.match(
                r"^(?:[A-Za-z0-9_]+\s*:\s*)?(?:Topology\.|Function\.)?"
                r"(IsInducing|IsEmbedding|IsClosedEmbedding|IsOpenEmbedding|IsDenseEmbedding|IsDenseInducing|IsQuotientMap|Continuous|Surjective|IsOpenMap|IsClosedMap|DenseRange|IsProperMap)\s+([A-Za-z0-9_]+)$",
                grp,
            )
            if m_map_pred:
                mp, mv = m_map_pred.group(1), m_map_pred.group(2)
                if map_var is not None and mv != map_var:
                    valid = False
                    break
                if mp == "DenseRange":
                    if map_var is None or kind != "(":
                        valid = False
                        break
                    has_dense_range = True
                    explicit_args.append("__DENSE__")
                elif mp == "IsProperMap":
                    # Proper preimages include closed subspaces. Surjectivity is
                    # a distinct hypothesis and cannot be inferred here.
                    if map_var is None or kind != "(" or rel_kind is not None:
                        valid = False
                        break
                    rel_kind = mp
                    explicit_args.append("hf.isProperMap")
                elif mp == "IsInducing":
                    if rel_kind is not None or kind != "(":
                        valid = False
                        break
                    rel_kind = mp
                    explicit_args.append("__INDUCING__")
                elif mp in ("IsEmbedding", "IsClosedEmbedding", "IsOpenEmbedding", "IsDenseEmbedding", "IsDenseInducing"):
                    if rel_kind is not None:
                        valid = False
                        break
                    rel_kind = mp
                    if kind == "(":
                        if mp == "IsDenseInducing":
                            explicit_args.append("⟨hf.toIsInducing, hdense⟩")
                        elif mp == "IsDenseEmbedding":
                            explicit_args.append("⟨hf, hdense⟩")
                        else:
                            explicit_args.append("hf")
                elif mp == "IsQuotientMap":
                    has_quot = True
                    if kind == "(":
                        explicit_args.append("hq")
                elif mp == "Continuous":
                    has_cont = True
                    if kind == "(":
                        explicit_args.append("hf")
                elif mp == "Surjective":
                    has_surj = True
                    if kind == "(":
                        explicit_args.append("hsurj")
                elif mp == "IsOpenMap":
                    has_open_map = True
                    if kind == "(":
                        explicit_args.append("hopen")
                elif mp == "IsClosedMap":
                    has_closed_map = True
                    if kind == "(":
                        explicit_args.append("hclosed")
                continue
            # Property binder `[P V]` or `(h : P V)`
            m_p = re.match(r"^(?:[A-Za-z0-9_]+\s*:\s*)?([A-Za-z0-9_.]+)\s+([A-Za-z0-9_]+)$", grp)
            if m_p and m_p.group(1) in prop_by_head:
                pid = prop_by_head[m_p.group(1)]
                vname = m_p.group(2)
                prop_binders.append((kind, pid, vname))
                if kind == "(":
                    explicit_args.append(f"__PROP_{len(prop_binders) - 1}__")
                continue
            # Any unrecognized binder (e.g. extra non-property hypothesis) rejects the theorem cleanly.
            valid = False
            break

        if not valid or not prop_binders:
            continue

        # Determine relation direction and qualifiers.
        if has_closed_range and rel_kind != "IsInducing":
            continue
        if rel_kind is not None and (has_cont or has_open_map or has_closed_map or has_surj or has_quot):
            continue
        if rel_kind == "IsProperMap":
            rel_kind = "IsClosedEmbedding"
        if rel_kind == "IsInducing":
            if map_var is None:
                continue
            rel_kind = "IsClosedEmbedding" if has_closed_range else "IsEmbedding"
            inducing = "hf.isEmbedding.isInducing" if has_closed_range else "hf.isInducing"
            explicit_args = [inducing if arg == "__INDUCING__" else arg for arg in explicit_args]
        elif "__INDUCING__" in explicit_args:
            continue
        if rel_kind in ("IsEmbedding", "IsClosedEmbedding", "IsOpenEmbedding", "IsDenseEmbedding", "IsDenseInducing"):
            relation = "embeds"
            eq = {
                "closed": rel_kind == "IsClosedEmbedding",
                "open": rel_kind == "IsOpenEmbedding",
                "dense": has_dense_range or rel_kind in ("IsDenseEmbedding", "IsDenseInducing"),
            }
            explicit_args = ["hdense" if arg == "__DENSE__" else arg for arg in explicit_args]
            mq: dict[str, bool] = {}
            # Embeddings transfer properties from target (`Y`) to source (`X`).
            if src_var is not None and concl_var != src_var:
                continue
            premise_candidates = [i for i, (_, _, vn) in enumerate(prop_binders) if vn != concl_var]
            if not premise_candidates:
                continue
            # Prefer matching property name if present, else first premise on target.
            prem_idx = next(
                (i for i in premise_candidates if prop_binders[i][1] == concl_prop),
                premise_candidates[0],
            )
        elif has_quot or (has_cont and (has_surj or has_dense_range or has_open_map)):
            # Surjections have dense range. Theorems about all continuous
            # open maps in particular apply to the surjective ones.
            relation = "surjects"
            explicit_args = ["hsurj.denseRange" if arg == "__DENSE__" else arg for arg in explicit_args]
            eq = {"closed": False, "open": False, "dense": False}
            mq = {
                "open": has_open_map,
                "closed": has_closed_map,
                "quotient": has_quot or has_open_map or has_closed_map,
                "perfect": False,
            }
            # Surjections transfer properties from source (`X`) to target (`Y`).
            if tgt_var is not None and concl_var != tgt_var:
                continue
            premise_candidates = [i for i, (_, _, vn) in enumerate(prop_binders) if vn != concl_var]
            if not premise_candidates:
                continue
            prem_idx = next(
                (i for i in premise_candidates if prop_binders[i][1] == concl_prop),
                premise_candidates[0],
            )
        else:
            continue

        # The written premise remains the premise. Section instances are extra
        # guards, never a reason to change the order of the explicit arguments.
        instances = _section_instances(mod, decl)
        if instances is None:
            continue
        for group in instances:
            m = re.fullmatch(r"(?:\w+\s*:\s*)?([\w.]+)\s+(\w+)", group)
            if not m or m[1] not in prop_by_head:
                valid = False
                break
            prop_binders.append(("[", prop_by_head[m[1]], m[2]))
        _, premise_prop, premise_var = prop_binders[prem_idx]
        roles = {premise_var: "source", concl_var: "target"}
        if relation == "embeds":
            roles = {premise_var: "target", concl_var: "source"}
        guards = []
        for i, (kind, pid, vn) in enumerate(prop_binders):
            if i == prem_idx:
                continue
            if kind != "[" or vn not in roles:
                valid = False
                break
            guards.append([roles[vn], pid, True])
        if not valid:
            continue

        final_args = [
            "hp" if a == f"__PROP_{prem_idx}__" else a
            for a in explicit_args
        ]
        lean_term = " ".join([decl, *final_args])
        entry: dict[str, Any] = {
            "id": tid,
            "relation": relation,
            "embed_quals": eq,
            "map_quals": mq,
            "premise_prop": premise_prop,
            "conclusion_prop": concl_prop,
            "guards": guards,
            "lean_term": lean_term,
            "lean_module": mod,
        }
        k = sig_key(entry)
        if k not in seen:
            seen.add(k)
            out.append(entry)

    return out


def _discover_operator_relations(
    content: Content,
    decl_to_mods: dict[str, set[str]],
) -> list[dict[str, Any]]:
    """Built-in + auto-discovered structural embeddings and projections for registered operators."""
    out: list[dict[str, Any]] = []
    seen: set[tuple[str, str, int, tuple]] = set()

    def add(entry: dict[str, Any]) -> None:
        guard = tuple(entry.get("embed_guard", {}).items())
        key = (entry["operator"], entry["relation"], entry["arg_index"], guard)
        if key in seen:
            return
        if entry["operator"] not in content.operators:
            return
        seen.add(key)
        out.append(entry)

    # Built-in Mathlib / core structural relations on standard operators:
    add({
        "id": "sum-inl-clopen-embedding",
        "operator": "sum",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"closed": True, "open": True, "dense": False},
        "map_quals": {},
        "lean_embed_expr": "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inl",
        "lean_closed_proof": "⟨Sum.inl, Topology.IsClosedEmbedding.inl⟩",
        "lean_open_proof": "⟨Sum.inl, Topology.IsOpenEmbedding.inl⟩",
        "lean_clopen_proof": "⟨Sum.inl, Topology.IsClosedEmbedding.inl, Topology.IsOpenEmbedding.inl⟩",
        "lean_bare_proof": "⟨Sum.inl, Topology.IsOpenEmbedding.inl.isEmbedding⟩",
        "lean_module": "",
        "desc": "clopen summand embedding (left)",
    })
    add({
        "id": "sum-inr-clopen-embedding",
        "operator": "sum",
        "relation": "embeds",
        "arg_index": 1,
        "embed_quals": {"closed": True, "open": True, "dense": False},
        "map_quals": {},
        "lean_embed_expr": "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inr",
        "lean_closed_proof": "⟨Sum.inr, Topology.IsClosedEmbedding.inr⟩",
        "lean_open_proof": "⟨Sum.inr, Topology.IsOpenEmbedding.inr⟩",
        "lean_clopen_proof": "⟨Sum.inr, Topology.IsClosedEmbedding.inr, Topology.IsOpenEmbedding.inr⟩",
        "lean_bare_proof": "⟨Sum.inr, Topology.IsOpenEmbedding.inr.isEmbedding⟩",
        "lean_module": "",
        "desc": "clopen summand embedding (right)",
    })
    for i, (side, other) in enumerate((("inl", "inr"), ("inr", "inl"))):
        add({
            "id": f"sum-{side}-proper-embedding",
            "operator": "sum",
            "relation": "embeds",
            "arg_index": i,
            "embed_guard": {"nonempty": 1 - i},
            "embed_quals": {"closed": True, "open": True, "proper": True},
            "lean_qualified_proof": (
                f"fun ⟨p⟩ ↦ ⟨Sum.{side}, Topology.IsClosedEmbedding.{side}, "
                f"Topology.IsOpenEmbedding.{side}, fun hs ↦ (hs (Sum.{other} p)).elim "
                "fun _ he ↦ nomatch he⟩"
            ),
            "desc": "a summand is proper when the other summand is nonempty",
        })
    misses_infty = "fun hs ↦ (hs OnePoint.infty).elim fun x hx ↦ OnePoint.coe_ne_infty x hx"
    add({
        "id": "one-point-compactification-open-embedding",
        "operator": "one-point-compactification",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"open": True, "proper": True},
        "map_quals": {},
        "lean_embed_expr": "OnePoint.isOpenEmbedding_coe",
        "lean_qualified_proof": f"⟨OnePoint.some, OnePoint.isOpenEmbedding_coe, {misses_infty}⟩",
        "lean_open_proof": "⟨OnePoint.some, OnePoint.isOpenEmbedding_coe⟩",
        "lean_bare_proof": "⟨OnePoint.some, OnePoint.isOpenEmbedding_coe.isEmbedding⟩",
        "lean_module": "",
        "desc": "open embedding into its one-point compactification",
    })
    add({
        "id": "one-point-compactification-dense-embedding",
        "operator": "one-point-compactification",
        "relation": "embeds",
        "arg_index": 0,
        "embed_guard": {"noncompact": 0},
        "embed_quals": {"open": True, "dense": True, "proper": True},
        "lean_qualified_proof": (
            "fun h ↦ by haveI := not_compactSpace_iff.mp h; "
            "exact ⟨OnePoint.some, OnePoint.isOpenEmbedding_coe, OnePoint.denseRange_coe, "
            f"{misses_infty}⟩"
        ),
        "desc": "a noncompact space is dense in its one-point compactification",
    })
    add({
        "id": "one-point-compactification-clopen-embedding",
        "operator": "one-point-compactification",
        "relation": "embeds",
        "arg_index": 0,
        "embed_guard": {"compact": 0},
        "embed_quals": {"closed": True, "open": True, "proper": True},
        "lean_qualified_proof": (
            "fun h ↦ ⟨OnePoint.some, ⟨OnePoint.isOpenEmbedding_coe.isEmbedding, "
            "by rw [← Set.image_univ]; exact OnePoint.isClosed_image_coe.mpr "
            "⟨isClosed_univ, h.isCompact_univ⟩⟩, OnePoint.isOpenEmbedding_coe, "
            f"{misses_infty}⟩"
        ),
        "desc": "a compact space is clopen in its one-point compactification",
    })
    ce = "TopologyByExample.ClosedExtension"
    oe = "TopologyByExample.OpenExtension"
    ext_module = "TopologyByExample.Operators.SparseTwin001"
    add({
        "id": "closed-extension-closed-subspace",
        "operator": "closed-extension",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"closed": True, "nowhere_dense": True, "proper": True},
        "lean_embed_expr": f"{ce}.isClosedEmbedding_some",
        "lean_qualified_proof": (
            f"⟨{ce}.some, {ce}.isClosedEmbedding_some, by rw [{ce}.range_some]; "
            f"exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨{ce}.isOpen_singleton_point, "
            f"{ce}.dense_singleton_point⟩).2, "
            f"fun hs ↦ (hs {ce}.point).elim fun x hx ↦ {ce}.some_ne_point x hx⟩"
        ),
        "lean_closed_proof": f"⟨_, {ce}.isClosedEmbedding_some⟩",
        "lean_bare_proof": f"⟨_, {ce}.isEmbedding_some⟩",
        "lean_module": ext_module,
        "desc": "closed nowhere dense embedding into its closed extension",
    })
    misses_point = f"fun hs ↦ (hs {oe}.point).elim fun x hx ↦ {oe}.some_ne_point x hx"
    add({
        "id": "open-extension-open-subspace",
        "operator": "open-extension",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"open": True, "proper": True},
        "lean_embed_expr": f"{oe}.isOpenEmbedding_some",
        "lean_qualified_proof": f"⟨{oe}.some, {oe}.isOpenEmbedding_some, {misses_point}⟩",
        "lean_open_proof": f"⟨_, {oe}.isOpenEmbedding_some⟩",
        "lean_bare_proof": f"⟨_, {oe}.isEmbedding_some⟩",
        "lean_module": ext_module,
        "desc": "proper open embedding into its open extension",
    })
    add({
        "id": "open-extension-dense-subspace",
        "operator": "open-extension",
        "relation": "embeds",
        "arg_index": 0,
        "embed_guard": {"nonempty": 0},
        "embed_quals": {"open": True, "dense": True, "proper": True},
        "lean_qualified_proof": (
            f"fun h ↦ by haveI := h; exact ⟨{oe}.some, {oe}.isOpenEmbedding_some, "
            f"{oe}.denseRange_some, {misses_point}⟩"
        ),
        "lean_module": ext_module,
        "desc": "a nonempty space is dense in its open extension",
    })
    add({
        "id": "countable-power-diagonal-embedding",
        "operator": "countable-power",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"closed": False, "open": False, "dense": False},
        "map_quals": {},
        "lean_embed_expr": "TopologyByExample.isEmbedding_const_pi_nat",
        "lean_bare_proof": "⟨fun x _ ↦ x, TopologyByExample.isEmbedding_const_pi_nat⟩",
        "lean_module": "TopologyByExample.Operators.CountablePower",
        "desc": "diagonal embedding into its countable power",
    })
    add({
        "id": "countable-power-projection",
        "operator": "countable-power",
        "relation": "surjects",
        "arg_index": 0,
        "embed_quals": {"closed": False, "open": False, "dense": False},
        "map_quals": {"open": True, "closed": False, "quotient": True, "perfect": False},
        "lean_embed_expr": "continuous_apply 0",
        "lean_open_proof": "⟨fun f ↦ f 0, continuous_apply 0, isOpenMap_eval 0, fun a ↦ ⟨fun _ ↦ a, rfl⟩⟩",
        "lean_bare_proof": "⟨fun f ↦ f 0, continuous_apply 0, fun a ↦ ⟨fun _ ↦ a, rfl⟩⟩",
        "lean_module": "",
        "desc": "open coordinate projection from its countable power",
    })
    add({
        "id": "alexandroff-duplicate-closed-embedding",
        "operator": "alexandroff-duplicate",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"closed": True, "open": False, "dense": False},
        "map_quals": {},
        "lean_embed_expr": "TopologyByExample.AlexandroffDuplicate.closedInnerEmbedding",
        "lean_closed_proof": "⟨_, TopologyByExample.AlexandroffDuplicate.closedInnerEmbedding⟩",
        "lean_bare_proof": "⟨_, TopologyByExample.AlexandroffDuplicate.closedInnerEmbedding.isEmbedding⟩",
        "lean_module": "TopologyByExample.Operators.DuplicateTransfers",
        "desc": "closed embedding into its Alexandroff duplicate",
    })
    add({
        "id": "alexandroff-duplicate-projection",
        "operator": "alexandroff-duplicate",
        "relation": "surjects",
        "arg_index": 0,
        "embed_quals": {"closed": False, "open": False, "dense": False},
        "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
        "lean_embed_expr": "TopologyByExample.AlexandroffDuplicate.continuous_fst",
        "lean_bare_proof": "⟨TopologyByExample.AlexandroffDuplicate.fst, TopologyByExample.AlexandroffDuplicate.continuous_fst, fun y ↦ ⟨TopologyByExample.AlexandroffDuplicate.inner y, rfl⟩⟩",
        "lean_module": "TopologyByExample.Spaces.ConcentricCircles",
        "desc": "continuous projection from its Alexandroff duplicate",
    })
    add({
        "id": "uniform-cone-closed-embedding",
        "operator": "uniform-cone",
        "relation": "embeds",
        "arg_index": 0,
        "embed_quals": {"closed": True, "proper": True},
        "map_quals": {},
        "lean_embed_expr": "TopologyByExample.UniformCone.isClosedEmbedding_base",
        "lean_qualified_proof": (
            "⟨TopologyByExample.UniformCone.base, TopologyByExample.UniformCone.isClosedEmbedding_base, "
            "fun hs ↦ (hs TopologyByExample.UniformCone.apex).elim fun _ he ↦ nomatch he⟩"
        ),
        "lean_closed_proof": "⟨TopologyByExample.UniformCone.base, TopologyByExample.UniformCone.isClosedEmbedding_base⟩",
        "lean_bare_proof": "⟨TopologyByExample.UniformCone.base, TopologyByExample.UniformCone.isClosedEmbedding_base.isEmbedding⟩",
        "lean_module": "TopologyByExample.Theorems.SparseTwin013",
        "desc": "closed embedding into its uniform cone",
    })

    # Auto-discover unconditional unary operator embeddings from `content/theorems/` (`kind: general`).
    op_by_head: dict[str, tuple[str, str]] = {}
    for oid, op in content.operators.items():
        if op.arity == 1 and op.lean and not op.stub:
            m = re.match(r"^([A-Za-z0-9_.]+)\s+\{arg1\}$", op.lean.strip())
            if m:
                full_h = m.group(1)
                op_by_head[full_h] = (oid, full_h)
                op_by_head[full_h.split(".")[-1]] = (oid, full_h)

    decl_sigs = None
    for tid, th in sorted(content.theorems.items()):
        if th.kind != "general" or th.status != "lean" or not th.lean or th.axioms:
            continue
        decl = th.lean.strip()
        mods = decl_to_mods.get(decl, set())
        if not mods:
            continue
        if decl_sigs is None:
            decl_sigs = _decl_sigs()
        mod = sorted(mods)[0]
        sig = _extract_exact_decl_sig(mod, decl, decl_sigs)
        if not sig:
            continue
        split = _split_top_level_colon(sig)
        if split is None:
            continue
        params_str, ret = split
        binders = _parse_binders(params_str)
        if binders is None:
            continue
        # Only unconditional theorems (only Type and TopologicalSpace binders).
        if any(
            not re.match(r"^[A-Za-z0-9_ ]+\s*:\s*Type(?:\s*[*u0-9{}]+)?$", grp)
            and not re.match(r"^(?:[A-Za-z0-9_]+\s*:\s*)?TopologicalSpace\s+[A-Za-z0-9_]+$", grp)
            for _, grp in binders
        ):
            continue
        m_emb = re.match(r"^(?:Topology\.)?(Is(?:Closed|Open)?Embedding)\s+(.+)$", ret)
        if not m_emb:
            continue
        emb_kind, fn_expr = m_emb.group(1), m_emb.group(2).strip()
        # Match target unary operator either from `→ OpHead X` inside fn_expr or from the decl's namespace prefix.
        matched_op: str | None = None
        for head, (oid, _) in op_by_head.items():
            if re.search(rf"→\s*{re.escape(head)}\s+[A-Za-z0-9_]+", fn_expr):
                matched_op = oid
                break
        if matched_op is None:
            decl_ns = ".".join(decl.split(".")[:-1])
            for head, (oid, full_h) in op_by_head.items():
                if decl_ns == full_h or decl_ns.endswith("." + head):
                    matched_op = oid
                    break
        # An embedding with section instances is not unconditional.
        if matched_op is None or _section_instances(mod, decl) != []:
            continue
        eq = {
            "closed": emb_kind == "IsClosedEmbedding",
            "open": emb_kind == "IsOpenEmbedding",
            "dense": False,
        }
        kind_word = "closed" if eq["closed"] else ("open" if eq["open"] else "")
        add({
            "id": tid,
            "operator": matched_op,
            "relation": "embeds",
            "arg_index": 0,
            "embed_quals": eq,
            "map_quals": {},
            "lean_embed_expr": decl,
            "lean_closed_proof": f"⟨_, {decl}⟩" if eq["closed"] else None,
            "lean_open_proof": f"⟨_, {decl}⟩" if eq["open"] else None,
            "lean_bare_proof": f"⟨_, ({decl}).isEmbedding⟩" if (eq["closed"] or eq["open"]) else f"⟨_, {decl}⟩",
            "lean_module": mod,
            "desc": f"{kind_word} embedding into its {content.operators[matched_op].name.lower()}".strip(),
        })

    return out


def _universal_relations(content: Content) -> list[dict[str, Any]]:
    """Declarative universality theorems (`embeds(Y, U)` and `surjects(U, Y)`) backed by Lean."""
    raw = [
        # --- Universal embeddings into named spaces (prefer simpler named spaces before powers!) ---
        {
            "id": "universal-real-line",
            "relation": "embeds",
            "embed_quals": {},
            "map_quals": {},
            "universal_space": {"kind": "named", "id": "real-line"},
            "required_props": ["embeddable-in-real-line"],
            "required_conds": [],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.EmbeddableInRealLine.out (X := {target})",
            "lean_module": "TopologyByExample.Theorems.PolishSpacesProperties",
            "theorem_id": None,
            "desc": "the defining embedding into the real line",
        },
        {
            "id": "universal-hilbert-cube",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "named", "id": "hilbert-cube"},
            "required_props": ["completely-regular", "t0", "second-countable"],
            "required_conds": [],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_hilbertCube (X := {target})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every second-countable Tychonoff space embeds in the Hilbert cube [0, 1]^ℕ",
        },
        {
            "id": "universal-cantor-set-embedding",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "named", "id": "cantor-set"},
            "required_props": ["zero-dimensional", "t0", "second-countable"],
            "required_conds": [],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_cantorSet (X := {target})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every second-countable zero-dimensional T₀ space embeds in the Cantor set {0, 1}^ℕ",
        },
        {
            "id": "universal-cantor-cube-continuum",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "named", "id": "cantor-cube-continuum"},
            "required_props": ["zero-dimensional", "t0"],
            "required_conds": [],
            "card_func": "weight",
            "card_bound": "c",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_cantorCube_bool (X := {target}) (I := ℝ) (by rw [Cardinal.mk_real]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every zero-dimensional T₀ space of weight ≤ 𝔠 embeds in the Cantor cube {0, 1}^𝔠",
        },
        {
            "id": "universal-cantor-cube-two-to-c",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "named", "id": "cantor-cube-two-to-c"},
            "required_props": ["zero-dimensional", "t0"],
            "required_conds": [],
            "card_func": "weight",
            "card_bound": "power",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_cantorCube_bool (X := {target}) (I := Set ℝ) (by rw [Cardinal.mk_set, Cardinal.mk_real]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every zero-dimensional T₀ space of weight ≤ 2^𝔠 embeds in the Cantor cube {0, 1}^{2^𝔠}",
        },
        # --- Universal embeddings into parametric powers ---
        {
            "id": "universal-alexandroff-cube-nat",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "countable_power", "base": "named:sierpinski-space"},
            "required_props": ["t0", "second-countable"],
            "required_conds": [],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_alexandroffCube_nat (X := {target})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every second-countable T₀ space embeds in the countable Alexandroff cube S^ℕ",
        },
        {
            "id": "universal-alexandroff-cube",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "power", "base": "named:sierpinski-space"},
            "required_props": ["t0"],
            "required_conds": [],
            "card_func": "weight",
            "card_bound": "exp",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_alexandroffCube (X := {target}) (I := Quotient.out (({exp}) : Cardinal.{0})) (by rw [Cardinal.mk_out]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every T₀ space of weight ≤ κ embeds in the Alexandroff cube (sierpinski-space)^κ",
        },
        {
            "id": "universal-tychonoff-cube",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "power", "base": "named:unit-interval"},
            "required_props": ["completely-regular", "t0"],
            "required_conds": [],
            "card_func": "weight",
            "card_bound": "exp",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_tychonoffCube (X := {target}) (I := Quotient.out (({exp}) : Cardinal.{0})) (by rw [Cardinal.mk_out]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every Tychonoff space of weight ≤ κ embeds in the Tychonoff cube [0, 1]^κ",
        },
        {
            "id": "universal-cantor-cube",
            "relation": "embeds",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {},
            "universal_space": {"kind": "power", "base": "discrete:2"},
            "required_props": ["zero-dimensional", "t0"],
            "required_conds": [],
            "card_func": "weight",
            "card_bound": "exp",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_isEmbedding_cantorCube (X := {target}) (I := Quotient.out (({exp}) : Cardinal.{0})) (by rw [Cardinal.mk_out]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every zero-dimensional T₀ space of weight ≤ κ embeds in the Cantor cube 2^κ",
        },
        # --- Universal continuous surjections ---
        {
            "id": "cantor-set-surjects-compact-metrizable",
            "relation": "surjects",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
            "universal_space": {"kind": "named", "id": "cantor-set"},
            "required_props": ["compact", "metrizable"],
            "required_conds": ["nonempty"],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace ({target})",
            "lean_module": "TopologyByExample.Spaces.CantorSet",
            "theorem_id": "cantor-set-surjects-compact-metrizable",
            "desc": "every nonempty compact metrizable space is a continuous image of the Cantor set (Alexandroff–Hausdorff)",
        },
        {
            "id": "universal-stone-cech-nat-surjection",
            "relation": "surjects",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
            "universal_space": {"kind": "named", "id": "stone-cech-naturals"},
            "required_props": ["compact", "t2", "separable"],
            "required_conds": ["nonempty"],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.UniversalSpaces.exists_continuous_surjective_stoneCechNat (X := {target})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every nonempty separable compact Hausdorff space is a continuous image of βℕ",
        },
        {
            "id": "universal-stone-cech-two-to-c-surjection",
            "relation": "surjects",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
            "universal_space": {"kind": "named", "id": "stone-cech-two-to-c"},
            "required_props": ["compact", "t2"],
            "required_conds": ["nonempty"],
            "card_func": "density",
            "card_bound": "power",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_continuous_surjective_ultrafilter (X := {target}) (I := Set ℝ) (by rw [Cardinal.mk_set, Cardinal.mk_real]; {hcard})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every nonempty compact Hausdorff space of density ≤ 2^𝔠 is a continuous image of β(2^𝔠)",
        },
        {
            "id": "universal-baire-space-surjection",
            "relation": "surjects",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
            "universal_space": {"kind": "named", "id": "baire-space"},
            "required_props": ["separable", "completely-metrizable"],
            "required_conds": ["nonempty"],
            "card_func": None,
            "card_bound": None,
            "lean_term": "TopologyByExample.UniversalSpaces.exists_continuous_surjective_baireSpace (X := {target})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every nonempty Polish space is a continuous image of Baire space ℕ^ℕ",
        },
        {
            "id": "universal-discrete-surjection",
            "relation": "surjects",
            "embed_quals": {"closed": False, "open": False, "dense": False},
            "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
            "universal_space": {"kind": "discrete_param"},
            "required_props": [],
            "required_conds": ["nonempty"],
            "card_func": "size",
            "card_bound": "exp",
            "lean_term": "TopologyByExample.UniversalSpaces.exists_continuous_surjective_discrete (X := {target}) (I := {exp_carrier}) (by simpa [Cardinal.mk_out, Cardinal.mk_real, Cardinal.mk_nat, Cardinal.mk_fintype, Fintype.card_fin] using {hcard_ident})",
            "lean_module": "TopologyByExample.Theorems.UniversalSpaces",
            "theorem_id": None,
            "desc": "every nonempty space of cardinality ≤ κ is a continuous image of discrete(κ)",
        },
    ]
    out: list[dict[str, Any]] = []
    for entry in raw:
        us = entry["universal_space"]
        if us["kind"] == "named" and us["id"] not in content.spaces:
            continue
        if us["kind"] in ("power", "countable_power"):
            base = us["base"]
            if base.startswith("named:") and base.removeprefix("named:") not in content.spaces:
                continue
        if any(p not in content.properties for p in entry["required_props"]):
            continue
        if any(c not in content.conditions for c in entry["required_conds"]):
            continue
        out.append(entry)
    return out


def _space_imports(content: Content, sp: Space) -> tuple[str, ...]:
    """Use the factor modules for a named product whose page points at the library root."""
    module = (sp.lean or {}).get("module")
    if module == "TopologyByExample" and sp.operator == "product" and len(sp.args) == 2:
        factors = tuple((content.spaces[s].lean or {}).get("module", "") for s in sp.args)
        if all(factors):
            return factors
    return (module,) if module else ()


@one_module_listing()
def compile_kb(
    content: Content | None = None,
    *,
    lean_only: bool = True,
    include_open_problems: bool = True,
    lean_dir: Path | None = LEAN_DIR,
    _return_json: bool = False,
) -> Any:
    """Compile `content/` into a JSON-serializable Knowledge Base dictionary."""
    if content is None:
        content = load_content(CONTENT_DIR)

    _mods_for, decl_to_mods = _make_mod_resolver(lean_dir)
    _member_proof_cache: dict[str, Any] = {}
    allowed_statuses = {"lean"} if lean_only else {"lean", "proved", "claimed"}
    if hasattr(_mods_for, "prewarm") and not kb_reference():
        prewarm_pairs: list[tuple[str, tuple[str, ...]]] = []
        for p in content.properties.values():
            prewarm_pairs.append(((p.lean or "") + " " + (p.lean_invariant or ""), ()))
        for c in content.conditions.values():
            prewarm_pairs.append(((c.lean or "") + " " + (c.implied_by_proof or ""), ()))
        for a in content.axioms.values():
            if a.lean:
                prewarm_pairs.append((a.lean, ()))
        for op in content.operators.values():
            if op.lean:
                prewarm_pairs.append((op.lean, ()))
        for sp in content.spaces.values():
            if lean_only and not sp.lean:
                continue
            sp_lean = sp.lean
            if sp_lean:
                lty = sp_lean.get("type")
                if lty:
                    prewarm_pairs.append((lty, ()))
            ex_t = _space_imports(content, sp)
            if ex_t:
                if sp.family and sp.family in content.families and content.families[sp.family].lean:
                    fm = content.families[sp.family].lean.get("module")
                    prewarm_pairs.append(("", (*ex_t, fm) if fm else ex_t))
                else:
                    prewarm_pairs.append(("", ex_t))
            for val_rec in sp.values.values():
                if val_rec.value in ("true", "false") and val_rec.status in allowed_statuses:
                    prewarm_pairs.append((_proof(val_rec.lean or "instance", val_rec.lean_proof), ex_t))
            for sc in sp.conditions.values():
                if sc.status in allowed_statuses:
                    prewarm_pairs.append((_proof(sc.lean or "instance", sc.lean_proof), ()))
        for th in content.theorems.values():
            if th.status in allowed_statuses and th.lean:
                prewarm_pairs.append((_proof(th.lean, th.lean_proof), ()))
        if len(prewarm_pairs) >= 128:
            _mods_for.prewarm(prewarm_pairs)

    properties = [
        {
            "id": p.id,
            "name": p.name,
            "aliases": list(p.aliases),
            "role": p.role,
            "lean": p.lean,
            "is_class": bool(CLASS_EXPR_RE.match(p.lean or "")),
            "lean_invariant": p.lean_invariant,
            "lean_modules": _mods_for((p.lean or "") + " " + (p.lean_invariant or "")),
            "forms": _forms_dict(p.forms),
        }
        for p in content.properties.values()
    ]

    conditions = [
        {
            "id": c.id,
            "lean": c.lean,
            "is_class": bool(CLASS_EXPR_RE.match(c.lean or "")),
            "forms": _forms_dict(c.forms),
            "implied_by": [
                # Being nonempty is itself a property; the engine proves this link directly.
                *([["empty-space-property", False]] if c.id == "nonempty" else []),
                *([prop, val] for prop, val in c.implied_by if prop != "empty-space-property"),
            ],
            "implied_by_proof": c.implied_by_proof,
            "lean_modules": _mods_for((c.lean or "") + " " + (c.implied_by_proof or "")),
        }
        for c in content.conditions.values()
    ]

    axioms = [
        {
            "id": a.id,
            "name": a.name,
            "abbreviation": a.abbreviation or a.id,
            "negation": a.negation,
            "lean": a.lean,
            "lean_modules": _mods_for(a.lean or ""),
            "consistent_pos": _has_consistency_note(a, CONSISTENCY_NOTE),
            "consistent_neg": _has_consistency_note(a, NEGATION_CONSISTENCY_NOTE),
        }
        for a in content.axioms.values()
    ]

    axiom_implications = []
    for th in content.theorems.values():
        if th.kind == "general" and th.axiom_implication and th.status in allowed_statuses:
            hyp, concl = th.axiom_implication
            axiom_implications.append({
                "theorem_id": th.id,
                "hypothesis": hyp,
                "conclusion": concl,
                "lean": th.lean,
                "lean_modules": _mods_for(th.lean or ""),
            })

    consistency_regimes = []
    for rec in content.consistency:
        note = rec.note or ""
        large_card = "pfa" in rec.axioms or "supercompact" in note.lower()
        consistency_regimes.append({
            "axioms": list(rec.axioms),
            "large_cardinal": large_card,
            "note": note,
        })

    operators = [
        {
            "id": op.id,
            "name": op.name,
            "arity": op.arity,
            "lean": op.lean,
            "lean_modules": _mods_for(op.lean or ""),
            "notation": op.notation,
            "phrase": op.phrase_template(),
            "stub": op.stub,
        }
        for op in content.operators.values()
    ]
    existing_op_ids = {o["id"] for o in operators}
    for extra_op in (
        {
            "id": "compact-open-function-space",
            "name": "Compact-open function space $C_k(X)$",
            "arity": 1,
            "lean": "C({arg1}, ℝ)",
            "lean_modules": ["Mathlib.Topology.ContinuousMap.CompactOpen"],
            "notation": "C_k({arg1})",
            "phrase": "the compact-open function space $C_k({arg1})$",
            "stub": False,
        },
        {
            "id": "vietoris-hyperspace",
            "name": "Vietoris hyperspace $\\exp(X)$",
            "arity": 1,
            "lean": None,
            "lean_modules": [],
            "notation": "exp({arg1})",
            "phrase": "the Vietoris hyperspace of {arg1}",
            "stub": True,
        },
        {
            "id": "subcontinua-hyperspace",
            "name": "Hyperspace of subcontinua $C(X)$",
            "arity": 1,
            "lean": None,
            "lean_modules": [],
            "notation": "C_sub({arg1})",
            "phrase": "the hyperspace of subcontinua of {arg1}",
            "stub": True,
        },
    ):
        if extra_op["id"] not in existing_op_ids:
            operators.append(extra_op)

    families = []
    for fam in content.families.values():
        fam_conds = []
        for fc in fam.conditions.values():
            prop_lit = None
            if fc.property is not None:
                p, pos = fc.property
                prop_lit = p if pos else f"~{p}"
            fam_conds.append({
                "id": fc.id,
                "statement": fc.statement,
                "lean": fc.lean,
                "implies": list(fc.implies),
                "property": prop_lit,
            })
        fam_vals = []
        for fv in fam.values.values():
            if fv.status not in allowed_statuses:
                continue
            fam_vals.append({
                "id": fv.id,
                "property": fv.property,
                "condition": fv.condition,
                "value": bool(fv.value),
                "when": list(fv.when),
                "lean": fv.lean,
                "lean_proof": fv.lean_proof,
            })
        families.append({
            "id": fam.id,
            "name": fam.name,
            "aliases": list(fam.aliases),
            "parameters": fam.parameters,
            "conditions": fam_conds,
            "values": fam_vals,
            "lean_binders": fam.lean.get("binders") if fam.lean else None,
            "lean_space": fam.lean.get("space") if fam.lean else None,
            "lean_module": fam.lean.get("module") if fam.lean else None,
            "subject": fam.subject or fam.name,
            "parametric_kind": _PARAMETRIC_FAMILIES.get(fam.id),
        })

    prop_index = {p["id"]: i for i, p in enumerate(properties)}
    cardinal_computations = card_mod.read_computations(content)
    # the loop over each row's derivations, in the kernel (the reference is below)
    row_props = None
    if not kb_reference():
        try:
            from ._query import kb_row_props as row_props
        except ImportError:
            pass

    from .content import STATUS_RANK, prefetch_space_rows

    # Prefetch all eligible space rows (including those with axiom requirements) in parallel Rust threads.
    prefetch_space_rows(content, [sid for sid, sp in content.spaces.items() if not lean_only or sp.lean])
    allowed_mask = 0
    for st in allowed_statuses:
        r = STATUS_RANK.get(st, -1)
        if r >= 0:
            allowed_mask |= 1 << r
    table_prop_maps: dict[int, list[int | None]] = {}

    spaces = []
    for sid, sp in content.spaces.items():
        if lean_only and not sp.lean:
            continue
        reqs = sorted(space_requirements(content, sid))
        try:
            row = space_row(content, sid, axioms=reqs)
        except Exception:
            row = None

        facts = []
        pos_props = []
        neg_props = []
        direct_prop_set: set[str] = set()
        sp_mod_set: set[str] = set()
        lean_ty = sp.lean.get("type") if sp.lean else None
        if lean_ty:
            sp_mod_set.update(_mods_for(lean_ty))
        sp_mod_t = _space_imports(content, sp)

        if row is not None:
            native = None if kb_reference() else row.__dict__.get("_native")
            if native is not None and hasattr(native[1], "kb_derived_props") and "derivations" not in row.__dict__:
                given, result, tbl_prop_index, table = native
                for pid, deriv in given.items():
                    if deriv.status in allowed_statuses and isinstance(deriv.value, bool):
                        pi = prop_index.get(pid)
                        if pi is not None:
                            (pos_props if deriv.value else neg_props).append(pi)
                tid = id(table)
                pmap = table_prop_maps.get(tid)
                if pmap is None:
                    pmap = [None] * len(tbl_prop_index)
                    for pid, idx in tbl_prop_index.items():
                        pmap[idx] = prop_index.get(pid)
                    table_prop_maps[tid] = pmap
                dpos, dneg = result.kb_derived_props(pmap, allowed_mask)
                pos_props.extend(dpos)
                neg_props.extend(dneg)
            elif row_props is not None:
                pos_props, neg_props = row_props(row.derivations, prop_index, allowed_statuses)
            else:
                pi_get = prop_index.get
                pos_app = pos_props.append
                neg_app = neg_props.append
                for pid, deriv in row.derivations.items():
                    val = deriv.value
                    if (val is True or val is False) and deriv.status in allowed_statuses:
                        pi = pi_get(pid)
                        if pi is not None:
                            (pos_app if val else neg_app)(pi)

        # 1. Direct space value files (always have exact verified Lean proof terms!)
        for pid, val_rec in sp.values.items():
            raw_v = val_rec.value
            if (raw_v == "true" or raw_v == "false") and val_rec.status in allowed_statuses:
                bv = raw_v == "true"
                expr = _proof(val_rec.lean or "instance", val_rec.lean_proof)
                direct_prop_set.add(pid)
                fmods = _mods_for(expr, sp_mod_t)
                sp_mod_set.update(fmods)
                facts.append({
                    "property": pid,
                    "value": bv,
                    "lean": val_rec.lean,
                    "lean_proof": val_rec.lean_proof,
                    "lean_expr": expr,
                    "lean_modules": fmods,
                    "direct": True,
                    "from_family": None,
                })

        # 2. Inherited family values for family members (compiled with member witness proofs!)
        app_fvs = None
        if sp.family and sp.family in content.families:
            fam = content.families[sp.family]
            fam_mod = fam.lean.get("module", "") if fam.lean else ""
            fam_sp_t = (fam_mod, *sp_mod_t)
            app_fvs = applicable_family_values(content, sid)
            for fv in app_fvs:
                if fv.status not in allowed_statuses or not fv.property or fv.property in direct_prop_set:
                    continue
                inh_expr = _member_inherited_proof(content, sid, fv, _member_proof_cache)
                if inh_expr:
                    direct_prop_set.add(fv.property)
                    fmods = _mods_for(inh_expr, fam_sp_t)
                    sp_mod_set.update(fmods)
                    facts.append({
                        "property": fv.property,
                        "value": bool(fv.value),
                        "lean": fv.lean,
                        "lean_proof": fv.lean_proof,
                        "lean_expr": inh_expr,
                        "lean_modules": fmods,
                        "direct": True,
                        "from_family": fv.key,
                    })

        independent_cases = []
        for pid, val in sp.values.items():
            if val.value == "independent":
                for case in val.cases:
                    if case.status in allowed_statuses:
                        independent_cases.append({
                            "property": pid,
                            "axioms": list(case.axioms),
                            "value": bool(case.value),
                            "lean": case.lean,
                            "lean_proof": case.lean_proof,
                        })

        sp_conds = []
        for cid, sc in sp.conditions.items():
            if sc.status in allowed_statuses:
                cexpr = _proof(sc.lean or "instance", sc.lean_proof)
                sp_mod_set.update(_mods_for(cexpr))
                sp_conds.append({
                    "condition": cid,
                    "lean": sc.lean,
                    "lean_proof": sc.lean_proof,
                    "lean_expr": cexpr,
                })
        # Also include inherited family side conditions (e.g. `nonempty`)!
        if app_fvs is not None:
            existing_cids = {c["condition"] for c in sp_conds}
            for fv in app_fvs:
                if fv.status in allowed_statuses and fv.condition and fv.value and fv.condition not in existing_cids:
                    inh_expr = _member_inherited_proof(content, sid, fv, _member_proof_cache)
                    if inh_expr:
                        sp_mod_set.update(_mods_for(inh_expr))
                        sp_conds.append({
                            "condition": fv.condition,
                            "lean": fv.lean,
                            "lean_proof": fv.lean_proof,
                            "lean_expr": inh_expr,
                        })

        # Computations on a conditional space take its axioms as explicit hypotheses, in this order.
        card_hyps = " ".join(map(required_axiom_name, space_requirements(content, sid)))
        sp_cards = [
            {"left": a, "op": "<=" if op == "≤" else op, "right": b,
             "lean": f"({decl} {card_hyps})" if card_hyps else decl,
             "lean_modules": _mods_for(decl)}
            for (a, op, b, decl) in cardinal_computations.get(sid, ())
        ]

        extra_mod = sp_mod_t
        if sp.family and sp.family in content.families and content.families[sp.family].lean:
            fm = content.families[sp.family].lean.get("module")
            if fm:
                extra_mod = (*extra_mod, fm)
        if extra_mod:
            sp_mod_set.update(_mods_for("", extra_mod))
        sp_modules = sorted(sp_mod_set)

        # Heuristic for carriers in `Type 1` (`Ordinal` subtypes) that need `Shrink.{0}` in `∃ x : Type`.
        needs_shrink = bool(
            lean_ty
            and (
                "Ordinal" in lean_ty
                or "Set.Iio" in lean_ty
                or "Cardinal.out" in lean_ty
                or "OmegaOne" in lean_ty
                or "LongLine" in lean_ty
                or "LongRay" in lean_ty
                or "LongCircle" in lean_ty
                or "TychonoffPlank" in lean_ty
                or "DieudonnePlank" in lean_ty
            )
        )

        spaces.append({
            "id": sid,
            "name": sp.name,
            "aliases": list(sp.aliases),
            "subject": sp.subject or sp.example_name or sp.name,
            "family": sp.family,
            "family_hypothesis": list(sp.hypothesis),
            "construction": {"operator": sp.operator, "args": list(sp.args)} if sp.operator else None,
            "requires": reqs,
            "lean_type": lean_ty,
            "lean_module": sp_mod_t[0] if len(sp_mod_t) == 1 else None,
            "lean_modules": sp_modules,
            "needs_shrink": needs_shrink,
            "simplicity_rank": _space_simplicity_rank(sp, reqs),
            "conditions": sp_conds,
            "facts": facts,
            "pos_props": pos_props,
            "neg_props": neg_props,
            "independent_cases": independent_cases,
            "cardinals": sp_cards,
        })

    # Include only direct `status: lean` implications with exact compiled Lean proof terms
    # (skipping induced characterisation clauses without direct terms so every refutation compiles cleanly).
    implications = []
    for th in content.theorems.values():
        if th.kind != "implication" or th.status not in allowed_statuses:
            continue
        expr = _implication_lean_expr(content, th)
        if not expr:
            continue
        implications.append({
            "id": th.id,
            "name": th.name,
            "axioms": list(th.axioms),
            "conditions": [cid for _, cid in th.conditions],
            "hypotheses": [[p, v] for p, v in th.hypotheses],
            "conclusion": [th.conclusion[0], th.conclusion[1]] if th.conclusion is not None else None,
            "lean": th.lean,
            "lean_proof": th.lean_proof,
            "lean_expr": expr,
            "lean_modules": _mods_for(expr),
            "is_induced": False,
        })

    def transfer_literals(clause):
        return [{"role": role, "property": prop, "positive": pos} for role, prop, pos in clause]

    # A few canonical laws explicitly cite a proof in a solution module.
    # Locate just those declarations for the standalone query proof. Keep the
    # solution modules out of the index used to discover new transfer rules.
    solution_decls = None

    def transfer_modules(text):
        nonlocal solution_decls
        modules = _mods_for(text)
        if lean_dir is None or ".OpenProblems." not in text:
            return modules
        for name in _TBE_REF_RE.findall(text):
            if ".OpenProblems." not in name or decl_to_mods.get(name):
                continue
            if solution_decls is None:
                from .content_lean import _scan_hand_written

                root = lean_dir / "TopologyByExample" / "OpenProblems" / "Resolved"
                paths = tuple(sorted(".".join(p.relative_to(lean_dir).with_suffix("").parts)
                                     for p in root.rglob("*.lean")))
                solution_decls, _, _ = _scan_hand_written(lean_dir, paths, (lean_dir.resolve(), paths))
            modules = sorted(set(modules).union(solution_decls.get(name, ())))
        return modules

    transfers = []
    for th in content.theorems.values():
        if th.kind != "transfer" or th.status not in allowed_statuses or not th.operator:
            continue
        op = content.operators.get(th.operator)
        if op is None or not op.lean:
            continue
        proof_expr = _proof(th.lean or "instance", th.lean_proof)
        if th.axioms and th.lean_proof is None and th.lean != "instance":
            proof_expr += " " + " ".join(f"a{i}" for i in range(1, len(th.axioms) + 1))
        fwd_expr = None
        if th.forward_lean is not None:
            fwd_expr = _proof(th.forward_lean, None)
            if th.forward_lean != "instance":
                p = th.rule_property
                is_cls = bool(CLASS_EXPR_RE.match(content.properties[p].lean or "")) if p else False
                expl = [f"a{i}" for i in range(1, len(th.axioms) + 1)]
                if not is_cls:
                    expl += [f"h{i}" for i in range(1, op.arity + 1)]
                if expl:
                    fwd_expr = " ".join([fwd_expr, *expl])
        clauses = []
        for idx, cl in enumerate(th.clauses):
            cl_conds = th.clause_conditions(cl)
            cl_lean = fwd_expr if (idx == 0 and fwd_expr) else proof_expr
            clauses.append({
                "literals": transfer_literals(cl),
                "conditions": [[role or "result", cid] for role, cid in cl_conds],
                "lean": cl_lean,
            })
        # The SAT clauses include exchanged consequences and can absorb
        # asymmetric conditions into literals. Lean proves the original law.
        exchange = None
        if th.stated is not None:
            if not op.exchange:
                raise ValueError(f"Missing argument exchange for {th.id}")
            exchange = {
                "lean": op.exchange,
                "conditions": [[role or "result", cid] for role, cid in th.stated_conditions],
                "clauses": [{"literals": transfer_literals(cl)} for cl in th.stated_clauses],
            }
        transfers.append({
            "id": th.id,
            "name": th.name,
            "operator": th.operator,
            "axioms": list(th.axioms),
            "rule": th.rule,
            "rule_property": th.rule_property,
            "conditions": [[role or "result", cid] for role, cid in th.conditions],
            "clauses": clauses,
            **({"exchange": exchange} if exchange else {}),
            "lean": th.lean,
            "lean_proof": th.lean_proof,
            "lean_expr": proof_expr,
            "forward_lean_expr": fwd_expr,
            "lean_modules": transfer_modules(" ".join((proof_expr, fwd_expr or "", op.lean,
                                                        op.exchange if exchange else ""))),
        })

    characterisations = []
    for th in content.theorems.values():
        if th.kind != "characterisation" or th.status not in allowed_statuses:
            continue
        characterisations.append({
            "id": th.id,
            "name": th.name,
            "hypotheses": [[p, v] for p, v in th.hypotheses],
            "conditions": [cid for _, cid in th.conditions],
            "spaces": list(th.spaces),
            "lean": th.lean,
        })

    cardinal_bridges = []
    for pid, b in card_mod.BRIDGES.items():
        if pid not in content.properties:
            continue
        cardinal_bridges.append({
            "property": pid,
            "left": b.left,
            "op": "<=" if b.op == "≤" else b.op,
            "right": b.right,
            "lean": b.proof,
            "lean_modules": _mods_for(b.proof),
            "domain": b.domain or None,
        })

    cardinal_rules = []
    for r in card_mod.QUERY_RULES:
        if any(g.removeprefix("~") not in content.properties for g in r.required_properties):
            continue
        cardinal_rules.append({
            "left": r.left,
            "right": r.right,
            "lean": card_mod.NS + r.theorem,
            "lean_modules": _mods_for(card_mod.NS + r.theorem),
            "guards": list(r.required_properties),
            "needs": [[a, b] for a, b in r.needs],
        })

    rel_transfers = [
        tr
        for tr in RELATIONAL_TRANSFERS
        if tr["premise_prop"] in content.properties and tr["conclusion_prop"] in content.properties
    ]
    rel_transfers = _merge_discovered_relational_transfers(content, rel_transfers, decl_to_mods)

    # These compare two results on the same factors. An ordinary transfer
    # record has only one result, so keep the two-result laws separate.
    product_sum_comparisons = []
    for prop in ("delta-space", "gamma-space", "omega-hurewicz", "powerfully-lindelof"):
        th = content.theorems.get(f"{prop}-product-iff-sum")
        if (prop in prop_index and th and th.kind == "general" and th.status == "lean"
                and th.lean and not th.axioms and th.concerns.get("properties") == (prop,)):
            product_sum_comparisons.append({
                "id": th.id,
                "property": prop,
                "lean": th.lean,
                "lean_modules": _mods_for(th.lean),
            })

    operator_relations = _discover_operator_relations(content, decl_to_mods)
    universal_relations = _universal_relations(content)

    construction_cardinal_laws = []
    for law in card_mod.CONSTRUCTION_LAWS:
        if any(p not in content.properties for _, p, _ in law.guards):
            continue
        if law.operator != "power" and law.operator not in content.operators:
            continue
        construction_cardinal_laws.append({
            "id": law.id,
            "operator": law.operator,
            "left": law.left,
            "op": law.op,
            "right": law.right,
            "guards": [[role, prop, pos] for role, prop, pos in law.guards],
            "exp_gt_zero": law.exp_gt_zero,
            "same_args": law.same_args,
            "desc": law.desc,
            "lean_lines": list(law.lean_lines),
            "lean_module": law.lean_module,
        })

    relational_cardinal_laws = []
    for rlaw in card_mod.RELATIONAL_CARDINAL_LAWS:
        if any(p not in content.properties for _, p, _ in rlaw.guards):
            continue
        relational_cardinal_laws.append({
            "id": rlaw.id,
            "relation": rlaw.relation,
            "func": rlaw.func,
            "direction": rlaw.direction,
            "embed_quals": rlaw.embed_quals or {"closed": False, "open": False, "dense": False},
            "map_quals": rlaw.map_quals or {},
            "guards": [[role, prop, pos] for role, prop, pos in rlaw.guards],
            "desc": rlaw.desc,
            "lean": rlaw.lean,
            "lean_module": rlaw.lean_module,
        })

    concrete_rels = [
        cr
        for cr in CONCRETE_RELATIONS
        if cr["source"] in content.spaces and cr["target"] in content.spaces
    ]

    open_problems, problem_links = (
        _load_open_problems_for_kb(content) if include_open_problems else ([], [])
    )

    payload = {
        "version": KB_VERSION,
        "fingerprint": "",
        "properties": properties,
        "conditions": conditions,
        "axioms": axioms,
        "axiom_implications": axiom_implications,
        "consistency_regimes": consistency_regimes,
        "operators": operators,
        "families": families,
        "spaces": spaces,
        "implications": implications,
        "transfers": transfers,
        "characterisations": characterisations,
        "cardinal_bridges": cardinal_bridges,
        "cardinal_rules": cardinal_rules,
        "construction_cardinal_laws": construction_cardinal_laws,
        "relational_cardinal_laws": relational_cardinal_laws,
        "product_sum_comparisons": product_sum_comparisons,
        "operator_relations": operator_relations,
        "universal_relations": universal_relations,
        "relational_transfers": rel_transfers,
        "concrete_relations": concrete_rels,
        "open_problems": open_problems,
        "problem_links": problem_links,
    }
    if _return_json:
        if not kb_reference():
            try:
                from ._query import json_dumps_fingerprinted
            except ImportError:
                pass
            else:
                res = json_dumps_fingerprinted(payload, ensure_ascii=True, compact=True)
                if res is not None:
                    text, digest = res
                    payload["fingerprint"] = digest
                    return text
        # Single-pass reference JSON serialization: dump each top-level key once, hash the
        # joined object, then replace (or insert) `"fingerprint"` at its sorted key position.
        sorted_keys = sorted(payload)
        key_parts = [
            f'{json.dumps(k, ensure_ascii=True)}:{_json_text(payload[k], sort_keys=True, ensure_ascii=True)}'
            for k in sorted_keys
        ]
        raw_unfingerprinted = "{" + ",".join(key_parts) + "}"
        digest = hashlib.sha256(raw_unfingerprinted.encode("utf-8")).hexdigest()[:16]
        payload["fingerprint"] = digest
        fp_part = f'"fingerprint":{json.dumps(digest, ensure_ascii=True)}'
        if "fingerprint" in payload and "fingerprint" in sorted_keys:
            key_parts[sorted_keys.index("fingerprint")] = fp_part
        else:
            insert_at = sum(1 for k in sorted_keys if k < "fingerprint")
            key_parts.insert(insert_at, fp_part)
        return "{" + ",".join(key_parts) + "}"
    digest = _json_sha256(payload, sort_keys=True, ensure_ascii=True)[:16]
    payload["fingerprint"] = digest
    return payload


def _json_sha256(payload: Any, *, sort_keys: bool, ensure_ascii: bool) -> str:
    """SHA-256 hex digest of ``_json_text(payload, ...).encode('utf-8')`` without Python buffer copies."""
    if not kb_reference():
        try:
            from ._query import json_sha256
        except ImportError:
            pass
        else:
            digest = json_sha256(payload, sort_keys=sort_keys, ensure_ascii=ensure_ascii, compact=True)
            if digest is not None:
                return digest
    return hashlib.sha256(
        _json_text(payload, sort_keys=sort_keys, ensure_ascii=ensure_ascii).encode("utf-8")
    ).hexdigest()


def _json_text(payload: Any, *, sort_keys: bool, ensure_ascii: bool) -> str:
    """``json.dumps(payload, separators=(",", ":"), ...)``: the same text, written by the Rust
    kernel where it is there (it declines a value of a kind it does not write as ``json`` does)."""
    if not kb_reference():
        try:
            from ._query import json_dumps
        except ImportError:
            pass
        else:
            text = json_dumps(payload, sort_keys=sort_keys, ensure_ascii=ensure_ascii, compact=True)
            if text is not None:
                return text
    return json.dumps(payload, sort_keys=sort_keys, separators=(",", ":"), ensure_ascii=ensure_ascii)


def _kb_inputs_stat_key(*, lean_only: bool, include_open_problems: bool) -> str:
    """Fast stat-based fingerprint of KB source files for on-disk JSON caching."""
    prefix = f"v{KB_VERSION}:lean={int(lean_only)}:op={int(include_open_problems)}\n"
    # Cardinal laws and bridge statements can change without touching a
    # catalogue entry. They are part of the compiled knowledge base too.
    roots: list[Path] = [
        Path(__file__),
        Path(card_mod.__file__),
        Path(__file__).with_name("content_lean.py"),
        Path(__file__).with_name("lean_index.py"),
        Path(__file__).with_name("query_relations.py"),
        LEAN_DIR / "TopologyByExample",
        REPO_ROOT / "content",
    ]
    if include_open_problems:
        roots.extend([
            REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json",
            REPO_ROOT / "data" / "open-problems" / "solutions",
        ])
    try:
        from . import _query

        return _query.stat_fingerprint(prefix, [str(r) for r in roots])[:16]
    except Exception:
        pass
    h = hashlib.sha256()
    h.update(prefix.encode())
    for root in roots:
        if root.is_file():
            st = root.stat()
            h.update(f"{root.relative_to(REPO_ROOT)}:{st.st_mtime_ns}:{st.st_size}\n".encode())
        elif root.is_dir():
            entries = sorted(root.rglob("*"))
            for p in entries:
                if p.is_file():
                    st = p.stat()
                    h.update(f"{p.relative_to(REPO_ROOT)}:{st.st_mtime_ns}:{st.st_size}\n".encode())
    return h.hexdigest()[:16]


def compile_kb_json(
    content: Content | None = None,
    *,
    lean_only: bool = True,
    include_open_problems: bool = True,
    use_cache: bool = True,
    lean_dir: Path | None = LEAN_DIR,
) -> str:
    cache_path: Path | None = None
    if content is None and use_cache and lean_dir == LEAN_DIR:
        try:
            key = _kb_inputs_stat_key(
                lean_only=lean_only,
                include_open_problems=include_open_problems,
            )
            cache_dir = REPO_ROOT / "work" / "query_kb_cache"
            cache_path = cache_dir / f"kb_{int(lean_only)}_{int(include_open_problems)}_{key}.json"
            if cache_path.is_file():
                return cache_path.read_text(encoding="utf-8")
        except OSError:
            cache_path = None

    raw = compile_kb(
        content,
        lean_only=lean_only,
        include_open_problems=include_open_problems,
        lean_dir=lean_dir,
        _return_json=True,
    )
    if cache_path is not None:
        try:
            cache_path.parent.mkdir(parents=True, exist_ok=True)
            prefix = f"kb_{int(lean_only)}_{int(include_open_problems)}_"
            for old in cache_path.parent.glob(f"{prefix}*.json"):
                if old != cache_path:
                    old.unlink(missing_ok=True)
            tmp = cache_path.with_suffix(".json.tmp")
            tmp.write_text(raw, encoding="utf-8")
            tmp.replace(cache_path)
        except OSError:
            pass
    return raw


def write_kb(out_path: Path | str, *, lean_only: bool = True, include_open_problems: bool = True) -> Path:
    out = Path(out_path)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(
        compile_kb_json(lean_only=lean_only, include_open_problems=include_open_problems),
        encoding="utf-8",
    )
    return out
