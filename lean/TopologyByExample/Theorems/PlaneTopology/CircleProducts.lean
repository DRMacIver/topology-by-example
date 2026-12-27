/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Products of distances on the unit circle

For any finite multiset of points in the plane there is a point
of the unit circle whose product of distances to them is at least
one. The reversed polynomial allows a direct maximum principle proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

/-- Some unit complex number has product of distances at least
one from a prescribed finite multiset of complex numbers. -/
theorem exists_norm_prod_sub_ge_one (s : Multiset ℂ) :
    ∃ w : ℂ, ‖w‖ = 1 ∧ 1 ≤ ‖(s.map fun z ↦ z - w).prod‖ := by
  let f (t : ℂ) := (s.map fun z ↦ z * t - 1).prod
  have hd : Differentiable ℂ f := by
    unfold f
    induction s using Multiset.induction_on with
    | empty => simp
    | @cons z s ih =>
      simp only [Multiset.map_cons, Multiset.prod_cons]
      exact (((differentiable_const _).mul differentiable_id).sub (differentiable_const _)).mul ih
  have h₀ : ‖f 0‖ = 1 := by simp [f]
  have hmem : (0 : ℂ) ∈ ball 0 1 := mem_ball_self one_pos
  obtain ⟨t, ht, hm⟩ := Complex.exists_mem_frontier_isMaxOn_norm isBounded_ball ⟨0, hmem⟩
    (show DiffContOnCl ℂ f (ball 0 1) from ⟨hd.differentiableOn, hd.continuous.continuousOn⟩)
  rw [frontier_ball _ one_ne_zero, mem_sphere, dist_zero_right] at ht
  have ht₀ : t ≠ 0 := norm_ne_zero_iff.mp (by rw [ht]; exact one_ne_zero)
  have he (z : ℂ) : ‖z - t⁻¹‖ = ‖z * t - 1‖ := by
    rw [← mul_one ‖z - t⁻¹‖, ← ht, ← norm_mul, sub_mul, inv_mul_cancel₀ ht₀]
  refine ⟨t⁻¹, by rw [norm_inv, ht, inv_one], h₀.ge.trans ((hm (subset_closure hmem)).trans ?_)⟩
  change ‖f t‖ ≤ _
  simp only [f, Multiset.norm_prod_map, he, le_refl]

/-- A product of modulus at least one on a nonempty multiset
has a factor of modulus at least one. -/
theorem exists_one_le_norm_of_one_le_norm_prod {ι : Type*} {s : Multiset ι} (hs : s ≠ 0)
    {f : ι → ℂ} (h : 1 ≤ ‖(s.map f).prod‖) : ∃ z ∈ s, 1 ≤ ‖f z‖ := by
  by_contra! hn
  obtain ⟨x, hx⟩ := Multiset.exists_mem_of_ne_zero hs
  obtain ⟨t, rfl⟩ := Multiset.exists_cons_of_mem hx
  have ht : ‖(t.map f).prod‖ ≤ 1 := by
    rw [Multiset.norm_prod_map]
    simpa using Multiset.prod_map_le_prod_map₀ (s := t) (fun z ↦ ‖f z‖) (fun _ ↦ 1)
      (fun _ _ ↦ norm_nonneg _) (fun z hz ↦ (hn z (Multiset.mem_cons_of_mem hz)).le)
  rw [Multiset.map_cons, Multiset.prod_cons, norm_mul] at h
  exact (hn x (Multiset.mem_cons_self _ _)).not_ge
    (h.trans (mul_le_of_le_one_right (norm_nonneg _) ht))

end TopologyByExample
