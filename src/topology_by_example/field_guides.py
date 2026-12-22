"""Generate compact, living conceptual field guides for LLMs and mathematicians.

Produces four concise, token-efficient Markdown summaries from canonical ``content/``
(and optionally the Lean index) into ``work/field-guides/`` (or any ``--out DIR``):

* ``operator-matrix.md``: every operator, Lean signature, and transfer rule summary.
* ``space-taxonomy.md``: conceptual grouping of all spaces/families, rare-property
  witness index, and conditional spaces by axiom.
* ``property-atlas.md``: all main & secondary properties with Lean expressions,
  cross-dialect IDs, prevalence counts, and definition-difference warnings.
* ``gaps-and-serendipity.md``: open problems, unknown cells, sharpness/redundancy
  highlights, and any novel theorems harvested from Lean.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
from typing import Any, Mapping, Sequence

from .yaml_load import safe_load_yaml

from . import REPO_ROOT
from .content import CONTENT_DIR, Content, STATUS_RANK, load_content
from .lean_index import DEFAULT_CACHE, LEAN_ROOT, ConceptRegistry, LeanIndex, harvest_implications
from .neighborhood import all_space_profiles
from .sharpness import analyze_sharpness

DEFAULT_OUT_DIR = REPO_ROOT / "work" / "field-guides"


def _fmt_role_clause(clause: Sequence[tuple[str, str, bool]]) -> str:
    return " ∨ ".join(f"{r}.{'' if v else '~'}{p}" for r, p, v in clause)


def render_operator_matrix(content: Content) -> str:
    """Render a compact cheat-sheet of all operators and their Lean transfer rules."""
    lines = [
        "# Operator Transfer Matrix",
        "",
        "Auto-generated from `content/operators/` and Lean-verified transfer theorems in `content/theorems/`.",
        "",
        "## Operators overview",
        "",
        "| Operator | Arity | Status | Recorded spaces | Lean template |",
        "| --- | ---: | --- | ---: | --- |",
    ]

    recorded_by_op: Counter[str] = Counter()
    for sp in content.spaces.values():
        if sp.operator:
            recorded_by_op[sp.operator] += 1

    for oid, op in sorted(content.operators.items()):
        st = "stub" if op.stub else "active"
        lean_s = f"`{op.lean}`" if op.lean else "—"
        lines.append(f"| `{oid}` ({op.name}) | {op.arity} | {st} | {recorded_by_op[oid]} | {lean_s} |")

    lines.append("")
    lines.append("## Transfer rules by operator")
    lines.append("")

    transfers_by_op: dict[str, list[Any]] = defaultdict(list)
    for thm in sorted(content.theorems.values(), key=lambda t: t.id):
        if thm.kind == "transfer" and thm.status == "lean" and thm.operator:
            transfers_by_op[thm.operator].append(thm)

    for oid, op in sorted(content.operators.items()):
        thms = transfers_by_op.get(oid, [])
        lines.append(f"### `{oid}` — {op.name} (arity {op.arity}, {len(thms)} Lean transfer theorem(s))")
        if not thms:
            lines.append("_No Lean transfer theorems recorded._\n")
            continue

        iff_all: list[str] = []
        all_implies: list[str] = []
        created: list[str] = []
        destroyed: list[str] = []
        other: list[str] = []

        for t in thms:
            cond_s = ""
            if t.conditions:
                cond_s = " [" + ", ".join(f"{r or 'X'}:{c}" for r, c in t.conditions) + "]"
            ax_s = f" (under {', '.join(t.axioms)})" if t.axioms else ""
            if t.rule == "iff-all" and t.rule_property:
                iff_all.append(f"`{t.rule_property}`{cond_s}{ax_s}")
            elif t.rule == "all-implies" and t.rule_property:
                all_implies.append(f"`{t.rule_property}`{cond_s}{ax_s}")
            elif len(t.clauses) == 1 and len(t.clauses[0]) == 1 and t.clauses[0][0][0] == "result":
                _, prop, val = t.clauses[0][0]
                if val:
                    created.append(f"`{prop}`{cond_s}{ax_s}")
                else:
                    destroyed.append(f"`~{prop}`{cond_s}{ax_s}")
            else:
                cl_s = "; ".join(_fmt_role_clause(cl) for cl in t.clauses)
                other.append(f"`{t.id}`: {cl_s}{cond_s}{ax_s}")

        if iff_all:
            lines.append(f"- **iff-all (preserved & reflected):** {', '.join(iff_all)}")
        if all_implies:
            lines.append(f"- **all-implies (preserved):** {', '.join(all_implies)}")
        if created:
            lines.append(f"- **always creates:** {', '.join(created)}")
        if destroyed:
            lines.append(f"- **always destroys:** {', '.join(destroyed)}")
        if other:
            lines.append(f"- **other rules ({len(other)}):**")
            for item in other[:25]:
                lines.append(f"  - {item}")
            if len(other) > 25:
                lines.append(f"  - _(... {len(other) - 25} more)_")
        lines.append("")

    return "\n".join(lines).rstrip() + "\n"


def render_space_taxonomy(
    content: Content,
    profiles: Mapping[str, Mapping[str, bool]] | None = None,
) -> str:
    """Render a conceptual space taxonomy, rare-property index, and conditional spaces list."""
    if profiles is None:
        profiles = all_space_profiles(content, min_status="lean")

    groups_path = content.root / "space-groups.yaml"
    groups = safe_load_yaml(groups_path.read_text(encoding="utf-8")) if groups_path.is_file() else []

    lines = [
        "# Space Taxonomy & Rare-Property Index",
        "",
        f"Total canonical spaces: **{len(content.spaces)}** "
        f"(parameterised families: **{len(content.families)}**, "
        f"ZFC spaces: **{sum(1 for s in content.spaces.values() if not s.requires)}**, "
        f"conditional spaces: **{sum(1 for s in content.spaces.values() if s.requires)}**).",
        "",
        "## Conceptual groups (`content/space-groups.yaml`)",
        "",
    ]

    grouped_ids: set[str] = set()
    family_members: dict[str, list[str]] = defaultdict(list)
    for sid, sp in sorted(content.spaces.items()):
        if sp.family:
            family_members[sp.family].append(sid)

    for g in groups or []:
        if not isinstance(g, dict):
            continue
        entries = list(g.get("spaces") or ())
        resolved: list[str] = []
        for entry in entries:
            if entry in content.families:
                members = sorted(family_members.get(entry, ()))
                grouped_ids.update(members)
                resolved.append(f"*{entry}* ({len(members)} members)")
            elif entry in content.spaces:
                grouped_ids.add(entry)
                resolved.append(f"`{entry}`")
        lines.append(f"- **{g.get('name', g.get('id'))}** ({len(entries)}): {', '.join(resolved)}")

    ungrouped = sorted(sid for sid in content.spaces if sid not in grouped_ids)
    if ungrouped:
        lines.append(f"- **Other / ungrouped** ({len(ungrouped)}): {', '.join(f'`{s}`' for s in ungrouped)}")

    # Conditional spaces grouped by axiom
    cond_by_ax: dict[tuple[str, ...], list[str]] = defaultdict(list)
    for sid, sp in sorted(content.spaces.items()):
        if sp.requires:
            cond_by_ax[tuple(sorted(sp.requires))].append(sid)

    if cond_by_ax:
        lines.append("")
        lines.append("## Conditional spaces (beyond ZFC)")
        lines.append("")
        for axs, sids in sorted(cond_by_ax.items()):
            lines.append(f"- **{', '.join(axs)}** ({len(sids)}): {', '.join(f'`{s}`' for s in sids)}")

    # Rare positive properties (witnessed by 1..15 ZFC spaces)
    lines.append("")
    lines.append("## Rare-property witness index (positive main properties with ≤ 18 ZFC witnesses)")
    lines.append("")
    witnesses_by_prop: dict[str, list[str]] = defaultdict(list)
    for sid, prof in sorted(profiles.items()):
        for pid, val in prof.items():
            if val is True and pid in content.properties and content.properties[pid].main:
                witnesses_by_prop[pid].append(sid)

    rare_items = [
        (len(sids), pid, sids)
        for pid, sids in witnesses_by_prop.items()
        if 1 <= len(sids) <= 18
    ]
    rare_items.sort(key=lambda x: (x[0], x[1]))
    for count, pid, sids in rare_items:
        shown = ", ".join(f"`{s}`" for s in sids[:10])
        more = f" (+{count - 10} more)" if count > 10 else ""
        lines.append(f"- **`{pid}`** ({count}): {shown}{more}")

    return "\n".join(lines).rstrip() + "\n"


def render_property_atlas(
    content: Content,
    *,
    registry: ConceptRegistry | None = None,
    profiles: Mapping[str, Mapping[str, bool]] | None = None,
) -> str:
    """Render a compact cross-dialect atlas of all main and secondary properties."""
    if registry is None:
        registry = ConceptRegistry.load(content=content)
    if profiles is None:
        profiles = all_space_profiles(content, min_status="lean")

    t_counts: Counter[str] = Counter()
    f_counts: Counter[str] = Counter()
    for prof in profiles.values():
        for pid, val in prof.items():
            if val is True:
                t_counts[pid] += 1
            elif val is False:
                f_counts[pid] += 1

    hub_counts: Counter[str] = Counter()
    for thm in content.theorems.values():
        if thm.kind == "implication" and thm.status == "lean":
            for pid in thm.properties():
                hub_counts[pid] += 1

    total_zfc = len(profiles)

    lines = [
        "# Property Atlas & Dialect Warnings",
        "",
        f"Main properties: **{sum(1 for p in content.properties.values() if p.main)}**; "
        f"secondary properties: **{sum(1 for p in content.properties.values() if not p.main)}**; "
        f"ZFC space baseline: **{total_zfc}**.",
        "",
        "## Main properties",
        "",
        "| ID | Lean expression | π-Base | T / F / ? | Impls | Dialect / bundling notes |",
        "| --- | --- | --- | --- | ---: | --- |",
    ]

    for pid, prop in sorted(content.properties.items()):
        if not prop.main:
            continue
        ce = registry.by_id.get(pid)
        pb = (("~ " if ce.pibase_negated else "") + ce.pibase_id) if (ce and ce.pibase_id) else "—"
        t, f = t_counts[pid], f_counts[pid]
        u = max(total_zfc - t - f, 0)
        warns = "; ".join(ce.warnings[:2]) if (ce and ce.warnings) else ""
        if len(warns) > 90:
            warns = warns[:87] + "..."
        lean_s = f"`{prop.lean}`" if prop.lean else "—"
        lines.append(f"| `{pid}` | {lean_s} | {pb} | {t}/{f}/{u} | {hub_counts[pid]} | {warns} |")

    lines.append("")
    lines.append("## Secondary (intermediate) properties")
    lines.append("")
    lines.append("| ID | Lean expression | T / F | Impls |")
    lines.append("| --- | --- | --- | ---: |")
    for pid, prop in sorted(content.properties.items()):
        if prop.main:
            continue
        lean_s = f"`{prop.lean}`" if prop.lean else "—"
        lines.append(f"| `{pid}` | {lean_s} | {t_counts[pid]}/{f_counts[pid]} | {hub_counts[pid]} |")

    lines.append("")
    lines.append("## Top implication hubs")
    lines.append("")
    for pid, cnt in hub_counts.most_common(15):
        lines.append(f"- `{pid}`: appears in **{cnt}** Lean implication theorems")

    return "\n".join(lines).rstrip() + "\n"


def render_gaps_and_serendipity(
    content: Content,
    *,
    profiles: Mapping[str, Mapping[str, bool]] | None = None,
    lean_index: LeanIndex | None = None,
) -> str:
    """Render a concise digest of open problems, unknown cells, sharpness leads, and harvested theorems."""
    if profiles is None:
        profiles = all_space_profiles(content, min_status="lean")

    sharp = analyze_sharpness(content, min_hypotheses=2)

    lines = [
        "# Open Problems, Gaps & Serendipity Leads",
        "",
        "## Recorded problems (`content/problems/`)",
        "",
    ]
    if not content.open_problems:
        lines.append("_None._")
    else:
        for pid, prob in sorted(content.open_problems.items()):
            lines.append(f"- `{pid}` (**{prob.status}**, origin: {prob.origin}) — {prob.name}")

    # Unknown main cells by property
    main_props = [pid for pid, p in sorted(content.properties.items()) if p.main]
    unk_by_prop: Counter[str] = Counter()
    unk_by_space: Counter[str] = Counter()
    for sid, prof in profiles.items():
        for pid in main_props:
            if pid not in prof:
                unk_by_prop[pid] += 1
                unk_by_space[sid] += 1

    lines.append("")
    lines.append(f"## Unknown main ZFC cells ({sum(unk_by_prop.values())} total)")
    lines.append("")
    if unk_by_prop:
        lines.append("- **By property (top 15):** " + ", ".join(
            f"`{p}` ({c})" for p, c in unk_by_prop.most_common(15)
        ))
        lines.append("- **By space (top 15):** " + ", ".join(
            f"`{s}` ({c})" for s, c in unk_by_space.most_common(15)
        ))
    else:
        lines.append("_All main ZFC cells resolved!_")

    # Sharpness summary
    sc = sharp["counts"]
    lines.append("")
    lines.append("## Theorem sharpness & redundancy highlights")
    lines.append("")
    lines.append(
        f"Checked **{sharp['theorems_checked']}** multi-hypothesis implications "
        f"(**{sharp['hypotheses_checked']}** hypotheses): "
        f"**{sc['sharp']}** sharp, **{sc['redundant']}** provably redundant, "
        f"**{sc['candidate_sharpening']}** candidate sharpenings."
    )
    if sharp["redundant"]:
        lines.append("")
        lines.append("### Provably redundant hypotheses")
        for item in sharp["redundant"][:15]:
            lines.append(
                f"- `{item['theorem_id']}`: drop `{item['dropped_hypothesis']}` → `{item['weakened_statement']}`"
            )
    if sharp["candidate_sharpenings"]:
        lines.append("")
        lines.append("### Candidate sharpenings (no canonical counterexample yet)")
        for item in sharp["candidate_sharpenings"][:15]:
            lines.append(
                f"- `{item['theorem_id']}`: drop `{item['dropped_hypothesis']}` → `{item['weakened_statement']}`"
            )

    if lean_index is not None:
        harvested = harvest_implications(lean_index, content=content, only_novel=True)
        lines.append("")
        lines.append(f"## Novel Lean-proved implications not yet in `content/theorems/` ({len(harvested)})")
        lines.append("")
        if not harvested:
            lines.append("_None._")
        else:
            for h in harvested[:20]:
                lines.append(f"- `{h.clause_str()}` ← `{h.decl_name}` (`{h.path}:{h.line}`)")

    return "\n".join(lines).rstrip() + "\n"


def generate_all_guides(
    content: Content,
    out_dir: Path = DEFAULT_OUT_DIR,
    *,
    lean_index: LeanIndex | None = None,
) -> dict[str, Path]:
    """Generate all four conceptual field guides into ``out_dir``."""
    out_dir.mkdir(parents=True, exist_ok=True)
    profiles = all_space_profiles(content, min_status="lean")
    registry = ConceptRegistry.load(content=content)

    files = {
        "operator-matrix.md": render_operator_matrix(content),
        "space-taxonomy.md": render_space_taxonomy(content, profiles=profiles),
        "property-atlas.md": render_property_atlas(content, registry=registry, profiles=profiles),
        "gaps-and-serendipity.md": render_gaps_and_serendipity(
            content, profiles=profiles, lean_index=lean_index
        ),
    }
    written: dict[str, Path] = {}
    for name, body in files.items():
        path = out_dir / name
        path.write_text(body, encoding="utf-8")
        written[name] = path
    return written


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.field_guides",
        description="Generate compact conceptual field guides from canonical content and Lean index.",
    )
    parser.add_argument("--content-dir", type=Path, default=CONTENT_DIR)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT_DIR)
    parser.add_argument("--cache", type=Path, default=DEFAULT_CACHE)
    parser.add_argument("--lean-root", type=Path, default=LEAN_ROOT)
    parser.add_argument("--no-lean", action="store_true", help="Skip Lean-index harvesting section")
    parser.add_argument("--format", choices=("text", "json"), default="text")

    args = parser.parse_args(argv)
    content = load_content(args.content_dir)
    lean_idx = None if args.no_lean else LeanIndex.build(
        lean_root=args.lean_root, cache_path=args.cache
    )
    written = generate_all_guides(content, out_dir=args.out, lean_index=lean_idx)
    if args.format == "json":
        print(json.dumps({k: str(v) for k, v in written.items()}, indent=2))
    else:
        print(f"Generated {len(written)} conceptual field guides in {args.out}:")
        for name, path in written.items():
            size_kb = path.stat().st_size / 1024
            print(f"  - {name} ({size_kb:.1f} KiB) -> {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
