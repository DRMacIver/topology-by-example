/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorElementary
import Mathlib.Topology.PartitionOfUnity

/-!
# Finite-rank approximation for functions vanishing at infinity

The range together with the origin is compact. Approximate the identity
there by a convex combination of finitely many vectors. Subtracting the
same combination evaluated at zero makes each scalar coefficient tend
to zero at infinity. The approximation needs no assumptions on the domain
and no completeness of the range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace X]

/-- On a compact set in a normed space a finite continuous barycentric
combination of fixed vectors uniformly approximates the identity. -/
theorem exists_barycentric_approximation {s : Set E} (hs : IsCompact s) {r : ℝ} (hr : 0 < r) :
    ∃ t : Finset E, ∃ a : t → C(E, ℝ), ∀ x ∈ s, (∀ i, 0 ≤ a i x) ∧
      (∑ i, a i x) = 1 ∧ ‖(∑ i, a i x • i.val) - x‖ ≤ r := by
  classical
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun y ↦ ball y r) (fun _ ↦ isOpen_ball)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self hr⟩)
  have hc : s ⊆ ⋃ i : t, ball i.val r := by
    intro x hx
    obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, h⟩
  obtain ⟨a, ha⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite hs.isClosed
    (fun i : t ↦ ball i.val r) (fun _ ↦ isOpen_ball) (locallyFinite_of_finite _) hc
  refine ⟨t, fun i ↦ a i, fun x hx ↦ ?_⟩
  have h := a.sum_eq_one hx
  rw [finsum_eq_sum_of_fintype] at h
  refine ⟨fun i ↦ a.nonneg i x, h, ?_⟩
  calc
    ‖(∑ i, a i x • i.val) - x‖ = ‖∑ i, a i x • (i.val - x)‖ := by
      simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, h, one_smul]
    _ ≤ ∑ i, ‖a i x • (i.val - x)‖ := norm_sum_le _ _
    _ ≤ ∑ i, a i x * r := Finset.sum_le_sum fun i _ ↦ by
      rw [norm_smul, Real.norm_of_nonneg (a.nonneg i x)]
      by_cases hi : a i x = 0
      · rw [hi, zero_mul, zero_mul]
      have hm : x ∈ ball i.val r := ha i (subset_closure (show x ∈ Function.support (a i) from hi))
      rw [← dist_eq_norm, dist_comm]
      exact mul_le_mul_of_nonneg_left (mem_ball.mp hm).le (a.nonneg i x)
    _ = r := by rw [← Finset.sum_mul, h, one_mul]

omit [NormedSpace ℝ E] in
private theorem eval_sum {I : Type*} [Fintype I] (g : I → C₀(X, E)) (x : X) :
    (∑ i, g i) x = ∑ i, g i x := by
  let u : C₀(X, E) →+ E :=
    { toFun f := f x
      map_zero' := rfl
      map_add' _ _ := rfl }
  exact map_sum u g Finset.univ

/-- Finite sums of elementary functions are uniformly dense. -/
theorem exists_elementary_approximation (f : C₀(X, E)) {ε : ℝ} (hε : 0 < ε) :
    ∃ t : Finset E, ∃ c : t → C₀(X, ℝ), dist (∑ i, elementary (c i) i.val) f < ε := by
  have hs := (zero_at_infty f).isCompact_insert_range_of_cocompact (map_continuous f)
  obtain ⟨t, a, ha⟩ := exists_barycentric_approximation hs (half_pos (half_pos hε))
  let c (i : t) : C₀(X, ℝ) :=
    { toFun := fun x ↦ a i (f x) - a i 0
      continuous_toFun := ((a i).continuous.comp (map_continuous f)).sub continuous_const
      zero_at_infty' := by
        simpa only [Function.comp_apply, sub_self] using
          (((a i).continuous.tendsto 0).comp (zero_at_infty f)).sub
            (tendsto_const_nhds (x := a i 0)) }
  refine ⟨t, c, lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  rw [dist_eq_norm]
  refine (norm_le (half_pos hε).le).mpr fun x ↦ ?_
  change ‖(∑ i, elementary (c i) i.val) x - f x‖ ≤ _
  rw [eval_sum]
  have h := (ha (f x) (Or.inr (mem_range_self x))).2.2
  have h₀ := (ha 0 (Or.inl rfl)).2.2
  rw [sub_zero] at h₀
  simp only [elementary_apply, show ∀ i, c i x = a i (f x) - a i 0 from fun _ ↦ rfl,
    sub_smul, Finset.sum_sub_distrib, sub_right_comm]
  exact (norm_sub_le _ _).trans ((add_le_add h h₀).trans_eq (add_halves _))

end TopologyByExample.BanachCK.C0
