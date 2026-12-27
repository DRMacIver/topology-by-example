/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyMonotone.Example
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016

/-!
# A negative answer to Bellamy's monotone-image question

The catalogue's Vietoris hyperspace agrees with Mathlib's nonempty compact subsets
on compact Hausdorff spaces. This identifies both notions of continuity of Jones's
set function and applies the square inverse limit example to Lewis problem 155.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Bellamy

open PearlTopologyProceedings2 BellamyMonotone

/-- Continuity of Jones's function in the two hyperspace presentations. -/
theorem continuous_iff (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    IsJonesTContinuous X ↔ Continuous (Jones.hyperspace (X := X)) := by
  let e := TbeOp0508.vietoris X
  constructor
  · rintro ⟨f, hf, he⟩
    have h : Jones.hyperspace = e ∘ f ∘ e.symm := by
      ext A x
      exact (Set.ext_iff.mp (he (e.symm A)) x).symm
    rw [h]
    exact e.continuous.comp (hf.comp e.symm.continuous)
  · intro h
    exact ⟨e.symm ∘ Jones.hyperspace ∘ e,
      e.symm.continuous.comp (h.comp e.continuous), fun _ ↦ rfl⟩

/-- A monotone image of a metric continuum with continuous Jones set function can
have discontinuous Jones set function. -/
theorem not_preserved : ¬ Lewis155BellamyMonotoneImagePreservesTContinuity := by
  intro h
  have := nontrivial_space
  have := nontrivial_target
  have := metrizable_target
  have hs : IsMetricContinuum Space := ⟨⟨‹_›, inferInstance, inferInstance, inferInstance⟩,
    inferInstance⟩
  have ht : IsMetricContinuum Target := ⟨⟨‹_›, inferInstance, inferInstance, inferInstance⟩,
    inferInstance⟩
  exact not_continuous_hyperspace ((continuous_iff Target).mp
    (h Space Target collapse hs ht ((continuous_iff Space).mpr continuous_hyperspace)
      monotone_collapse))

end TopologyByExample.OpenProblems.Solutions.Bellamy
