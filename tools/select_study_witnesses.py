"""Update selected study examples as data, after checking their signed rows."""

from __future__ import annotations

import argparse
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content, space_requirements, space_row
from topology_by_example.sparse_studies import (
    check_solution,
    selected_inventory,
    solution_id,
)


def with_named_alternatives(content, inventory, ambient=()):
    """Offer already-proved named spaces without changing the requested row set."""
    rows = {
        row["pattern"]: dict(row, verified_witnesses=list(row["verified_witnesses"]))
        for row in inventory["rows"]
    }
    for sid, space in sorted(content.spaces.items()):
        if not space.lean or space_requirements(content, sid):
            continue
        current = space_row(content, sid)
        if current.contradictions:
            continue
        if any(
            (d := current.derivations.get(p)) is None
            or d.status != "lean"
            or not d.value
            for p in ambient
        ):
            continue
        facts = [current.derivations.get(p) for p in inventory["properties"]]
        if any(d is None or d.status != "lean" for d in facts):
            continue
        pattern = "".join("1" if d.value else "0" for d in facts)
        if pattern in rows and sid not in rows[pattern]["verified_witnesses"]:
            rows[pattern]["verified_witnesses"].append(sid)
    return dict(inventory, rows=list(rows.values()))


def add_solution(content, study, inventory, problem_id, pattern):
    """Add a replayable existential source to the selected inventory."""
    recipe = f"solution({problem_id.lower()})"
    if solution_id(recipe) != problem_id:
        raise ValueError(f"invalid problem ID: {problem_id}")
    check_solution(content, problem_id, study.properties, pattern, study.ambient)
    for row in inventory["rows"]:
        if row["pattern"] == pattern:
            if recipe in row["verified_witnesses"]:
                return
            raise ValueError(f"{study.id}/{pattern} already has a selected witness")
    inventory["rows"].append({"pattern": pattern, "verified_witnesses": [recipe]})


def main():
    from topology_by_example.sparse_studies import (
        WITNESSES_FORMAT,
        write_witnesses_config,
        check_witness,
        solution_catalogue,
    )

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--add-solution", action="append", default=[], metavar="STUDY:TBE-OP-NNNN:BITS"
    )
    parser.add_argument("--reselect-witnesses", nargs="+", default=[], metavar="STUDY")
    parser.add_argument(
        "--share", nargs="+", default=[], metavar="STUDY",
        help="Fill missing patterns from unconditional names and other studies' recipes.",
    )
    args = parser.parse_args()
    if not (args.add_solution or args.reselect_witnesses or args.share):
        parser.error("specify at least one study or solution")
    content = load_content()
    inventories = {}

    def selected(sid):
        if sid not in inventories:
            inventories[sid] = selected_inventory(content.slices[sid].sparse.manifest)
        return inventories[sid]

    if args.share:
        from topology_by_example.profile_seeds import additional_witnesses
        studies = [content.slices[sid] for sid in args.share]
        for sid, additions in additional_witnesses(content, studies).items():
            print(f"{sid} +{len(additions)}")
            if additions:
                selected(sid)["rows"].extend(
                    {"pattern": pattern, "verified_witnesses": [recipe]}
                    for pattern, recipe in additions.items()
                )

    for raw in args.add_solution:
        sid, problem, pattern = raw.split(":")
        add_solution(content, content.slices[sid], selected(sid), problem, pattern)
    for sid in args.reselect_witnesses:
        inventories[sid] = with_named_alternatives(
            content, selected(sid), content.slices[sid].ambient
        )

    def cost(name):
        return name not in content.spaces, len(name), name

    for sid, inv in inventories.items():
        study = content.slices[sid]
        rows = [
            {
                "recipe": min(row["verified_witnesses"], key=cost),
                "pattern": row["pattern"],
            }
            for row in inv["rows"]
        ]
        catalogue = solution_catalogue(content, rows)
        for row in rows:
            if row["pattern"] not in study.sparse.manifest["candidate_patterns"]:
                parser.error(f"{row['pattern']} is outside the SAT projection")
            check_witness(content, study, row, catalogue=catalogue)
        if sid in args.share and sid not in args.reselect_witnesses:
            # Keep every previously selected witness and its original ordering.
            from topology_by_example.sparse_studies import load_witnesses_config

            originals = load_witnesses_config(study.sparse.path, study.properties)["witnesses"]
            patterns = {w["pattern"] for w in originals}
            rows = originals + [w for w in rows if w["pattern"] not in patterns]
        write_witnesses_config(
            study.sparse.path, {"format": WITNESSES_FORMAT, "witnesses": rows}
        )


if __name__ == "__main__":
    main()
