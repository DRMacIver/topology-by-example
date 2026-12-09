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
from topology_by_example.content import load_content
from topology_by_example.sparse_studies import selected_inventory

SHARED_THEORY = "TopologyByExample.Generated.StudyTheory"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--output-root", type=Path, default=ROOT)
    args = parser.parse_args()
    content = load_content()
    shared = render_shared_theory(content, SHARED_THEORY)
    shared_path = args.output_root / "lean" / Path(*SHARED_THEORY.split(".")).with_suffix(".lean")
    if args.check:
        if not shared_path.is_file() or shared_path.read_text() != shared:
            raise ValueError(f"stale shared theory: {shared_path}")
    else:
        shared_path.parent.mkdir(parents=True, exist_ok=True)
        shared_path.write_text(shared)
    for study in content.slices.values():
        if study.sparse is None:
            continue
        old = study.sparse.manifest
        sources, manifest = generate(
            content, list(study.properties), selected_inventory(old),
            module_prefix=old["module_prefix"], import_plan=old.get("import_plan"),
            ambient=old.get("ambient", ()), small_copies=old.get("small_copies", False),
            shared_theory_module=SHARED_THEORY,
        )
        destination = args.output_root / "lean" / Path(*manifest["module_prefix"].split("."))
        manifest_path = args.output_root / study.sparse.path.relative_to(ROOT)
        encoded = json.dumps(manifest, indent=2) + "\n"
        if args.check:
            check_bundle(sources, manifest, destination)
            if manifest_path.read_text() != encoded:
                raise ValueError(f"stale study manifest: {manifest_path}")
        else:
            write_bundle(sources, manifest, destination)
            manifest_path.parent.mkdir(parents=True, exist_ok=True)
            manifest_path.write_text(encoded)
        print(f"{'Checked' if args.check else 'Generated'} {study.id}", flush=True)


if __name__ == "__main__":
    main()
