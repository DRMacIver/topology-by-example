/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Restriction

/-!
# Finite sums of unit vectors in c₀

A vector on a discrete index set has countable support, and its
finite truncations approximate it in norm. Evaluations of any
functional on the unit vectors have uniformly bounded absolute
partial sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {I J : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J]

/-- Restriction carries a unit vector on a retained coordinate
to the corresponding unit vector. -/
@[simp]
theorem c0Restrict_unit (m : J ↪ I) (j : J) :
    c0Restrict m (c0Unit (m j)) = c0Unit j := by
  ext i
  by_cases h : i = j
  · rw [h, c0Restrict_apply, c0Unit_self, c0Unit_self]
  · rw [c0Restrict_apply, c0Unit_other (m.injective.ne h), c0Unit_other h]

/-- Unit vectors on omitted coordinates restrict to zero. -/
theorem c0Restrict_unit_of_missing (m : J ↪ I) {i : I} (hi : i ∉ range m) :
    c0Restrict m (c0Unit i) = 0 := by
  ext j
  exact c0Unit_other fun he ↦ hi ⟨j, he⟩

/-- Vectors in c₀ over a discrete space have countable support. -/
theorem c0_countable_support (x : C₀(I, ℝ)) : (support x).Countable := by
  refine (countable_iUnion fun n : ℕ ↦ (C0.finite_norm_ge x
    (show 0 < 1 / ((n : ℝ) + 1) by positivity)).countable).mono ?_
  intro i hi
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (norm_pos_iff.mpr (show x i ≠ 0 from hi))
  exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- The vector of coefficients specified on a finite set, zero elsewhere. -/
def c0Sum (s : Finset I) (x : I → ℝ) : C₀(I, ℝ) := ∑ i ∈ s, x i • c0Unit i

theorem c0Sum_apply [DecidableEq I] (s : Finset I) (x : I → ℝ) (j : I) :
    c0Sum s x j = if j ∈ s then x j else 0 := by
  change C0.eval j (∑ i ∈ s, x i • c0Unit i) = _
  rw [map_sum]
  by_cases h : j ∈ s
  · rw [Finset.sum_eq_single_of_mem j h]
    · simp [h]
    · intro i _ hi
      simp [c0Unit_other (Ne.symm hi)]
  · rw [ite_eq_right h]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hn : j ≠ i := fun he ↦ h (he ▸ hi)
    simp [c0Unit_other hn]

/-- Finite coordinate truncations give arbitrarily close norm approximations. -/
theorem exists_c0Sum_close (x : C₀(I, ℝ)) {ε : ℝ} (hp : 0 < ε) :
    ∃ s : Finset I, ‖x - c0Sum s x‖ < ε := by
  classical
  let s := (C0.finite_norm_ge x (half_pos hp)).toFinset
  refine ⟨s, lt_of_le_of_lt ((C0.norm_le (half_pos hp).le).mpr fun i ↦ ?_)
    (half_lt_self hp)⟩
  change ‖x i - c0Sum s x i‖ ≤ _
  rw [c0Sum_apply]
  split
  · rw [sub_self, norm_zero]
    exact (half_pos hp).le
  · rename_i h
    rw [sub_zero]
    exact le_of_not_ge fun hi ↦ h (by simpa [s] using hi)

/-- Absolute coordinate partial sums on the dual of c₀ are bounded by the norm. -/
theorem sum_abs_c0Unit_le_norm (L : StrongDual ℝ C₀(I, ℝ)) (s : Finset I) :
    ∑ i ∈ s, |L (c0Unit i)| ≤ ‖L‖ := by
  classical
  let a (i) : ℝ := if 0 ≤ L (c0Unit i) then 1 else -1
  have h : ‖c0Sum s a‖ ≤ 1 := by
    refine (C0.norm_le zero_le_one).mpr fun i ↦ ?_
    rw [c0Sum_apply]
    unfold a
    split_ifs <;> simp
  calc
    _ = L (c0Sum s a) := by
      rw [c0Sum, map_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [map_smul, smul_eq_mul]
      unfold a
      split
      · next hp => rw [one_mul, abs_of_nonneg hp]
      · next hp => rw [neg_one_mul, abs_of_neg (lt_of_not_ge hp)]
    _ ≤ ‖L (c0Sum s a)‖ := by rw [Real.norm_eq_abs]; exact le_abs_self _
    _ ≤ ‖L‖ * ‖c0Sum s a‖ := L.le_opNorm _
    _ ≤ ‖L‖ := mul_le_of_le_one_right (norm_nonneg L) h

end TopologyByExample.Banach
