/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorCompact
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Linear extension operators for Banach-valued functions

Every scalar extension operator lifts with the same norm bound. This
gives a simultaneous bounded linear extension for all Banach-valued
functions on a closed subspace of a compact metrizable space, and
hence a linear product decomposition along that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]

/-- Vectorizing a scalar operator on compact spaces does not increase its norm. -/
theorem norm_vectorize_le (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) : ‖vectorize E T‖ ≤ ‖T‖ := by
  refine (vectorize E T).opNorm_le_bound (norm_nonneg _) fun f ↦
    (ContinuousMap.norm_le _ (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mpr fun y ↦ ?_
  obtain ⟨u, hu, h⟩ := exists_dual_vector'' ℝ (vectorize E T f y)
  change u (vectorize E T f y) = ‖vectorize E T f y‖ at h
  have ha : ‖u.toContinuousMap.comp f‖ ≤ ‖f‖ :=
    (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
      (u.le_opNorm (f x)).trans ((mul_le_of_le_one_left (norm_nonneg _) hu).trans
        (f.norm_coe_le_norm x))
  have hb := ((T (u.toContinuousMap.comp f)).norm_coe_le_norm y).trans
    ((T.le_opNorm _).trans (mul_le_mul_of_nonneg_left ha (norm_nonneg _)))
  rwa [← vectorize_apply E, h, Real.norm_eq_abs, abs_norm] at hb

/-- The lift of a scalar extension operator still extends the given functions. -/
theorem vectorize_extension {i : K → L} {T : C(K, ℝ) →L[ℝ] C(L, ℝ)}
    (ht : ∀ a x, T a (i x) = a x) (f : C(K, E)) (x : K) : vectorize E T f (i x) = f x := by
  obtain ⟨u, -, h⟩ := exists_dual_vector'' ℝ (vectorize E T f (i x) - f x)
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  change u _ = ‖vectorize E T f (i x) - f x‖ at h
  rw [← h, map_sub, vectorize_apply, ht]
  exact sub_self _

variable {A : Set K} [CompactSpace A] (hA : IsClosed A)

include hA in
/-- A linear extension operator of norm at most one, including the empty subspace. -/
theorem exists_vector_extensionOperator [MetrizableSpace K] :
    ∃ T : C(A, E) →L[ℝ] C(K, E), ‖T‖ ≤ 1 ∧ ∀ f (x : A), T f x = f x := by
  let := metrizableSpaceMetric K
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨0, by rw [norm_zero]; exact zero_le_one,
      fun _ x ↦ (h ▸ x.property : x.val ∈ (∅ : Set K)).elim⟩
  obtain ⟨T, ht, he⟩ := exists_extensionOperator hA h
  exact ⟨vectorize E T, (norm_vectorize_le E T).trans ht, vectorize_extension E
    (i := Subtype.val) he⟩

include hA in
/-- Linear splitting along closed subspaces with Banach coefficients. -/
theorem nonempty_vector_splitRestriction [MetrizableSpace K] :
    Nonempty (C(K, E) ≃L[ℝ] C(A, E) × C₀(↥(Aᶜ), E)) := by
  obtain ⟨T, -, ht⟩ := exists_vector_extensionOperator E hA
  let e := ContinuousLinearEquiv.equivOfRightInverse (vectorRestrictCLM E A) T
    (fun f ↦ ContinuousMap.ext (ht f))
  exact ⟨e.trans ((ContinuousLinearEquiv.refl ℝ _).prodCongr
    (vectorRestrictionKernelEquiv E hA).toContinuousLinearEquiv)⟩

end TopologyByExample.BanachCK
