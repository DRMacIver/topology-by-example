/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Slices.ConnectednessSeparationCovering.AllWitnessRows
public import TopologyByExample.Slices.ConnectednessSeparationCovering.CandidateCoverage
public import TopologyByExample.Slices.SparseDecision

/-!
Generated classification and cardinality bounds for an ordered property study.
Unresolved means absent from the listed witnesses, not open in the literature.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
set_option maxRecDepth 20000
@[expose] public section
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Classification
universe u

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem row_agreement (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.studyRow X = fun i ↦ TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.topologyRow X (TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.projection i) := by
  funext i
  fin_cases i <;> rfl

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_cover (X : Type u) [TopologicalSpace X] :
    ∃ i, TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.studyRow X = TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.candidates i := by
  obtain ⟨i, hi⟩ := TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.topology_coverage X
  exact ⟨i, (row_agreement X).trans hi⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem cover (r : Fin 30 → Bool) (hr : r ∈ TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.realisedRows) :
    ∃ i, r = TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.candidates i := by
  obtain ⟨X, t, hx⟩ := hr
  let : TopologicalSpace X := t
  obtain ⟨i, hi⟩ := TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.topology_coverage X
  exact ⟨i, hx.symm.trans ((row_agreement X).trans hi)⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem upper_bound : TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.realisedRows.ncard ≤ 1467 :=
  TopologyByExample.Slices.Sparse.ncard_le_of_cover _ TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.candidates cover

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem bounds : TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.realisedRows.ncard ∈ Set.Icc 1446 1467 :=
  ⟨TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.lower_bound, upper_bound⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Classify an assignment using the selected witnesses and the exhaustive candidate cover. -/
def classify (r : Fin 30 → Bool) : TopologyByExample.Slices.Sparse.Outcome 1446 1467 :=
  TopologyByExample.Slices.Sparse.classify TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.witnessRows TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.candidates r

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem classify_correct (r : Fin 30 → Bool) :
    TopologyByExample.Slices.Sparse.Outcome.Correct TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.realisedRows
      TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.witnessRows TopologyByExample.Slices.ConnectednessSeparationCovering.Candidates.candidates r (classify r) :=
  TopologyByExample.Slices.Sparse.classify_correct _ _ _ TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.witnessRows_realised cover r

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms bounds
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms classify_correct
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_cover
end TopologyByExample.Slices.ConnectednessSeparationCovering.Classification
