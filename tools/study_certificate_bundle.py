"""Generate a coherent sparse study certificate bundle; Lean checking is separate.

The manifest records generated inputs, not a claim of verification. Compile the
candidate and witness modules before the classification module with the pinned
Lean environment, retaining their .olean files in the output directory.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
from study_certificate import canonical_certificate, render_complete
from study_witness_certificate import render as render_witnesses
from topology_by_example.content import load_content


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
end StudyClassification
"""


def generate(content, properties, inventory):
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
    # Witness index order must agree with the sorted word table used in Lean.
    ordered = sorted(
        witnesses,
        key=lambda w: sum((b == "1") << i for i, b in enumerate(w["pattern"])),
    )
    manifest = {
        "status": "generated-unchecked",
        "properties": properties,
        "candidate_patterns": data["patterns"],
        "witnesses": ordered,
        "candidate_count": len(data["patterns"]),
        "witness_count": len(witnesses),
        "unresolved_candidate_count": len(data["patterns"]) - len(witnesses),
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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", required=True, type=Path)
    parser.add_argument("--inventory", required=True, type=Path)
    parser.add_argument("--output-dir", required=True, type=Path)
    args = parser.parse_args()
    properties = yaml.safe_load(args.spec.read_text())["properties"]
    sources, manifest = generate(
        load_content(), properties, json.loads(args.inventory.read_text())
    )
    write_bundle(sources, manifest, args.output_dir)
    print(
        f"Generated {manifest['witness_count']} witnesses and {manifest['candidate_count']} candidates; Lean checking required."
    )


if __name__ == "__main__":
    main()
