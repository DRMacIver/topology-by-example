/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Metrizable.Basic

/-!
# Bilinear forms on spaces of summable families

For a bounded matrix `w` of complex numbers we consider the bilinear form `∑ w a b * x a * y b` on
`ℓ¹(Λ)`. We also show that a linear subspace of `ℓ¹(Λ)` which is not separable contains, for every
countable set `A` of coordinates, unit vectors whose restriction to `A` is as small as we like.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.SummableForms

variable {Λ : Type}

/-- The space of summable families of complex numbers. -/
abbrev L (Λ : Type) : Type := lp (fun _ : Λ ↦ ℂ) 1

theorem summable (x : L Λ) : Summable fun a ↦ ‖x a‖ := by
  simpa using (memℓp_gen_iff (p := 1) (by simp)).1 (lp.memℓp x)

theorem norm_eq (x : L Λ) : ‖x‖ = ∑' a, ‖x a‖ := by
  simpa using lp.norm_eq_tsum_rpow (p := 1) (by simp) x

/-- The bilinear form of a matrix. -/
noncomputable def form (w : Λ → Λ → ℂ) (x y : L Λ) : ℂ :=
  ∑' p : Λ × Λ, w p.1 p.2 * (x p.1 * y p.2)

variable {w : Λ → Λ → ℂ} (hw : ∀ a b, ‖w a b‖ ≤ 1)

section Form

include hw

private theorem norm_term (x y : L Λ) (p : Λ × Λ) :
    ‖w p.1 p.2 * (x p.1 * y p.2)‖ ≤ ‖x p.1 * y p.2‖ := by
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (hw _ _)

private theorem summable_term (x y : L Λ) :
    Summable fun p : Λ × Λ ↦ w p.1 p.2 * (x p.1 * y p.2) :=
  .of_norm_bounded ((summable x).mul_norm (summable y)) (norm_term hw x y)

theorem norm_form_le (x y : L Λ) : ‖form w x y‖ ≤ ‖x‖ * ‖y‖ := by
  have h := (summable x).mul_norm (summable y)
  refine (tsum_of_norm_bounded h.hasSum (norm_term hw x y)).trans_eq ?_
  rw [norm_eq, norm_eq, tsum_mul_tsum_of_summable_norm (by simpa using summable x)
    (by simpa using summable y)]
  simp

theorem form_add_left (x y z : L Λ) : form w (x + y) z = form w x z + form w y z := by
  rw [form, form, form, ← (summable_term hw x z).tsum_add (summable_term hw y z)]
  refine tsum_congr fun p ↦ ?_
  rw [lp.coeFn_add, Pi.add_apply]
  ring

omit hw in
theorem form_smul_left (c : ℂ) (x z : L Λ) : form w (c • x) z = c * form w x z := by
  rw [form, form, ← tsum_mul_left]
  refine tsum_congr fun p ↦ ?_
  rw [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul]
  ring

omit hw in
theorem form_comm (hs : ∀ a b, w a b = w b a) (x y : L Λ) : form w x y = form w y x := by
  rw [form, form, ← (Equiv.prodComm Λ Λ).tsum_eq]
  refine tsum_congr fun p ↦ ?_
  change w p.2 p.1 * (x p.2 * y p.1) = _
  rw [hs]
  ring

end Form

/-! ### Restrictions -/

private theorem norm_indicator_le (A : Set Λ) (x : Λ → ℂ) (a : Λ) :
    ‖A.indicator x a‖ ≤ ‖x a‖ := by
  by_cases h : a ∈ A
  · rw [indicator_of_mem h]
  · rw [indicator_of_notMem h, norm_zero]
    exact norm_nonneg _

/-- The restriction of a family to a set, extended by zero. -/
noncomputable def cut (A : Set Λ) : L Λ →ₗ[ℂ] L Λ where
  toFun x := ⟨A.indicator x, memℓp_gen (by
    refine Summable.of_nonneg_of_le (fun _ ↦ by positivity) (fun a ↦ ?_) (summable x)
    simpa using norm_indicator_le A x a)⟩
  map_add' x y := by
    ext a
    exact congrFun (Set.indicator_add A (x : Λ → ℂ) y) a
  map_smul' c x := by
    ext a
    by_cases h : a ∈ A <;> simp [h]

theorem cut_apply (A : Set Λ) (x : L Λ) (a : Λ) : cut A x a = A.indicator x a := rfl

theorem norm_cut_le (A : Set Λ) (x : L Λ) : ‖cut A x‖ ≤ ‖x‖ := by
  rw [norm_eq, norm_eq]
  exact (summable _).tsum_le_tsum (fun a ↦ norm_indicator_le A _ a) (summable x)

theorem norm_cut_finset (s : Finset Λ) (x : L Λ) : ‖cut (s : Set Λ) x‖ = ∑ a ∈ s, ‖x a‖ := by
  rw [norm_eq, tsum_eq_sum (s := s) fun a ha ↦ by
    rw [cut_apply, indicator_of_notMem (by simpa using ha), norm_zero]]
  exact Finset.sum_congr rfl fun a ha ↦ by rw [cut_apply, indicator_of_mem (by simpa using ha)]

theorem exists_finset (x : L Λ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ s : Finset Λ, ‖x - cut (s : Set Λ) x‖ < δ := by
  classical
  have h := lp.hasSum_single (p := 1) ENNReal.one_ne_top x
  obtain ⟨s, hs⟩ := (Metric.tendsto_nhds.1 h δ hδ).exists
  refine ⟨s, ?_⟩
  have h1 : cut (s : Set Λ) x = ∑ a ∈ s, lp.single 1 a (x a) := by
    ext b
    rw [cut_apply, lp.coeFn_sum, Finset.sum_apply]
    simp only [lp.coeFn_single, Pi.single_apply, Finset.sum_ite_eq]
    simp [Set.indicator_apply]
  rw [h1, ← dist_eq_norm, dist_comm]
  exact hs

theorem form_cut (s t : Finset Λ) (x y : L Λ) : form w (cut (s : Set Λ) x) (cut (t : Set Λ) y) =
    ∑ a ∈ s, ∑ b ∈ t, w a b * (x a * y b) := by
  rw [form, tsum_eq_sum (s := s ×ˢ t), Finset.sum_product]
  · refine Finset.sum_congr rfl fun a ha ↦ Finset.sum_congr rfl fun b hb ↦ ?_
    rw [cut_apply, cut_apply, indicator_of_mem (by simpa using ha),
      indicator_of_mem (by simpa using hb)]
  · intro p hp
    rw [cut_apply, cut_apply]
    by_cases h : p.1 ∈ s
    · rw [indicator_of_notMem (s := (t : Set Λ)) fun h' ↦ hp (Finset.mem_product.2 ⟨h, h'⟩)]
      simp
    · rw [indicator_of_notMem (s := (s : Set Λ)) h]
      simp

theorem isSeparable_range_cut {A : Set Λ} (hA : A.Countable) : IsSeparable (range (cut A)) := by
  classical
  have h : IsSeparable (closure (Submodule.span ℂ ((fun a ↦ lp.single 1 a (1 : ℂ)) '' A) :
      Set (L Λ))) := (hA.image _).isSeparable.span.closure
  refine h.mono ?_
  rintro _ ⟨x, rfl⟩
  refine mem_closure_of_tendsto (lp.hasSum_single (p := 1) ENNReal.one_ne_top (cut A x))
    (Eventually.of_forall fun s ↦ Submodule.sum_mem _ fun a _ ↦ ?_)
  by_cases ha : a ∈ A
  · have h1 : lp.single 1 a (cut A x a) = (cut A x a) • (lp.single 1 a (1 : ℂ) : L Λ) := by
      rw [← lp.single_smul, smul_eq_mul, mul_one]
    rw [h1]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, ha, rfl⟩)
  · rw [cut_apply, indicator_of_notMem ha, lp.single_zero]
    exact Submodule.zero_mem _

/-- A subspace which is not separable has unit vectors which nearly vanish on a countable set. -/
theorem exists_unit {S : Submodule ℂ (L Λ)} (hS : ¬ IsSeparable (S : Set (L Λ))) {A : Set Λ}
    (hA : A.Countable) {δ : ℝ} (hδ : 0 < δ) : ∃ z ∈ S, ‖z‖ = 1 ∧ ‖cut A z‖ < δ := by
  by_contra! h
  have h1 (z : L Λ) (hz : z ∈ S) : δ * ‖z‖ ≤ ‖cut A z‖ := by
    rcases eq_or_ne z 0 with rfl | hz0
    · simp
    have h2 : ‖z‖ ≠ 0 := norm_ne_zero_iff.2 hz0
    have h3 := h ((‖z‖⁻¹ : ℂ) • z) (S.smul_mem _ hz) (by
      rw [norm_smul, norm_inv, Complex.norm_real, norm_norm, inv_mul_cancel₀ h2])
    rw [map_smul, norm_smul, norm_inv, Complex.norm_real, norm_norm] at h3
    rwa [le_inv_mul_iff₀ (by positivity), mul_comm] at h3
  let g : S → range (cut A) := fun z ↦ ⟨cut A z.val, mem_range_self _⟩
  have hlip : LipschitzWith 1 g := LipschitzWith.of_dist_le_mul fun x y ↦ by
    rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm, ← map_sub, NNReal.coe_one,
      one_mul]
    exact norm_cut_le A _
  have hanti : AntilipschitzWith (Real.toNNReal δ⁻¹) g :=
    AntilipschitzWith.of_le_mul_dist fun x y ↦ by
      rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm, ← map_sub,
        Real.coe_toNNReal _ (by positivity), le_inv_mul_iff₀ hδ]
      exact h1 _ (S.sub_mem x.property y.property)
  have h4 := (isSeparable_range_cut hA).secondCountableTopology
  have h5 := (hanti.isUniformInducing hlip.uniformContinuous).isInducing.secondCountableTopology
  exact hS (IsSeparable.of_subtype (S : Set (L Λ)))

/-- Some part of a finite sum of complex numbers is comparable to the sum of the norms. -/
theorem exists_part (s : Finset Λ) (x : Λ → ℂ) :
    ∃ t ⊆ s, ∑ a ∈ s, ‖x a‖ ≤ 4 * ‖∑ a ∈ t, x a‖ := by
  classical
  by_contra! h
  have hpos (φ : ℂ →+ ℝ) (hφ : ∀ z, φ z ≤ ‖z‖) :
      ∑ a ∈ s, max (φ (x a)) 0 < (∑ a ∈ s, ‖x a‖) / 4 := by
    have h1 := h _ (s.filter_subset fun a ↦ 0 ≤ φ (x a))
    have h2 : ∑ a ∈ s, max (φ (x a)) 0 = φ (∑ a ∈ s with 0 ≤ φ (x a), x a) := by
      rw [map_sum, Finset.sum_filter]
      refine Finset.sum_congr rfl fun a _ ↦ ?_
      split_ifs with h
      · exact max_eq_left h
      · exact max_eq_right (not_le.1 h).le
    rw [h2]
    have := hφ (∑ a ∈ s with 0 ≤ φ (x a), x a)
    linarith
  have h1 := hpos Complex.reAddGroupHom fun z ↦ Complex.re_le_norm z
  have h2 := hpos (-Complex.reAddGroupHom) fun z ↦
    (neg_le_abs _).trans (Complex.abs_re_le_norm z)
  have h3 := hpos Complex.imAddGroupHom fun z ↦ Complex.im_le_norm z
  have h4 := hpos (-Complex.imAddGroupHom) fun z ↦
    (neg_le_abs _).trans (Complex.abs_im_le_norm z)
  have h5 : ∑ a ∈ s, ‖x a‖ ≤ ∑ a ∈ s, (max (x a).re 0 + max (-(x a).re) 0 + max (x a).im 0 +
      max (-(x a).im) 0) := by
    refine Finset.sum_le_sum fun a _ ↦ (Complex.norm_le_abs_re_add_abs_im _).trans ?_
    have h6 (r : ℝ) : |r| = max r 0 + max (-r) 0 := by
      rcases le_total 0 r with h | h
      · rw [abs_of_nonneg h, max_eq_left h, max_eq_right (by linarith), add_zero]
      · rw [abs_of_nonpos h, max_eq_right h, max_eq_left (by linarith), zero_add]
    rw [h6, h6]
    linarith
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib] at h5
  simp only [AddMonoidHom.neg_apply, Complex.coe_reAddGroupHom, Complex.coe_imAddGroupHom]
    at h1 h2 h3 h4
  linarith

end TopologyByExample.OpenProblems.Resolved.SummableForms
