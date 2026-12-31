/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.System
import all TopologyByExample.OpenProblems.Resolved.IntervalBranches.Chart
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Separation in the ambient cube

Countable reflection of a separated pair allows separation using open
sets of the entire cube. This will also separate sets in the graph closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

/-- The compact set of branch readings. -/
def KSet (h : System) := range h.D.read

/-- Separated subsets of the branch space have disjoint ambient neighbourhoods. -/
theorem KSet_separate (h : System) {A B : Set Cube}
    (hA : A ⊆ KSet h) (hB : B ⊆ KSet h) (hAB : Disjoint (closure A) B)
    (hBA : Disjoint A (closure B)) :
    ∃ U V : Set Cube, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ U ∧ B ⊆ V := by
  let V := h.D.chart
  let _ := V.topology
  have hv := V.embedding
  let P := V.read ⁻¹' A
  let Q := V.read ⁻¹' B
  have hcl (S : Set Cube) : closure (V.read ⁻¹' S) ⊆ V.read ⁻¹' closure S :=
    hv.continuous.closure_preimage_subset S
  have hab : Disjoint (closure P) Q := (hAB.preimage V.read).mono_left (hcl A)
  have hba : Disjoint P (closure Q) := (hBA.preimage V.read).mono_right (hcl B)
  obtain ⟨C, E, K, hk, hdown, hc, he, hd⟩ := h.reflects P Q
  have h₁ := V.project_separated hv hdown hc he hd hab hba
  have h₂ := (V.project_separated hv hdown he hc
    (fun x hx y hy h ↦ (hd y hy x hx (fun t ht ↦ (h t ht).symm)).symm)
    hba.symm hab.symm).symm
  have : Countable K := hk.to_subtype
  let _ : MetrizableSpace (K → unitInterval) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable (K → unitInterval)
  obtain ⟨U, W, hu, hw, ha, hb, hd'⟩ := separatedNhds_iff_disjoint.mpr
    (CompletelyNormalSpace.completely_normal h₁ h₂)
  let π : Cube → K → unitInterval := fun x t ↦ x t.val
  have hp : Continuous π := continuous_pi fun t ↦ continuous_apply t.val
  refine ⟨π ⁻¹' U, π ⁻¹' W, hu.preimage hp, hw.preimage hp, hd'.preimage _, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, rfl⟩ := hA hx
    exact ha (mem_image_of_mem _ (show y ∈ P from hx))
  · intro x hx
    obtain ⟨y, rfl⟩ := hB hx
    exact hb (mem_image_of_mem _ (show y ∈ Q from hx))

/-- Convergent sequences of branch readings are eventually constant. -/
theorem KSet_sequentiallyDiscrete (h : System) : SequentiallyDiscreteSpace (KSet h) := by
  let V := h.D.chart
  let _ := V.topology
  let e : Branch ≃ₜ KSet h := V.embedding.toHomeomorph
  apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
  rintro ⟨u, x, hi, ht⟩
  exact V.noConvergentSequence V.embedding h.reflects
    ⟨e.symm ∘ u, e.symm x, e.symm.injective.comp hi, (e.symm.continuous.tendsto x).comp ht⟩

end TopologyByExample.IntervalSplitting.Slow
