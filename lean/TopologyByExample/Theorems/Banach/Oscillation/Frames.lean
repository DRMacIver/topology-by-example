/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Finite configurations in real inner product spaces

A sequence of reflections extends a partial matching of Gram matrices.
The ambient space need not be complete or separable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open Submodule
open scoped RealInnerProductSpace Cardinal

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Match two finite families with identical Gram matrices by a surjective
linear isometry, with no independence assumption. -/
theorem match_gram {ι : Type*} (f g : ι → H) (s : Finset ι)
    (h : ∀ i ∈ s, ∀ j ∈ s, ⟪f i, f j⟫ = ⟪g i, g j⟫) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ i ∈ s, T (f i) = g i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨.refl ℝ H, by simp⟩
  | @insert i s hi ih =>
    have hs := Finset.subset_insert i s
    have hi' := Finset.mem_insert_self i s
    obtain ⟨T, hT⟩ := ih fun j hj k hk ↦ h j (hs hj) k (hs hk)
    have hn : ‖T (f i)‖ = ‖g i‖ := by
      have he := h i hi' i hi'
      rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq] at he
      rw [T.norm_map]
      exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp he
    refine ⟨T.trans (ℝ ∙ (T (f i) - g i))ᗮ.reflection, ?_⟩
    intro j hj
    rw [LinearIsometryEquiv.trans_apply]
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact reflection_sub hn
    refine (reflection_mem_subspace_eq_self ?_).trans (hT j hj)
    rw [mem_orthogonal_singleton_iff_inner_left, inner_sub_right, T.inner_map_map,
      hT j hj, h j (hs hj) i hi', sub_self]

/-- An infinite-dimensional real inner product space contains an isometric copy
of each finite-dimensional one. -/
theorem exists_isometry (hi : ¬ FiniteDimensional ℝ H)
    (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] :
    Nonempty (V →ₗᵢ[ℝ] H) := by
  have hl : ℵ₀ ≤ Module.rank ℝ H := not_lt.mp (mt Module.rank_lt_aleph0_iff.mp hi)
  obtain ⟨f, hf⟩ := exists_linearIndependent_of_le_rank
    ((Cardinal.natCast_lt_aleph0 (n := Module.finrank ℝ V)).le.trans hl)
  let E := span ℝ (range f)
  have : FiniteDimensional ℝ E := FiniteDimensional.span_of_finite _ (finite_range _)
  have he : Module.finrank ℝ E = Module.finrank ℝ V := by
    simpa using finrank_span_eq_card hf
  let e := (stdOrthonormalBasis ℝ V).equiv (stdOrthonormalBasis ℝ E) (finCongr he.symm)
  exact ⟨E.subtypeₗᵢ.comp e.toLinearIsometry⟩

end TopologyByExample.Banach.Oscillation
