/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Closed arcs and dimension of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open PolishSpaces

/-- A closed arc yields a closed Hilbert cube in the countable power. -/
theorem countablePower_dimensions_of_closedArc {f : unitInterval → X} (hf : IsClosedEmbedding f) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  have h := IsClosedEmbedding.piMap fun _ : ℕ ↦ hf
  refine ⟨fun _ ↦ not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding h), fun _ ↦ ?_,
    fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
      (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding h)⟩
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding h.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A nonconstant path in a Hausdorff space forces all three obstructions. -/
theorem countablePower_dimensions_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  by_contra he
  apply h
  constructor
  rintro x y ⟨p⟩
  by_contra hxy
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective p hxy
  exact he (countablePower_dimensions_of_closedArc (r.continuous.isClosedEmbedding hr))

open WithOrigins

/-- Every line with at least one origin contains a closed arc avoiding all origins. -/
theorem LineWithOrigins.countablePower_dimensions {I : Type*} [Nonempty I] :
    ¬FiniteDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬CountableDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → LineWithOrigins I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let g : unitInterval → ℝ := fun x ↦ x.val + 1
  have hg : IsClosedEmbedding g := (show Continuous g by unfold g; fun_prop).isClosedEmbedding
    (fun x y he ↦ Subtype.ext (add_right_cancel he))
  let f : unitInterval → LineWithOrigins I := chart i ∘ g
  have hr : range f = proj ⁻¹' range g := by
    ext y
    obtain ⟨x, j, rfl⟩ := exists_mk y
    rw [mem_preimage, proj_mk]
    constructor
    · rintro ⟨z, hz⟩
      exact ⟨z, (mk_eq_mk_iff.mp hz).1⟩
    · rintro ⟨z, rfl⟩
      exact ⟨z, mk_eq_mk_of_ne (ne_of_gt (add_pos_of_nonneg_of_pos z.property.1 one_pos)) i j⟩
  exact countablePower_dimensions_of_closedArc (f := f)
    ⟨(isOpenEmbedding_chart i).isEmbedding.comp hg.isEmbedding,
      hr.symm ▸ hg.isClosed_range.preimage continuous_proj⟩

end TopologyByExample
