/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Topology

/-!
# The divisible and reduced factors of the mixed example

The divisible part is a real line and countably many copies of the
rational circle. The reduced part has continuum many independent cyclic
summands of each finite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

namespace Example

/-- The rational circle. -/
abbrev T := AddCircle (1 : ℚ)

/-- The divisible factor. -/
abbrev D := ℝ × (ℕ →₀ T)

/-- The coordinate for exponent `n + 1` and label `r` is killed by `n + 1`. -/
def reduced : AddSubgroup ((ℕ × ℝ) →₀ T) where
  carrier := {u | ∀ i, (i.1 + 1) • u i = 0}
  zero_mem' := fun _ ↦ by simp
  add_mem' := fun hu hv i ↦ by rw [Finsupp.add_apply, smul_add, hu i, hv i, zero_add]
  neg_mem' := fun hu i ↦ by rw [Finsupp.neg_apply, smul_neg, hu i, neg_zero]

/-- The reduced factor. -/
abbrev R := ↥reduced

/-- The group for the example. -/
abbrev V := D × R

theorem divisible {n : ℕ} (hn : 0 < n) (x : D) : ∃ y : D, n • y = x := by
  have hr (i : ℕ) : ∃ z : T, n • z = x.2 i := by
    obtain ⟨z, hz⟩ := DivisibleBy.surjective_smul T ℤ (show (n : ℤ) ≠ 0 by omega) (x.2 i)
    exact ⟨z, by simpa only [natCast_zsmul] using hz⟩
  choose z hz using hr
  refine ⟨(x.1 / n, ∑ i ∈ x.2.support, Finsupp.single i (z i)), Prod.ext ?_ ?_⟩
  · change n • (x.1 / n) = _
    rw [nsmul_eq_mul, mul_div_cancel₀ _ (by positivity)]
  · change n • (∑ i ∈ x.2.support, Finsupp.single i (z i)) = x.2
    rw [Finset.smul_sum]
    simp_rw [Finsupp.smul_single, hz]
    exact Finsupp.sum_single _

theorem reduced_of_divisible {y : R} (h : ∀ n : ℕ, 0 < n → ∃ z : R, n • z = y) :
    y = 0 := by
  refine Subtype.ext (Finsupp.ext fun i ↦ ?_)
  obtain ⟨z, hz⟩ := h (i.1 + 1) (Nat.succ_pos _)
  rw [← hz]
  change ((i.1 + 1) • z.val) i = 0
  rw [Finsupp.smul_apply]
  exact z.property i

theorem torsion (x : R) : ∃ n : ℕ, 0 < n ∧ n • x = 0 := by
  let N := ∏ i ∈ x.val.support, (i.1 + 1)
  refine ⟨N, Finset.prod_pos (fun _ _ ↦ Nat.succ_pos _), Subtype.ext (Finsupp.ext fun i ↦ ?_)⟩
  change (N • x.val) i = 0
  rw [Finsupp.smul_apply]
  by_cases hi : i ∈ x.val.support
  · obtain ⟨m, hm⟩ := Finset.dvd_prod_of_mem (fun i : ℕ × ℝ ↦ i.1 + 1) hi
    unfold N
    rw [hm, mul_comm, mul_smul, x.property i, smul_zero]
  · rw [Finsupp.notMem_support_iff.mp hi, smul_zero]

/-- Standard generator of order `n`. -/
def point (n : ℕ) : T := ((1 : ℚ) / n : ℚ)

theorem order_point {n : ℕ} (hn : 0 < n) : addOrderOf (point n) = n :=
  AddCircle.addOrderOf_period_div hn

theorem kill_point {n : ℕ} (hn : 0 < n) : n • point n = 0 :=
  addOrderOf_dvd_iff_nsmul_eq_zero.mp (order_point hn).dvd

/-- Generator of the cyclic coordinate of order `n + 1` indexed by `r`. -/
def generator (n : ℕ) (r : ℝ) : R := by
  refine ⟨Finsupp.single (n, r) (point (n + 1)), fun i ↦ ?_⟩
  by_cases hi : i = (n, r)
  · subst i
    rw [Finsupp.single_eq_same]
    exact kill_point (Nat.succ_pos _)
  · rw [Finsupp.single_eq_of_ne hi, smul_zero]

theorem kill_generator (n : ℕ) (r : ℝ) : (n + 1) • generator n r = 0 := by
  apply Subtype.ext
  change (n + 1) • Finsupp.single (n, r) (point (n + 1)) = 0
  rw [Finsupp.smul_single, kill_point (Nat.succ_pos _), Finsupp.single_zero]


end Example

end TopologyByExample.OpenProblems.Resolved.MixedGroups
