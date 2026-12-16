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
from pathlib import Path
from typing import Any

from . import REPO_ROOT
from . import cardinals as card_mod
from .content import (
    CONTENT_DIR,
    CONSISTENCY_NOTE,
    NEGATION_CONSISTENCY_NOTE,
    Content,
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

KB_VERSION = 1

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


def _member_inherited_proof(content: Content, sid: str, fv) -> str | None:
    """Build a self-contained Lean tactic/term proving an inherited family value at a member's witness."""
    sp = content.spaces[sid]
    if not sp.family or sp.family not in content.families:
        return None
    fam = content.families[sp.family]
    if not fam.lean or not sp.witness:
        return None
    closure = condition_closure(fam, sp.hypothesis)
    lines: list[str] = []
    # Bind member's witness conditions
    for cid in sp.hypothesis:
        cond_expr = substitute(fam.conditions[cid].lean, sp.witness)
        wproof = sp.witness_proofs.get(cid, "inferInstance")
        cname = _cond_name(cid)
        if FAMILY_CLASS_RE.match(fam.conditions[cid].lean):
            lines.append(f"have {cname} : {cond_expr} := {wproof}")
            lines.append(f"let := {cname}")
        else:
            lines.append(f"have {cname} : {cond_expr} := {wproof}")

    need: list[str] = []

    def add(x: str) -> None:
        if x in need or closure.get(x) is None:
            return
        add(closure[x])
        need.append(x)

    for x in fv.when:
        add(x)

    for x in need:
        parent = fam.conditions[closure[x]]
        cond_expr = substitute(fam.conditions[x].lean, sp.witness)
        imp_p = substitute(parent.implies_proof or "inferInstance", sp.witness)
        cname = _cond_name(x)
        lines.append(f"have {cname} : {cond_expr} := {imp_p}")
        if FAMILY_CLASS_RE.match(fam.conditions[x].lean):
            lines.append(f"let := {cname}")

    body_proof = substitute(_family_value_proof(fam, fv), sp.witness)
    if not lines:
        return body_proof
    joined = "; ".join(lines)
    return f"(by {joined}; exact {body_proof})"


def _extract_catalogue_profiles(
    content: Content,
    meta_by_id: dict[str, dict[str, Any]],
    seen_ids: set[str],
) -> list[dict[str, Any]]:
    """Statically extract single-space existence/universal and ground-cell profiles from catalogue.json."""
    sol_dir = REPO_ROOT / "data" / "open-problems" / "solutions"
    resolved_ids: set[str] = set()
    if sol_dir.exists():
        for p in sol_dir.glob("*.yaml"):
            # Only count full resolutions as resolved; half-solved remain open.
            try:
                txt = p.read_text(encoding="utf-8")
                if "side: consistent" in txt and "awards:" not in txt:
                    continue
                resolved_ids.add(p.stem)
            except Exception:
                resolved_ids.add(p.stem)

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

    def parse_atom(raw: str, var: str) -> list[tuple[str, bool]] | None:
        s = raw.strip("() ")
        sx = re.sub(rf"\b{re.escape(var)}\b", "X", s)
        # Check exact match FIRST (important for properties like `dispersion-free` whose Lean is `¬ HasDispersionPoint X`!).
        if sx in lean_to_lits:
            return lean_to_lits[sx]
        if sx.startswith("¬"):
            inner = sx[1:].strip("() ")
            if inner in lean_to_lits and len(lean_to_lits[inner]) == 1:
                p, v = lean_to_lits[inner][0]
                return [(p, not v)]
        return None

    file_cache: dict[str, list[str]] = {}
    extracted: list[dict[str, Any]] = []

    for qid, meta in sorted(meta_by_id.items()):
        if qid in seen_ids:
            continue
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
        m_body = re.search(r":=\s*(.*)", "\n".join(out_lines), re.S)
        if not m_body:
            continue
        b = " ".join(m_body.group(1).split())
        if qid in resolved_ids:
            continue
        resolved = None

        # 1. Single-space existential: `∃ (X : Type) (_ : TopologicalSpace X), P1 ∧ P2 ∧ ...`
        m_ex = re.match(
            r"^∃\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*\(_\s*:\s*TopologicalSpace\s+\1\)\s*,\s*(.*)$",
            b,
        )
        if m_ex:
            var, rest = m_ex.group(1), m_ex.group(2)
            if not any(tok in rest for tok in ("∀", "∃", "∨", "→")):
                lits: list[tuple[str, bool]] = []
                ok = True
                for part in rest.split("∧"):
                    parsed = parse_atom(part, var)
                    if parsed is None:
                        ok = False
                        break
                    lits.extend(parsed)
                if ok and lits:
                    seen_ids.add(qid)
                    extracted.append({
                        "id": qid,
                        "title": meta.get("title", qid),
                        "kind": "existence",
                        "facts": [[p, v] for p, v in lits],
                        "carrier": None,
                        "counterexample": False,
                        "necessary_only": False,
                        "resolved": resolved,
                        "domain": meta.get("domain", ""),
                        "tier": meta.get("tier", ""),
                    })
                    continue

        # 2. Single-space universal: `∀ (X : Type) [TopologicalSpace X] ..., H1 → ... → (C1 ∨ C2)`
        m_all = re.match(
            r"^∀\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*[\[\(](?:_\s*:\s*)?TopologicalSpace\s+\1[\]\)]\s*((?:\[[^\]]+\]\s*)*),\s*(.*)$",
            b,
        )
        if m_all:
            var, inst_binders, rest = m_all.group(1), m_all.group(2), m_all.group(3)
            if not any(tok in rest for tok in ("∀", "∃")):
                arrows = [seg.strip() for seg in rest.split("→")]
                if len(arrows) >= 2:
                    ce_lits: list[tuple[str, bool]] = []
                    ok = True
                    for ib in re.findall(r"\[([^\]]+)\]", inst_binders):
                        parsed = parse_atom(ib, var)
                        if parsed is None:
                            ok = False
                            break
                        ce_lits.extend(parsed)
                    if ok:
                        for seg in arrows[:-1]:
                            if "∨" in seg:
                                ok = False
                                break
                            for sub in seg.split("∧"):
                                parsed = parse_atom(sub, var)
                                if parsed is None:
                                    ok = False
                                    break
                                ce_lits.extend(parsed)
                            if not ok:
                                break
                    if ok:
                        # Conclusion may be a disjunction `C1 ∨ C2`: counterexample needs `¬C1 ∧ ¬C2`.
                        for disj in arrows[-1].split("∨"):
                            parsed = parse_atom(disj, var)
                            if parsed is None or len(parsed) != 1:
                                ok = False
                                break
                            p, v = parsed[0]
                            ce_lits.append((p, not v))
                    if ok and ce_lits:
                        seen_ids.add(qid)
                        extracted.append({
                            "id": qid,
                            "title": meta.get("title", qid),
                            "kind": "existence",
                            "facts": [[p, v] for p, v in ce_lits],
                            "carrier": None,
                            "counterexample": True,
                            "necessary_only": False,
                            "resolved": resolved,
                            "domain": meta.get("domain", ""),
                            "tier": meta.get("tier", ""),
                        })
                        continue

        # 3. Ground cell: `[¬] PropHead SpaceType`
        if not b.startswith(("∀", "∃", "let")):
            neg = False
            s = b.strip("() ")
            if s.startswith("¬"):
                neg = True
                s = s[1:].strip("() ")
            parts = s.split(None, 1)
            if len(parts) == 2:
                phead, sexp = parts[0], parts[1].strip("() ")
                prop_id = head_to_prop.get(phead)
                space_id = space_by_lean.get(sexp)
                if prop_id and space_id:
                    seen_ids.add(qid)
                    extracted.append({
                        "id": qid,
                        "title": meta.get("title", qid),
                        "kind": "cell",
                        "facts": [[prop_id, not neg]],
                        "carrier": space_id,
                        "counterexample": False,
                        "necessary_only": False,
                        "resolved": resolved,
                        "domain": meta.get("domain", ""),
                        "tier": meta.get("tier", ""),
                    })

    return extracted


def _load_checked_links_from_lean() -> list[dict[str, Any]]:
    links_path = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Links.lean"
    if not links_path.exists():
        return []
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
    return out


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
    meta_by_id: dict[str, dict[str, Any]] = {}
    if catalogue_path.exists():
        try:
            cat = json.loads(catalogue_path.read_text(encoding="utf-8"))
            for item in cat.get("problems", ()):
                meta_by_id[item["id"]] = item
        except Exception:
            pass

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


def _make_mod_resolver():
    decl_to_mods, _core_inst, _mod_imports, space_ext = _hand_written_index(LEAN_DIR)

    def resolve(text: str, extra: tuple[str, ...] = ()) -> list[str]:
        selected: set[str] = {m for m in extra if m}
        if text:
            for ref in _TBE_REF_RE.findall(text):
                parts = ref.split(".")
                for k in range(len(parts), 1, -1):
                    pref = ".".join(parts[:k])
                    if pref in decl_to_mods:
                        selected.update(decl_to_mods[pref])
                        break
            for ref in _DOTTED_REF_RE.findall(text):
                if ref in decl_to_mods:
                    selected.update(decl_to_mods[ref])
        for mod in list(selected):
            if mod in space_ext:
                selected.update(space_ext[mod])
        return sorted(selected)

    return resolve


def compile_kb(
    content: Content | None = None,
    *,
    lean_only: bool = True,
    include_open_problems: bool = True,
) -> dict[str, Any]:
    """Compile `content/` into a JSON-serializable Knowledge Base dictionary."""
    if content is None:
        content = load_content(CONTENT_DIR)

    _mods_for = _make_mod_resolver()
    allowed_statuses = {"lean"} if lean_only else {"lean", "proved", "claimed"}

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
            "implied_by": [[prop, val] for prop, val in c.implied_by],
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
        sp_lean_text_parts = [sp.lean.get("type", "") if sp.lean else ""]

        if row is not None:
            for pid, deriv in row.derivations.items():
                if deriv.status in allowed_statuses and isinstance(deriv.value, bool):
                    pi = prop_index.get(pid)
                    if pi is not None:
                        (pos_props if deriv.value else neg_props).append(pi)

        # 1. Direct space value files (always have exact verified Lean proof terms!)
        for pid, val_rec in sp.values.items():
            if val_rec.bool_value is not None and val_rec.status in allowed_statuses:
                expr = _proof(val_rec.lean or "instance", val_rec.lean_proof)
                sp_lean_text_parts.append(expr)
                direct_prop_set.add(pid)
                facts.append({
                    "property": pid,
                    "value": val_rec.bool_value,
                    "lean": val_rec.lean,
                    "lean_proof": val_rec.lean_proof,
                    "lean_expr": expr,
                    "lean_modules": _mods_for(expr, (sp.lean.get("module", "") if sp.lean else "",)),
                    "direct": True,
                    "from_family": None,
                })

        # 2. Inherited family values for family members (compiled with member witness proofs!)
        if sp.family and sp.family in content.families:
            fam = content.families[sp.family]
            fam_mod = fam.lean.get("module", "") if fam.lean else ""
            for fv in applicable_family_values(content, sid):
                if fv.status not in allowed_statuses or not fv.property or fv.property in direct_prop_set:
                    continue
                inh_expr = _member_inherited_proof(content, sid, fv)
                if inh_expr:
                    sp_lean_text_parts.append(inh_expr)
                    direct_prop_set.add(fv.property)
                    facts.append({
                        "property": fv.property,
                        "value": bool(fv.value),
                        "lean": fv.lean,
                        "lean_proof": fv.lean_proof,
                        "lean_expr": inh_expr,
                        "lean_modules": _mods_for(
                            inh_expr,
                            (fam_mod, sp.lean.get("module", "") if sp.lean else ""),
                        ),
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
                sp_lean_text_parts.append(cexpr)
                sp_conds.append({
                    "condition": cid,
                    "lean": sc.lean,
                    "lean_proof": sc.lean_proof,
                    "lean_expr": cexpr,
                })
        # Also include inherited family side conditions (e.g. `nonempty`)!
        if sp.family and sp.family in content.families:
            existing_cids = {c["condition"] for c in sp_conds}
            for fv in applicable_family_values(content, sid):
                if fv.status in allowed_statuses and fv.condition and fv.value and fv.condition not in existing_cids:
                    inh_expr = _member_inherited_proof(content, sid, fv)
                    if inh_expr:
                        sp_lean_text_parts.append(inh_expr)
                        sp_conds.append({
                            "condition": fv.condition,
                            "lean": fv.lean,
                            "lean_proof": fv.lean_proof,
                            "lean_expr": inh_expr,
                        })

        sp_cards = [
            {"left": a, "op": "<=" if op == "≤" else op, "right": b, "lean": decl}
            for (a, op, b, decl) in cardinal_computations.get(sid, ())
        ]

        lean_ty = sp.lean.get("type") if sp.lean else None
        extra_mod = (sp.lean.get("module", ""),) if (sp.lean and sp.lean.get("module")) else ()
        if sp.family and sp.family in content.families and content.families[sp.family].lean:
            fm = content.families[sp.family].lean.get("module")
            if fm:
                extra_mod = (*extra_mod, fm)
        sp_modules = _mods_for(" ".join(sp_lean_text_parts), extra_mod)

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
            "lean_module": sp.lean.get("module") if sp.lean else None,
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
                "literals": [
                    {"role": role, "property": prop, "positive": pos}
                    for role, prop, pos in cl
                ],
                "conditions": [[role or "result", cid] for role, cid in cl_conds],
                "lean": cl_lean,
            })
        transfers.append({
            "id": th.id,
            "name": th.name,
            "operator": th.operator,
            "axioms": list(th.axioms),
            "rule": th.rule,
            "rule_property": th.rule_property,
            "conditions": [[role or "result", cid] for role, cid in th.conditions],
            "clauses": clauses,
            "lean": th.lean,
            "lean_proof": th.lean_proof,
            "lean_expr": proof_expr,
            "forward_lean_expr": fwd_expr,
            "lean_modules": _mods_for(proof_expr + " " + (fwd_expr or "") + " " + op.lean),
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
            "domain": b.domain or None,
        })

    cardinal_rules = []
    for r in card_mod.RULES:
        if any(g not in content.properties for g in r.guards):
            continue
        cardinal_rules.append({
            "left": r.left,
            "right": r.right,
            "lean": card_mod.NS + r.theorem,
            "guards": list(r.guards),
            "needs": [[a, b] for a, b in r.needs],
        })

    rel_transfers = [
        tr
        for tr in RELATIONAL_TRANSFERS
        if tr["premise_prop"] in content.properties and tr["conclusion_prop"] in content.properties
    ]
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
        "relational_transfers": rel_transfers,
        "concrete_relations": concrete_rels,
        "open_problems": open_problems,
        "problem_links": problem_links,
    }
    digest = hashlib.sha256(
        json.dumps(payload, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()[:16]
    payload["fingerprint"] = digest
    return payload


def compile_kb_json(
    content: Content | None = None,
    *,
    lean_only: bool = True,
    include_open_problems: bool = True,
) -> str:
    return json.dumps(
        compile_kb(
            content,
            lean_only=lean_only,
            include_open_problems=include_open_problems,
        ),
        separators=(",", ":"),
        ensure_ascii=False,
    )


def write_kb(out_path: Path | str, *, lean_only: bool = True, include_open_problems: bool = True) -> Path:
    out = Path(out_path)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(
        compile_kb_json(lean_only=lean_only, include_open_problems=include_open_problems),
        encoding="utf-8",
    )
    return out
