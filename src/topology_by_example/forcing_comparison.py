"""Compare actual topological implications across registered forcing models.

Searches are relative to the known hypotheses, the propositional consequences
of the Lean-backed clauses and the profiles of named spaces. A missing proof
or an inapplicable theorem never counts as a counterexample.
"""

from __future__ import annotations

from collections import Counter
from contextlib import closing
from dataclasses import replace
from itertools import combinations
from typing import TYPE_CHECKING, Sequence

from .ambient_survey import row_values
from .construct import Refutations
from .content import Content, axiom_closure, space_requirements, space_row

if TYPE_CHECKING:
    from .forcing_discovery import ForcingModelSpec


def _profile(content: Content, model: ForcingModelSpec, targets, requirements):
    known = axiom_closure(content, [
        ("~" if value == "F" else "") + aid
        for aid, value in model.values.items() if value in ("T", "F") and aid in content.axioms
    ])
    if any("~" + aid in known for aid in known):
        raise ValueError(f"Model {model.number} has contradictory hypotheses")
    axioms = tuple(sorted(known))
    with closing(Refutations(content, axioms)) as ref:
        supported = {
            key: core for key, query in targets.items()
            if (core := ref.refute(query["forbidden"])) is not None
        }

    witnesses = {}
    conditional_spaces = []
    for sid, needed in requirements.items():
        # space_row automatically adds requirements. Check them first, including
        # those of every argument of an iterated construction.
        if not known.issuperset(needed):
            continue
        if needed:
            conditional_spaces.append(sid)
        values = row_values(space_row(content, sid, axioms))
        if values is None:
            raise ValueError(f"Contradictory profile for {sid} under Model {model.number}")
        for key, query in targets.items():
            if all(values.get(prop) == sign for prop, sign in query["forbidden"]):
                if key in supported:
                    raise ValueError(f"Model {model.number} both implies {key} and refutes it via {sid}")
                witnesses.setdefault(key, []).append(sid)

    return {
        "name": model.short_name,
        "model_id": model.id,
        "large_cardinal_assumption": model.large_cardinal_assumption,
        "axioms": axioms,
        "conditional_spaces": conditional_spaces,
        "supported": supported,
        "counterexamples": witnesses,
        "unknown": sorted(targets.keys() - supported.keys() - witnesses.keys()),
    }


def witness_cover(keys: Sequence[str], witnesses: dict[str, list[str]]) -> dict:
    """Upper and lower bounds on the number of named spaces needed.

    Start with laws having the fewest known witnesses. Greedily cover them,
    and independently pick laws whose lists of witnesses are pairwise disjoint.
    Equality certifies the minimum for these lists.
    """
    pending = sorted(keys, key=lambda k: (len(witnesses[k]), k))
    used, disjoint = set(), []
    for key in pending:
        if used.isdisjoint(witnesses[key]):
            disjoint.append(key)
            used.update(witnesses[key])
    total = Counter(s for k in pending for s in witnesses[k])
    cover = {}
    while pending:
        hits = Counter(s for k in pending for s in witnesses[k])
        space = min(witnesses[pending[0]], key=lambda s: (-hits[s], -total[s], s))
        cover[space] = [k for k in pending if space in witnesses[k]]
        pending = [k for k in pending if space not in witnesses[k]]
    return {"cover": cover, "disjoint": disjoint}


def compare(content: Content, models: Sequence[ForcingModelSpec]) -> dict:
    """Group by the forbidden assignment, so different proofs of one law count once."""
    # Keep the caller's caches intact when discarding the rows of each model.
    content = replace(content)
    groups = {}
    for theorem in content.theorems.values():
        if (theorem.kind == "implication" and theorem.status == "lean" and theorem.axioms
                and theorem.unconditional):
            groups.setdefault(theorem.forbidden(), []).append(theorem.id)
    targets = {
        min(ids): {"pages": sorted(ids), "forbidden": sorted(lits)}
        for lits, ids in groups.items()
    }
    requirements = {sid: space_requirements(content, sid) for sid in sorted(content.spaces)}
    profiles = {}
    for model in models:
        profiles[model.number] = _profile(content, model, targets, requirements)
        # Each context has its own derived profiles. Bound memory on a full run.
        content._rows.clear()

    pairs = []
    for left, right in combinations(profiles, 2):
        a, b = profiles[left], profiles[right]
        ab = sorted(a["supported"].keys() & b["counterexamples"].keys())
        ba = sorted(b["supported"].keys() & a["counterexamples"].keys())
        pairs.append({
            "left": left, "right": right, "disagreements": len(ab) + len(ba),
            "left_to_right": ab, "right_to_left": ba,
            "witnesses_on_left": witness_cover(ba, a["counterexamples"]),
            "witnesses_on_right": witness_cover(ab, b["counterexamples"]),
        })
    pairs.sort(key=lambda pair: -pair["disagreements"])
    return {"targets": targets, "models": profiles, "pairs": pairs}


def format_comparison(report: dict) -> str:
    """Show profiles and the most disagreements, or detail each split for one pair."""
    profiles, pairs = report["models"], report["pairs"]
    count = len(report["targets"])
    pages = sum(len(query["pages"]) for query in report["targets"].values())
    lines = [
        f"{count} distinct implications from {pages} conditional implication pages.",
        "Supported by clause inference / contradicted by named spaces / undecided here.",
        "These are search results. The JSON includes SAT cores and witness IDs.",
        "",
    ]
    for num, data in profiles.items():
        lc = " (large cardinal)" if data["large_cardinal_assumption"] else ""
        lines.append(
            f"{num:>2}  {len(data['supported']):>3} / {len(data['counterexamples']):>3} / "
            f"{len(data['unknown']):>3}   {data['name'].removesuffix('†')}{lc}"
        )
    if not pairs:
        return "\n".join(lines)
    lines.extend(["", "Largest recorded disagreements in this selection"])
    for pair in pairs:
        if pair["disagreements"] < pairs[0]["disagreements"]:
            break
        left, right = pair["left"], pair["right"]
        lines.append(f"  {left} vs {right}   {pair['disagreements']} "
                     f"({len(pair['left_to_right'])} + {len(pair['right_to_left'])})")
        if len(pairs) == 1:
            for side, other, field in ((left, right, "witnesses_on_right"), (right, left, "witnesses_on_left")):
                cover = pair[field]["cover"]
                if not cover:
                    continue
                lower = len(pair[field]["disjoint"])
                bounds = str(lower) if lower == len(cover) else f"{lower}–{len(cover)}"
                lines.append(f"\nAssignments excluded in {side} and realised in {other}")
                lines.append(f"Minimum number of recorded witnesses needed   {bounds}")
                for witness, keys in cover.items():
                    lines.append(f"  [{witness}]")
                    for key in keys:
                        assignment = report["targets"][key]["forbidden"]
                        literals = " ".join(("" if sign else "~") + prop for prop, sign in assignment)
                        lines.append(f"    {literals}")
    return "\n".join(lines)
