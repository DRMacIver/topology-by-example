/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Function
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Module.RCLike.Basic
import Mathlib.Tactic.Linarith

/-!
# Moving to a convex level surface in a nearly invisible direction

A compact operator on an infinite-dimensional Banach space takes some
unit vector arbitrarily close to zero. From any point of a strict sublevel
set, follow such a ray to the level surface. The exit time is continuous
in the starting point and in the level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Metric Topology

namespace TopologyByExample.Banach

variable {E F X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace X]

private theorem exit_lt {p : ℝ → ℝ} (h : ConvexOn ℝ univ p) {t a b : ℝ} (h₀ : p 0 < t)
    (ha : 0 < a) (hab : a < b) (ht : t ≤ p a) : t < p b :=
  ht.trans_lt (h.lt_right_of_left_lt (mem_univ _) (mem_univ _)
    (Ioo_subset_openSegment ⟨ha, hab⟩) (h₀.trans_le ht))

/-- The positive level crossing of a family of convex real functions
starting below the level varies continuously with the parameter. -/
theorem exists_continuous_crossing {p : X → ℝ → ℝ} {t b : X → ℝ}
    (hp : ∀ x, Continuous (p x)) (hp' : ∀ a, Continuous (fun x ↦ p x a))
    (hc : ∀ x, ConvexOn ℝ univ (p x)) (ht : Continuous t)
    (h₀ : ∀ x, p x 0 < t x) (hb : ∀ x, 0 < b x) (hb' : ∀ x, t x < p x (b x)) :
    ∃ r : X → ℝ, Continuous r ∧ ∀ x, r x ∈ Ioc 0 (b x) ∧ p x (r x) = t x := by
  choose r hr he using fun x ↦ intermediate_value_Icc (hb x).le (hp x).continuousOn
    (show t x ∈ Icc (p x 0) (p x (b x)) from ⟨(h₀ x).le, (hb' x).le⟩)
  have hpos (x) : 0 < r x := (hr x).1.lt_of_ne fun hz ↦
    (h₀ x).ne ((congrArg (p x) hz).trans (he x))
  have hlt (x : X) {a : ℝ} (ha : 0 < a) : a < r x ↔ p x a < t x := by
    constructor
    · intro h
      exact lt_of_not_ge fun h' ↦ (exit_lt (hc x) (h₀ x) ha h h').ne (he x).symm
    · intro h
      rcases lt_trichotomy a (r x) with h' | h' | h'
      · exact h'
      · exact (h.ne ((congrArg _ h').trans (he x))).elim
      · exact ((exit_lt (hc x) (h₀ x) (hpos x) h' (he x).ge).not_ge h.le).elim
  refine ⟨r, continuous_iff_continuousAt.mpr fun x ↦ tendsto_order.mpr ⟨?_, ?_⟩,
    fun x ↦ ⟨⟨hpos x, (hr x).2⟩, he x⟩⟩
  · intro a ha
    rcases le_or_gt a 0 with h | h
    · exact Eventually.of_forall fun y ↦ h.trans_lt (hpos y)
    exact ((isOpen_lt (hp' a) ht).eventually_mem ((hlt x h).mp ha)).mono
      fun y hy ↦ (hlt y h).mpr hy
  · intro a ha
    have hl := exit_lt (hc x) (h₀ x) (hpos x) ha (he x).ge
    filter_upwards [(isOpen_lt ht (hp' a)).eventually_mem hl] with y hy
    exact lt_of_not_ge fun h ↦ (h.eq_or_lt.elim
      (fun h' ↦ hy.ne (by rw [h']; exact (he y).symm))
      fun h' ↦ hy.not_ge ((hlt y ((hpos x).trans ha)).mp h').le)

/-- A continuous ray from a point below the graph reaches it within
twice the prescribed height if the convex function dominates the norm. -/
theorem exists_continuous_ray {p : E → ℝ} (hp : Continuous p) (hc : ConvexOn ℝ univ p)
    (hn : ∀ y, ‖y‖ ≤ p y) {v : E} (hv : ‖v‖ = 1)
    {f : X → E} {t : X → ℝ} (hf : Continuous f) (ht : Continuous t)
    (hl : ∀ x, p (f x) < t x) :
    ∃ r : X → ℝ, Continuous r ∧ ∀ x, r x ∈ Ioc 0 (2 * t x) ∧ p (r x • v + f x) = t x := by
  let P := fun x (a : ℝ) ↦ p (a • v + f x)
  have hc' (x) : ConvexOn ℝ univ (P x) := by
    simpa only [preimage_univ, Function.comp_def, AffineMap.lineMap_apply_module',
      add_sub_cancel_right] using hc.comp_affineMap (AffineMap.lineMap (f x) (v + f x))
  have hpos (x) := (norm_nonneg _).trans_lt ((hn _).trans_lt (hl x))
  refine exists_continuous_crossing (p := P)
    (fun x ↦ hp.comp ((continuous_id.smul continuous_const).add continuous_const))
    (fun a ↦ hp.comp (continuous_const.add hf)) hc' ht
    (fun x ↦ by simpa [P] using hl x) (fun x ↦ mul_pos zero_lt_two (hpos x)) ?_
  intro x
  have h := norm_sub_le ((2 * t x) • v + f x) (f x)
  rw [add_sub_cancel_right, norm_smul, hv, mul_one, Real.norm_eq_abs,
    abs_of_pos (mul_pos zero_lt_two (hpos x))] at h
  unfold P
  linarith [hn ((2 * t x) • v + f x), hn (f x), hl x]

/-- A compact operator on an infinite-dimensional Banach space cannot be
bounded below on the unit sphere. -/
theorem exists_small_image_unit [CompleteSpace E] {J : E →L[ℝ] F}
    (hi : ¬ FiniteDimensional ℝ E) (hJ : IsCompactOperator J)
    {ε : ℝ} (hε : 0 < ε) : ∃ v : E, ‖v‖ = 1 ∧ ‖J v‖ < ε := by
  by_contra! h
  have hb := antilipschitz_of_bound_of_norm_one (𝕜 := ℝ) (K := ⟨ε⁻¹, by positivity⟩) J
    fun v hv ↦ by
      change 1 ≤ ε⁻¹ * ‖J v‖
      rw [← div_eq_inv_mul, le_div_iff₀ hε, one_mul]
      exact h v hv
  have he := hb.isClosedEmbedding J.uniformContinuous
  have hcl := he.isClosedMap _ (isClosed_closedBall (x := (0 : E)) (ε := 1))
  apply hi
  apply FiniteDimensional.of_isCompact_closedBall₀ ℝ zero_lt_one
  rw [he.isEmbedding.isCompact_iff, ← hcl.closure_eq]
  exact IsCompactOperator.isCompact_closure_image_closedBall (f := J.toLinearMap) hJ 1

end TopologyByExample.Banach
