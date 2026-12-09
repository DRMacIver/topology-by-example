/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Slices.CompactConnectedCWComplexes.AllWitnessRows
public import TopologyByExample.Slices.CompactConnectedCWComplexes.CandidateCoverage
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Classification
universe u

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem row_agreement (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.studyRow X = fun i ↦ TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.topologyRow X (TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.projection i) := by
  funext i
  fin_cases i <;> rfl

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_cover (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.CWComplexSpace X) (h_amb_1 : PreconnectedSpace X) (h_amb_2 : CompactSpace X) :
    ∃ i, TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.studyRow X = TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.candidates i := by
  obtain ⟨i, hi⟩ := TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.topology_coverage X h_amb_0 h_amb_1 h_amb_2
  exact ⟨i, (row_agreement X).trans hi⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem cover (r : Fin 19 → Bool) (hr : r ∈ TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.realisedRows) :
    ∃ i, r = TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.candidates i := by
  obtain ⟨X, t, ⟨h_amb_0, h_amb_1, h_amb_2⟩, hx⟩ := hr
  let : TopologicalSpace X := t
  obtain ⟨i, hi⟩ := TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.topology_coverage X h_amb_0 h_amb_1 h_amb_2
  exact ⟨i, hx.symm.trans ((row_agreement X).trans hi)⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem upper_bound : TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.realisedRows.ncard ≤ 1228 :=
  TopologyByExample.Slices.Sparse.ncard_le_of_cover _ TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.candidates cover

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem bounds : TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.realisedRows.ncard ∈ Set.Icc 16 1228 :=
  ⟨TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.lower_bound, upper_bound⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Classify an assignment using the selected witnesses and the exhaustive candidate cover. -/
def classify (r : Fin 19 → Bool) : TopologyByExample.Slices.Sparse.Outcome 16 1228 :=
  TopologyByExample.Slices.Sparse.classify TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.witnessRows TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.candidates r

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem classify_correct (r : Fin 19 → Bool) :
    TopologyByExample.Slices.Sparse.Outcome.Correct TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.realisedRows
      TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.witnessRows TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates.candidates r (classify r) :=
  TopologyByExample.Slices.Sparse.classify_correct _ _ _ TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.witnessRows_realised cover r

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms bounds
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms classify_correct
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_cover
end TopologyByExample.Slices.CompactConnectedCWComplexes.Classification
