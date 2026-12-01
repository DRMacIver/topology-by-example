"""Generate a coherent sparse study certificate bundle; Lean checking is separate.

The manifest records generated inputs, not a claim of verification. Compile the
candidate and witness modules before the classification module with the pinned
Lean environment, retaining their .olean files in the output directory.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
from study_certificate import canonical_certificate, render_complete
from study_witness_certificate import render as render_witnesses
from topology_by_example.content import load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.sparse_studies import FORMAT, SOURCE_NAMES, input_digest, json_digest


def render_classification(n, m, k):
    return f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import AllWitnessRows
import CandidateCoverage
import TopologyByExample.Slices.SparseDecision

/-!
Generated classification and cardinality bounds for an ordered property study.
Unresolved means absent from the listed witnesses, not open in the literature.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace StudyClassification
universe u

theorem row_agreement (X : Type u) [TopologicalSpace X] :
    StudyWitnessCertificate.studyRow X = fun i ↦ SparseStudyCertificate.topologyRow X (SparseStudyCertificate.projection i) := by
  funext i
  fin_cases i <;> rfl

theorem topology_cover (X : Type u) [TopologicalSpace X] :
    ∃ i, StudyWitnessCertificate.studyRow X = SparseStudyCertificate.candidates i := by
  obtain ⟨i, hi⟩ := SparseStudyCertificate.topology_coverage X
  exact ⟨i, (row_agreement X).trans hi⟩

theorem cover (r : Fin {n} → Bool) (hr : r ∈ StudyWitnessCertificate.realisedRows) :
    ∃ i, r = SparseStudyCertificate.candidates i := by
  obtain ⟨X, t, hx⟩ := hr
  let : TopologicalSpace X := t
  obtain ⟨i, hi⟩ := SparseStudyCertificate.topology_coverage X
  exact ⟨i, hx.symm.trans ((row_agreement X).trans hi)⟩

theorem upper_bound : StudyWitnessCertificate.realisedRows.ncard ≤ {k} :=
  TopologyByExample.Slices.Sparse.ncard_le_of_cover _ SparseStudyCertificate.candidates cover

theorem bounds : StudyWitnessCertificate.realisedRows.ncard ∈ Set.Icc {m} {k} :=
  ⟨StudyWitnessCertificate.lower_bound, upper_bound⟩

def classify (r : Fin {n} → Bool) : TopologyByExample.Slices.Sparse.Outcome {m} {k} :=
  TopologyByExample.Slices.Sparse.classify StudyWitnessCertificate.witnessRows SparseStudyCertificate.candidates r

theorem classify_correct (r : Fin {n} → Bool) :
    TopologyByExample.Slices.Sparse.Outcome.Correct StudyWitnessCertificate.realisedRows
      StudyWitnessCertificate.witnessRows SparseStudyCertificate.candidates r (classify r) :=
  TopologyByExample.Slices.Sparse.classify_correct _ _ _ StudyWitnessCertificate.witnessRows_realised cover r

assert_standard_axioms bounds
assert_standard_axioms classify_correct
assert_standard_axioms topology_cover
end StudyClassification
"""


def generate(content, properties, inventory, *, module_prefix="TopologyByExample.Slices.SparseStudy"):
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*(?:\.[A-Za-z][A-Za-z0-9_]*)*", module_prefix):
        raise ValueError("module_prefix must be a dotted Lean module name")
    if inventory["properties"] != properties:
        raise ValueError("inventory property order differs from the study")
    data = canonical_certificate(content, properties)
    candidate_source = render_complete(content, data, topology=True)
    # The witness renderer adds recipe nodes only after canonical theory extraction.
    witness_source, witnesses = render_witnesses(content, inventory, include_rows=True)
    if not witnesses:
        raise ValueError("classification bundle requires at least one witnessed row")
    candidates = set(data["patterns"])
    if any(w["pattern"] not in candidates for w in witnesses):
        raise ValueError("a witness is absent from the canonical candidate cover")
    sources = {
        "CandidateCoverage.lean": candidate_source,
        "AllWitnessRows.lean": witness_source,
        "StudyClassification.lean": render_classification(
            len(properties), len(witnesses), len(data["patterns"])
        ),
    }
    # Every bundle has its own import path and namespace. The underlying generators
    # retain their standalone API; only their explicitly named namespaces are relocated.
    names = {"SparseStudyCertificate": module_prefix + ".Candidates",
             "StudyWitnessCertificate": module_prefix + ".Witnesses",
             "StudyClassification": module_prefix + ".Classification"}
    for filename, source in sources.items():
        source = source.replace("import AllWitnessRows\n", f"import {module_prefix}.AllWitnessRows\n")
        source = source.replace("import CandidateCoverage\n", f"import {module_prefix}.CandidateCoverage\n")
        for old, new in names.items():
            source = re.sub(r"\b" + old + r"\b", new, source)
        # SliceCheck uses Lean's module system. Expose definitions so its exact
        # table equalities can reduce these generated, independently checked data.
        source = source.replace("-/\n", "-/\nmodule\n", 1)
        source = re.sub(r"^import ", "public import ", source, flags=re.M)
        source = re.sub(r"^(\s*)namespace ", r"\1@[expose] public section\n\1namespace ", source, count=1, flags=re.M)
        sources[filename] = source
    # Witness index order must agree with the sorted word table used in Lean.
    ordered = sorted(
        [dict(w, proof_index=i) for i, w in enumerate(witnesses)],
        key=lambda w: sum((b == "1") << i for i, b in enumerate(w["pattern"])),
    )
    manifest = {
        "format": FORMAT,
        "status": "generated-unchecked",
        "module_prefix": module_prefix,
        "input_sha256": input_digest(content),
        "properties": properties,
        "candidate_patterns": data["patterns"],
        "witnesses": ordered,
        "candidate_count": len(data["patterns"]),
        "witness_count": len(witnesses),
        "unresolved_candidate_count": len(data["patterns"]) - len(witnesses),
        "lean": {"module": module_prefix + ".StudyClassification",
                 "correctness": names["StudyClassification"] + ".classify_correct",
                 "coverage": names["StudyClassification"] + ".topology_cover",
                 "bounds": names["StudyClassification"] + ".bounds"},
        "declarations": {"row": names["StudyWitnessCertificate"] + ".studyRow",
                         "realised": names["StudyWitnessCertificate"] + ".realisedRows",
                         "candidates": names["SparseStudyCertificate"] + ".candidates",
                         "witness_rows": names["StudyWitnessCertificate"] + ".witnessRows",
                         "classify": names["StudyClassification"] + ".classify"},
        "source_sha256": {
            name: hashlib.sha256(source.encode()).hexdigest()
            for name, source in sources.items()
        },
    }
    return sources, manifest


def write_bundle(sources, manifest, output_dir):
    """Write precisely the UTF-8 bytes covered by the manifest's digests."""
    output_dir.mkdir(parents=True, exist_ok=True)
    for name, source in sources.items():
        (output_dir / name).write_bytes(source.encode("utf-8"))
    (output_dir / "manifest.json").write_bytes(
        (json.dumps(manifest, indent=2) + "\n").encode("utf-8")
    )


def check_bundle(sources, manifest, output_dir):
    """Reject stale/tampered inputs before considering any compiled artifact."""
    for name, source in sources.items():
        path = output_dir / name
        if not path.is_file() or path.read_bytes() != source.encode("utf-8"):
            raise ValueError(f"generated source is missing or stale: {name}")
    path = output_dir / "manifest.json"
    if not path.is_file() or json.loads(path.read_text(encoding="utf-8")) != manifest:
        raise ValueError("generated manifest is missing or stale")


def environment_digest(lean_dir):
    """Conservative cache identity for the pin, options and imported project sources.

    Wip and generated cross-checks are not imports of the standalone certificate.
    Proof-body changes conservatively invalidate this executable artifact cache.
    """
    paths = [lean_dir / name for name in ("lean-toolchain", "lake-manifest.json", "lakefile.toml")]
    paths += [p for p in (lean_dir / "TopologyByExample").rglob("*.lean")
              if not {"Wip", "Generated"} & set(p.relative_to(lean_dir).parts)]
    return json_digest({p.relative_to(lean_dir).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
                        for p in sorted(paths)})


def verify_bundle(sources, manifest, output_dir, *, lean_dir=LEAN_DIR, runner=None):
    """Kernel-check a fresh dependency-ordered bundle, or reuse exact successful evidence.

    One `lake --no-build --rehash build` checks dependency freshness without
    rebuilding anything. Stale/cold dependencies fail explicitly: the coordinator
    prepares the pinned cache/library once per batch. A status label proves nothing.
    """
    runner = runner or subprocess.run
    output_dir, lean_dir = output_dir.resolve(), lean_dir.resolve()
    if set(sources) != set(SOURCE_NAMES):
        raise ValueError("verification needs the complete three-module certificate bundle")
    try:
        check_bundle(sources, manifest, output_dir)
    except (ValueError, OSError):
        (output_dir / "verification.json").unlink(missing_ok=True)
        raise
    imports = sorted({m for source in sources.values()
                      for m in re.findall(r"^(?:public )?import ([A-Za-z0-9_.]+)$", source, re.M)
                      if not m.startswith(manifest["module_prefix"] + ".")})
    if imports:
        command = ["lake", "--no-build", "--rehash", "--wfail", "build", *["+" + m + ":olean" for m in imports]]
        prepared = runner(command, cwd=lean_dir, capture_output=True, text=True, check=False)
        (output_dir / "dependencies.verify.log").write_text(prepared.stdout + prepared.stderr, encoding="utf-8")
        if prepared.returncode:
            (output_dir / "verification.json").unlink(missing_ok=True)
            raise ValueError("canonical Lean dependencies are stale or unavailable; prepare the pinned cache and library once, then verify again (dependencies.verify.log)")
    identity = {"manifest_sha256": json_digest(manifest), "environment_sha256": environment_digest(lean_dir),
                "verifier_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    record = output_dir / "verification.json"
    if record.is_file():
        try:
            old = json.loads(record.read_text(encoding="utf-8"))
            artifacts = old.get("olean_sha256", {})
            expected = {"compiled/" + manifest["module_prefix"].replace(".", "/") + "/" + Path(n).with_suffix(".olean").name
                        for n in SOURCE_NAMES}
            if (old.get("status") == "lean-verified" and old.get("identity") == identity
                    and expected <= set(artifacts)
                    and set(artifacts) <= {p + suffix for p in expected for suffix in ("", ".private", ".server")}
                    and all((output_dir / p).is_file() and hashlib.sha256((output_dir / p).read_bytes()).hexdigest() == h
                            for p, h in artifacts.items())):
                return dict(old, reused=True)
        except (ValueError, OSError, TypeError):
            pass
    # A failed new run must not leave an old success record appearing current.
    record.unlink(missing_ok=True)
    proc = runner(["lake", "env", "printenv", "LEAN_PATH"], cwd=lean_dir, capture_output=True, text=True, check=False)
    if proc.returncode:
        raise ValueError("cannot resolve the pinned Lean environment: " + proc.stderr)
    lean_path = proc.stdout.strip()
    commands = []
    with tempfile.TemporaryDirectory(prefix=".sparse-check-", dir=output_dir) as fresh:
        fresh = Path(fresh)
        # Lean resolves the first matching top-level namespace, not each module
        # independently. Overlay its warm dependencies in the same fresh tree so
        # adding TopologyByExample here does not hide the rest of the library.
        top = manifest["module_prefix"].split(".")[0]
        for item in lean_path.split(os.pathsep):
            library = Path(item)
            if not library.is_absolute():
                library = lean_dir / library
            namespace = library / top
            if namespace.is_dir():
                for source in namespace.rglob("*"):
                    if source.is_file():
                        target = fresh / top / source.relative_to(namespace)
                        if not target.exists():
                            target.parent.mkdir(parents=True, exist_ok=True)
                            target.symlink_to(source.resolve())
        modules = fresh.joinpath(*manifest["module_prefix"].split("."))
        modules.mkdir(parents=True, exist_ok=True)
        # Never overwrite a link into the warm library. Old copies of our three
        # modules and all their compiler companions must be absent from the overlay.
        for name in SOURCE_NAMES:
            for old in modules.glob(Path(name).stem + ".*"):
                if old.is_file() or old.is_symlink():
                    old.unlink()
        for name in SOURCE_NAMES:
            (modules / name).write_bytes(sources[name].encode("utf-8"))
        for name in SOURCE_NAMES:
            source = modules / name
            target = source.with_suffix(".olean")
            # env runs *after* Lake sets its paths: fresh generated imports take priority
            # over any previously registered copy under .lake/build/lib/lean.
            command = ["lake", "env", "env", f"LEAN_PATH={fresh}{os.pathsep}{lean_path}", "lean", "--error=warning",
                       "-R", str(fresh), "-o", str(target), str(source)]
            proc = runner(command, cwd=lean_dir, capture_output=True, text=True, check=False)
            (output_dir / (Path(name).stem + ".verify.log")).write_text(proc.stdout + proc.stderr, encoding="utf-8")
            commands.append({"module": Path(name).stem, "returncode": proc.returncode})
            if proc.returncode or not target.is_file():
                raise ValueError(f"Lean verification failed for {name}; see {Path(name).stem}.verify.log")
        compiled = output_dir / "compiled"
        if compiled.exists():
            if not (compiled / ".sparse-certificate-cache").is_file():
                raise ValueError("refusing to replace an unmanaged compiled directory")
            shutil.rmtree(compiled)
        compiled.mkdir()
        (compiled / ".sparse-certificate-cache").write_text("Generated sparse certificate cache.\n")
        destination = compiled.joinpath(*manifest["module_prefix"].split("."))
        destination.mkdir(parents=True)
        for artifact in modules.glob("*.olean*"):
            shutil.copyfile(artifact, destination / artifact.name)
        artifacts = {p.relative_to(output_dir).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
                     for p in destination.glob("*.olean*")}
        # Preserve the dependency overlay so these artifacts can be imported by a
        # later generated check without shadowing other project modules.
        for link in (fresh / top).rglob("*"):
            if link.is_symlink():
                target = compiled / link.relative_to(fresh)
                if not target.exists():
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.symlink_to(link.resolve())
    evidence = {"status": "lean-verified", "identity": identity, "olean_sha256": artifacts, "checks": commands}
    record.write_text(json.dumps(evidence, indent=2) + "\n", encoding="utf-8")
    return dict(evidence, reused=False)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", required=True, type=Path)
    parser.add_argument("--inventory", required=True, type=Path)
    parser.add_argument("--output-dir", required=True, type=Path)
    parser.add_argument("--content", type=Path)
    parser.add_argument("--manifest-output", type=Path, help="Also write/check the generated content-layer manifest at this path")
    parser.add_argument("--module-prefix", default="TopologyByExample.Slices.SparseStudy")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="Check generated source/manifest freshness without compiling")
    mode.add_argument("--verify", action="store_true", help="Check freshness and compile the bundle, reusing exact successful evidence")
    args = parser.parse_args()
    properties = yaml.safe_load(args.spec.read_text())["properties"]
    sources, manifest = generate(
        load_content(args.content) if args.content else load_content(), properties, json.loads(args.inventory.read_text()),
        module_prefix=args.module_prefix,
    )
    if args.manifest_output is not None:
        if args.check or args.verify:
            if not args.manifest_output.is_file() or json.loads(args.manifest_output.read_text()) != manifest:
                raise ValueError("content-layer sparse manifest is missing or stale")
        else:
            args.manifest_output.parent.mkdir(parents=True, exist_ok=True)
            args.manifest_output.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    if args.verify:
        result = verify_bundle(sources, manifest, args.output_dir)
        print("Lean verification passed" + (" (reused exact checked artifacts)." if result["reused"] else "."))
        return
    if args.check:
        check_bundle(sources, manifest, args.output_dir)
        print("Generated sparse certificate sources are current; this does not establish Lean verification.")
        return
    write_bundle(sources, manifest, args.output_dir)
    print(
        f"Generated {manifest['witness_count']} witnesses and {manifest['candidate_count']} candidates; Lean checking required."
    )


if __name__ == "__main__":
    main()
