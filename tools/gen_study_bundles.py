"""Regenerate installed sparse studies and their shared topology theory.

Uses the selected recipes in each manifest; never performs a new witness search.
Pass --output-root work/... to prepare a complete generated delta without changing
the current build inputs. --check verifies bytes without claiming Lean verification.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from study_certificate import render_shared_theory
from study_certificate_bundle import generate, write_bundle, check_bundle
from topology_by_example.content import load_content, space_requirements, space_row
from topology_by_example.sparse_studies import (
    WITNESSES_FORMAT,
    check_solution,
    ensure_sparse_manifests,
    selected_inventory,
    solution_id,
    write_witnesses_config,
)

SHARED_THEORY = "TopologyByExample.Generated.StudyTheory"


def with_named_alternatives(content, inventory, ambient=()):
    """Offer already-proved named spaces without changing the requested row set."""
    rows = {row["pattern"]: dict(row, verified_witnesses=list(row["verified_witnesses"]))
            for row in inventory["rows"]}
    for sid, space in sorted(content.spaces.items()):
        if not space.lean or space_requirements(content, sid):
            continue
        current = space_row(content, sid)
        if current.contradictions:
            continue
        if any((d := current.derivations.get(p)) is None or d.status != "lean" or not d.value
               for p in ambient):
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
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--library-only", action="store_true",
                        help="materialise only the ignored shared recipe proof library")
    parser.add_argument("--manifests-only", action="store_true",
                        help="regenerate gitignored content/certificates/*/manifest.json files only")
    parser.add_argument("--output-root", type=Path, default=ROOT)
    parser.add_argument("--reselect-witnesses", nargs="+", metavar="STUDY", default=[],
                        help="compare recipes with proved named spaces in the specified studies")
    parser.add_argument("--refresh-imports", action="store_true",
                        help="recompute import plans after changing import discovery")
    parser.add_argument("--add-solution", action="append", metavar="STUDY:TBE-OP-NNNN:BITS", default=[],
                        help="select an existing existential solution for an uncovered study pattern")
    args = parser.parse_args()
    from recipe_data import compile_catalogue
    from recipe_library import emit_library
    directory = args.output_root / "lean/TopologyByExample/Generated/Recipes"
    content = load_content(study_manifests=not args.library_only)
    if args.library_only:
        if args.check or args.manifests_only or args.add_solution or args.reselect_witnesses:
            parser.error("--library-only cannot modify selections or check installed bundles")
        atoms, seeds, banks, _ = compile_catalogue(content)
        emit_library(directory, content, atoms, seeds, banks)
        return
    if args.manifests_only:
        updated = ensure_sparse_manifests(content, force=True)
        for sid in updated:
            print(f"Generated manifest {sid}", flush=True)
        return
    additions = {}
    for item in args.add_solution:
        if item.count(":") != 2:
            parser.error("expected STUDY:TBE-OP-NNNN:BITS")
        sid, problem_id, bits = item.split(":")
        if sid not in content.slices or not content.slices[sid].sparse:
            parser.error(f"unknown sparse study: {sid}")
        additions.setdefault(sid, []).append((problem_id, bits))
    unknown = set(args.reselect_witnesses) - set(content.slices)
    if unknown:
        parser.error("unknown studies: " + ", ".join(sorted(unknown)))
    shared = render_shared_theory(content, SHARED_THEORY)
    shared_path = args.output_root / "lean" / Path(*SHARED_THEORY.split(".")).with_suffix(".lean")
    if args.check:
        if not shared_path.is_file() or shared_path.read_text() != shared:
            raise ValueError(f"stale shared theory: {shared_path}")
    elif not shared_path.is_file() or shared_path.read_bytes() != shared.encode("utf-8"):
        shared_path.parent.mkdir(parents=True, exist_ok=True)
        shared_path.write_text(shared)
    selections = {}
    inventories = {}
    for study in content.slices.values():
        if study.sparse is None:
            continue
        old = study.sparse.manifest
        inventory = selected_inventory(old)
        if study.id in args.reselect_witnesses:
            inventory = with_named_alternatives(content, inventory, old.get("ambient", ()))
        for problem_id, bits in additions.get(study.id, []):
            add_solution(content, study, inventory, problem_id, bits)
        inventories[study.id] = inventory
        if study.id in args.reselect_witnesses:
            from study_witness_certificate import _select_witnesses
            _, _, selected = _select_witnesses(content, inventory, ambient=study.ambient)
            selections[study.id] = [{"pattern": p, "recipe": r} for _, p, r, _, _ in selected]
        else:
            selections[study.id] = [{"pattern": r["pattern"], "recipe": r["verified_witnesses"][0]}
                                    for r in inventory["rows"]]
    atoms, seeds, banks, tables = compile_catalogue(content, selections)
    if not args.check:
        emit_library(directory, content, atoms, seeds, banks)
    for sid, inventory in inventories.items():
        study = content.slices[sid]
        old = study.sparse.manifest
        sources, manifest = generate(
            content, list(study.properties), inventory,
            recipe_table=(study, atoms, tables[sid], selections[sid]),
            module_prefix=old["module_prefix"],
            import_plan=None if args.refresh_imports else old.get("import_plan"),
            stable_imports="import_plan" in old,
            ambient=old.get("ambient", ()), small_copies=old.get("small_copies", False),
            shared_theory_module=SHARED_THEORY,
        )
        destination = args.output_root / "lean" / Path(*manifest["module_prefix"].split("."))
        manifest_path = args.output_root / study.sparse.path.relative_to(ROOT)
        encoded = json.dumps(manifest, indent=2) + "\n"
        if args.check:
            check_bundle(sources, manifest, destination, check_manifest=False)
            if manifest_path.read_text() != encoded:
                raise ValueError(f"stale study manifest: {manifest_path}")
        else:
            write_bundle(sources, manifest, destination, write_manifest=False)
            manifest_path.parent.mkdir(parents=True, exist_ok=True)
            manifest_path.write_text(encoded)
            if study.sparse.witnesses_path is not None:
                wits = sorted(manifest["witnesses"], key=lambda w: w["proof_index"])
                cfg = {
                    "format": WITNESSES_FORMAT,
                    "module_prefix": manifest["module_prefix"],
                    "shared_theory_module": SHARED_THEORY,
                }
                if manifest.get("small_copies"):
                    cfg["small_copies"] = True
                if "import_plan" not in manifest:
                    cfg["stable_imports"] = False
                cfg["witnesses"] = [{"pattern": w["pattern"], "recipe": w["recipe"]} for w in wits]
                witnesses_out = args.output_root / study.sparse.witnesses_path.relative_to(ROOT)
                write_witnesses_config(witnesses_out, cfg)
        print(f"{'Checked' if args.check else 'Generated'} {study.id}", flush=True)


if __name__ == "__main__":
    main()
