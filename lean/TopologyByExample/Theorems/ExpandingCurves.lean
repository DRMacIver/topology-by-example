/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import TopologyByExample.Theorems.GeometricLimits
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp

/-!
# Landing of curves under an expanding holomorphic map

Suppose a holomorphic map takes a family of curves to itself and
multiplies the time parameter by a constant greater than one. Near
time zero suppose the norm of its derivative is uniformly greater
than one. The lengths of successive rescaled segments are controlled
by a geometric series. Uniform bounds on one segment therefore give
uniform convergence at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample

variable {X : Type*}

/-- A family of curves in the plane permuted, with a common dilation
of the time parameter, by a holomorphic map. The index map can be
many-to-one. -/
structure IsDilatedFamily (F : ℝ → X → ℂ) (S : Set X)
    (G : ℂ → ℂ) (p : X → X) (d : ℝ) : Prop where
  /-- A proper dilation. -/
  one_lt : 1 < d
  /-- The labels are forward invariant. -/
  mapsTo : MapsTo p S S
  /-- Each curve is differentiable at positive times. -/
  diff : ∀ x ∈ S, ∀ t : ℝ, 0 < t → DifferentiableAt ℝ (fun s ↦ F s x) t
  /-- The ambient map is holomorphic along the curves. -/
  hol : ∀ x ∈ S, ∀ t : ℝ, 0 < t → DifferentiableAt ℂ G (F t x)
  /-- The functional equation relating the curves. -/
  eq : ∀ x ∈ S, ∀ t : ℝ, 0 < t → G (F t x) = F (d * t) (p x)

namespace IsDilatedFamily

variable {F : ℝ → X → ℂ} {S : Set X} {G : ℂ → ℂ} {p : X → X} {d R B C : ℝ}

/-- Speeds on an interval after rescaling by `d ^ n` are at most
`B⁻¹ ^ n` times the original bound when the derivative expands by `B`. -/
theorem norm_deriv_le (h : IsDilatedFamily F S G p d) (hB : 1 < B)
    (hexp : ∀ x ∈ S, ∀ t ∈ Ioc 0 R, B ≤ ‖deriv G (F t x)‖)
    {t : ℝ} (ht : t ∈ Ioc 0 R) (hc : ∀ x ∈ S, ‖deriv (fun s ↦ F s x) t‖ ≤ C)
    (n : ℕ) (x : X) (hx : x ∈ S) :
    ‖deriv (fun s ↦ F (s / d ^ n) x) t‖ ≤ C * B⁻¹ ^ n := by
  have hd : 0 < d := zero_lt_one.trans h.one_lt
  induction n generalizing x with
  | zero => simpa using hc x hx
  | succ n ih =>
    let f (s : ℝ) := F (s / d ^ (n + 1)) x
    have ht' : t / d ^ (n + 1) ∈ Ioc 0 R :=
      ⟨div_pos ht.1 (by positivity), (div_le_self ht.1.le (one_le_pow₀ h.one_lt.le)).trans ht.2⟩
    have hf : DifferentiableAt ℝ f t :=
      (h.diff x hx _ ht'.1).comp t
        (f := fun s : ℝ ↦ s / d ^ (n + 1)) (differentiableAt_id.div_const _)
    have hfg := (h.hol x hx _ ht'.1).hasDerivAt.scomp t hf.hasDerivAt
    have heq : G ∘ f =ᶠ[𝓝 t] fun s ↦ F (s / d ^ n) (p x) := by
      filter_upwards [lt_mem_nhds ht.1] with s hs
      change G (F (s / d ^ (n + 1)) x) = _
      rw [h.eq x hx _ (div_pos hs (by positivity)), pow_succ]
      congr 1
      field_simp
    have hb := ih (p x) (h.mapsTo hx)
    rw [← heq.deriv_eq, hfg.deriv, norm_smul] at hb
    rw [pow_succ (B⁻¹), ← mul_assoc, ← div_eq_mul_inv, le_div_iff₀ (zero_lt_one.trans hB)]
    exact (mul_le_mul_of_nonneg_left (hexp x hx _ ht') (norm_nonneg _)).trans hb

/-- Each curve lands at time zero, with convergence uniform over the
family. Only the speeds on one compact time interval need a common bound. -/
theorem exists_tendstoUniformlyOn (h : IsDilatedFamily F S G p d)
    (hR : 0 < R) (hB : 1 < B)
    (hexp : ∀ x ∈ S, ∀ t ∈ Ioc 0 R, B ≤ ‖deriv G (F t x)‖)
    (hc : ∀ t ∈ Icc (R / d) R, ∀ x ∈ S, ‖deriv (fun s ↦ F s x) t‖ ≤ C) :
    ∃ g : X → ℂ, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  have hd := zero_lt_one.trans h.one_lt
  have hb := zero_lt_one.trans hB
  have hr : 0 < R / d := div_pos hR hd
  have hr' : R ∈ Icc (R / d) R := ⟨div_le_self hR.le h.one_lt.le, le_rfl⟩
  refine exists_tendstoUniformlyOn_of_geometric_intervals F (C := C * R) hR h.one_lt
    (q := B⁻¹) ⟨(inv_pos.mpr hb).le, inv_lt_one_of_one_lt₀ hB⟩ ?_
  intro n t ht x hx
  let f (s : ℝ) := F (s / d ^ n) x
  have hf (s) (hs : s ∈ Icc (R / d) R) : DifferentiableAt ℝ f s :=
    (h.diff x hx _ (div_pos (hr.trans_le hs.1) (by positivity))).comp s
      (f := fun r : ℝ ↦ r / d ^ n)
      (differentiableAt_id.div_const _)
  have hder (s) (hs : s ∈ Icc (R / d) R) : ‖deriv f s‖ ≤ C * B⁻¹ ^ n :=
    h.norm_deriv_le hB hexp ⟨hr.trans_le hs.1, hs.2⟩ (hc s hs) n x hx
  rw [dist_eq_norm]
  apply ((convex_Icc (R / d) R).norm_image_sub_le_of_norm_deriv_le hf hder ht hr').trans
  rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr ht.2), mul_right_comm C R]
  exact mul_le_mul_of_nonneg_left (sub_le_self R (hr.trans_le ht.1).le)
    ((norm_nonneg _).trans (hder t ht))

end IsDilatedFamily

end TopologyByExample
