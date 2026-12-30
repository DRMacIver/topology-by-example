/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.RealBasis
import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.Instances.Irrational

/-!
# Two zero-dimensional pieces from a real function

The rational and irrational preimages are zero-dimensional.
In a hereditarily Lindelöf space the two pieces are also
ultraparacompact, giving a bound on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ClopenRealBasis

variable {X : Type*} [TopologicalSpace X] {f : X → ℝ} (h : ClopenRealBasis f)

include h

/-- The space is a union of two zero-dimensional pieces. -/
theorem split : ∃ S : Set X, ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set X) := by
  let Q := range ((↑) : ℚ → ℝ)
  refine ⟨f ⁻¹' Q,h.zero_preimage dense_irrational,?_⟩
  change ZeroDimensionalSpace (f ⁻¹' Qᶜ)
  exact h.zero_preimage (by rw [compl_compl]; exact Rat.denseRange_cast)

/-- Countable dimensionality needs no separation or covering assumption. -/
theorem countable_dimensional : CountableDimensionalSpace X := by
  obtain ⟨S,h₁,h₂⟩ := h.split
  let B : ℕ → Set X := fun n ↦ if n = 0 then S else Sᶜ
  refine ⟨B,eq_univ_of_forall fun x ↦ ?_,fun n ↦ ?_⟩
  · by_cases hx : x ∈ S
    · exact mem_iUnion.mpr ⟨0,hx⟩
    exact mem_iUnion.mpr ⟨1,hx⟩
  cases n
  · exact h₁
  exact h₂

/-- The space is a union of two zero-dimensional pieces, and in particular
countable-dimensional. -/
theorem two_pieces :
    (∃ S : Set X, ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set X)) ∧
      CountableDimensionalSpace X :=
  ⟨h.split, h.countable_dimensional⟩

variable [HereditarilyLindelofSpace X]

/-- In the hereditarily Lindelöf case the two pieces give a bound on
covering dimension. -/
theorem dim_at_most_one : DimAtMostOneSpace X := by
  obtain ⟨S,h₁,h₂⟩ := h.split
  have := h.regular
  have : CompletelyNormalSpace X :=
    completelyNormalSpace_iff_forall_normalSpace.mpr fun _ ↦ inferInstance
  have : UltraparacompactSpace S := ultra_of_zero_lindelof
  have : UltraparacompactSpace (Sᶜ : Set X) := ultra_of_zero_lindelof
  exact ColourGraph.dimension_of_two_pieces S Sᶜ (union_compl_self _)

/-- The bound on covering dimension holds on every subspace. -/
theorem hereditary_dim (S : Set X) : DimAtMostOneSpace S :=
  (h.restrict S).dim_at_most_one

end TopologyByExample.ClopenRealBasis
