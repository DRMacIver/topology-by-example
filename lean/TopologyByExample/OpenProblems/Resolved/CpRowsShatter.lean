/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsFlip
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Independent evaluations on an uncountable family

By separability the first cylinders can all be taken around a common
point of the cube. A Δ-system leaves a set of distinguished positions on
which arbitrary bit choices do not interfere with one another.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BetaCp

open Cardinal

private theorem thin (m : Index → ℕ × ℕ) (F : Index → Finset Index) (hi : ∀ i, i ∈ F i) :
    ∃ (T : Set Index) (a : ℕ × ℕ), ¬ T.Countable ∧
      (∀ i ∈ T, m i = a) ∧ ∀ i ∈ T, ∀ j ∈ F i, j ∈ T → j = i := by
  classical
  have h : ℵ₁ ≤ #↥(univ : Set Index) := by
    rw [mk_univ, Index, OrdinalCardinalities.omegaOne]
  obtain ⟨a, ha⟩ := Morita.exists_fiber_card_le isRegular_aleph_one h m
    ((mk_le_aleph0_iff.mpr inferInstance).trans_lt aleph0_lt_aleph_one)
  obtain ⟨U, hu, hU, R, -, hr⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one ha F
  refine ⟨U \ ↑R, a, fun hc ↦ ?_, fun i h ↦ (hu h.1).2, ?_⟩
  · exact (aleph_one_le_iff.mp hU).not_ge <|
      le_aleph0_iff_set_countable.mpr (hc.of_sdiff R.countable_toSet)
  · intro i h j hj h'
    by_contra hn
    exact Finset.disjoint_left.mp (hr h'.1 h.1 hn)
      (Finset.mem_sdiff.mpr ⟨hi j, h'.2⟩) (Finset.mem_sdiff.mpr ⟨hj, h'.2⟩)

variable {K Y : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [TopologicalSpace Y]

/-- Arbitrary subsets of an uncountable family can be detected with
uniformly separated values by evaluating at points of the compactum. -/
theorem tests {p : K → Cube} (cp : Continuous p) (sp : Surjective p)
    (f : Y → K → ℝ) (cf : ∀ y, Continuous (f y)) (cf' : ∀ k, Continuous fun y ↦ f y k)
    (sep : ∀ a b, a ≠ b → ∃ y, f y a ≠ f y b) :
    ∃ (g : K → Y → ℝ) (T : Set Index) (y : Index → Y) (u : Set Index → K) (t : ℝ),
      (∀ k, Continuous (g k)) ∧ (∀ x, Continuous fun k ↦ g k x) ∧ ¬ T.Countable ∧ 0 < t ∧
      ∀ i ∈ T, ∀ A : Set Index,
        (i ∈ A → 4 * t < g (u A) (y i)) ∧ (i ∉ A → g (u A) (y i) < 2 * t) := by
  classical
  obtain ⟨S, cs, ss, ms⟩ := CompactHausdorff.exists_minimal_closed_surj cp sp
  have h : Minimal p S := ⟨cp, cs, ss, ms⟩
  have : SeparableSpace Cube :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective address address.injective
  obtain ⟨d, hd⟩ := exists_dense_seq Cube
  choose m F y v hi hl hr using separated hd h f cf sep
  obtain ⟨T, a, ht, hm, hF⟩ := thin m F hi
  let c := d a.1
  let t := radius a.2
  let flip (A : Set Index) : Cube := fun j ↦ if j ∈ T ∧ j ∈ A then !(c j) else c j
  choose k hk ek using h.lift
  let g (b : K) (x : Y) := dist (f x b) (f x (k c))
  refine ⟨g, T, y, fun A ↦ k (flip A), t, fun b ↦ (cf' b).dist (cf' _),
    fun x ↦ (cf x).dist continuous_const, ht, Nat.one_div_pos_of_nat, ?_⟩
  intro i hit A
  have l := hl i
  have r := hr i
  rw [hm i hit] at l r
  have near : dist (f (y i) (k c)) (v i) < t := l _ (hk _) fun j _ ↦ congrFun (ek c) j
  change (i ∈ A → 4 * t < dist (f (y i) (k (flip A))) (f (y i) (k c))) ∧
    (i ∉ A → dist (f (y i) (k (flip A))) (f (y i) (k c)) < 2 * t)
  constructor
  · intro hin
    have far : 5 * t < dist (f (y i) (k (flip A))) (v i) := by
      refine r _ (hk _) fun j hj ↦ ?_
      rw [ek]
      by_cases he : j = i
      · simp [he, flip, hit, hin, swapBit, c]
      · have hn : j ∉ T := fun hjt ↦ he (hF i hit j hj hjt)
        simp [flip, hn, swapBit, he, c]
    linarith only [near, far, dist_triangle (f (y i) (k (flip A))) (f (y i) (k c)) (v i)]
  · intro hout
    have small : dist (f (y i) (k (flip A))) (v i) < t := by
      refine l _ (hk _) fun j hj ↦ ?_
      rw [ek]
      have hn : ¬ (j ∈ T ∧ j ∈ A) := fun h' ↦ hout (hF i hit j hj h'.1 ▸ h'.2)
      exact ite_eq_right hn
    linarith only [near, small, dist_triangle_right (f (y i) (k (flip A))) (f (y i) (k c)) (v i)]

end TopologyByExample.OpenProblems.Resolved.BetaCp
