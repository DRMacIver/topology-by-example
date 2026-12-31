/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Trim
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Probabilities of finite multisets

We work externally with real probabilities, while the tests in the transitive model use
integer multiplicities. The basic calculations here use the expansion over the finite set of
tagged entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows

/-- The probability that the first coordinate of a uniform entry of `F` satisfies `P`. -/
@[expose] noncomputable def prob (F : ZFSet.{u}) (P : ZFSet.{u} → Prop) : ℝ :=
  count (portion F P) / (count F : ℝ)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {F E T c : ZFSet.{u}} {k : ℕ} {P Q : ZFSet.{u} → Prop}

theorem prob_nonneg (F : ZFSet.{u}) (P : ZFSet.{u} → Prop) : 0 ≤ prob F P := by
  unfold prob
  positivity

theorem prob_le_one (hF : F ∈ masses V) (P : ZFSet.{u} → Prop) : prob F P ≤ 1 := by
  have h : (0 : ℝ) < count F := by exact_mod_cast count_pos hF
  rw [prob, div_le_iff₀ h, one_mul]
  exact_mod_cast count_mono (mem_masses.mp hF).2.1 ZFSet.sep_subset

theorem prob_mono (hF : F ∈ masses V) (h : ∀ x ∈ support F, P x → Q x) :
    prob F P ≤ prob F Q := by
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  have hp : portion F P ⊆ portion F Q := by
    intro z hz
    obtain ⟨hz, hp⟩ := mem_portion.mp hz
    exact mem_portion.mpr ⟨hz, h _ (support_fst hF hz) hp⟩
  exact_mod_cast count_mono (finite_portion (mem_masses.mp hF).2.1 Q) hp

theorem prob_congr (hF : F ∈ masses V) (h : ∀ x ∈ support F, P x ↔ Q x) :
    prob F P = prob F Q :=
  le_antisymm (prob_mono hF fun x hx ↦ (h x hx).mp) (prob_mono hF fun x hx ↦ (h x hx).mpr)

theorem prob_all (hF : F ∈ masses V) (h : ∀ x ∈ support F, P x) : prob F P = 1 := by
  have he : portion F P = F := ZFSet.ext fun z ↦ mem_portion.trans
    ⟨And.left, fun hz ↦ ⟨hz, h _ (support_fst hF hz)⟩⟩
  rw [prob, he, div_self]
  exact_mod_cast (count_pos hF).ne'

theorem prob_zero (hF : F ∈ masses V) (h : ∀ x ∈ support F, ¬ P x) : prob F P = 0 := by
  have he : {z | z ∈ portion F P} = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ by
    obtain ⟨hz, hp⟩ := mem_portion.mp hz
    exact h _ (support_fst hF hz) hp
  simp [prob, count, he]

open scoped Classical in
theorem prob_sum (hF : F ∈ masses V) (P : ZFSet.{u} → Prop) :
    prob F P = ∑ z ∈ (mem_masses.mp hF).2.1.toFinset,
      if P (fst z) then (1 : ℝ) / count F else 0 := by
  have he : (mem_masses.mp hF).2.1.toFinset.filter (fun z ↦ P (fst z)) =
      (finite_portion (mem_masses.mp hF).2.1 P).toFinset := by
    ext z
    simp [mem_portion]
  rw [← Finset.sum_filter, he, Finset.sum_const, nsmul_eq_mul, ← mul_div_assoc, mul_one]
  rw [prob, count, Set.ncard_eq_toFinset_card _ (finite_portion (mem_masses.mp hF).2.1 P)]

theorem prob_compl (hF : F ∈ masses V) (P : ZFSet.{u} → Prop) :
    prob F (fun z ↦ ¬ P z) = 1 - prob F P := by
  classical
  rw [eq_sub_iff_add_eq, ← prob_all (P := fun _ ↦ True) hF (fun _ _ ↦ trivial)]
  rw [prob_sum hF, prob_sum hF, prob_sum hF, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun z _ ↦ ?_
  by_cases hx : P (fst z) <;> simp [hx]

theorem prob_le_ratio_iff (hF : F ∈ masses V) {a b : ℕ} (hb : 0 < b) :
    prob F P ≤ (a : ℝ) / b ↔ b * count (portion F P) ≤ a * count F := by
  have h : (0 : ℝ) < count F := by exact_mod_cast count_pos hF
  rw [prob, div_le_div_iff₀ h (by exact_mod_cast hb), mul_comm _ (b : ℝ)]
  exact_mod_cast Iff.rfl

theorem light_iff_prob (hF : F ∈ masses V) {j : ℕ} (hj : 0 < j) :
    Light V j T c F ↔ prob F (Cov V T c) ≤ 1 / (j : ℝ) := by
  simpa only [Light, and_iff_right (mem_masses.mp hF).2.1, Nat.cast_one, one_mul] using
    (prob_le_ratio_iff (P := Cov V T c) (a := 1) hF hj).symm

theorem heavy_iff_prob (hF : F ∈ masses V) :
    Heavy k F E ↔ 1 - 1 / ((k : ℝ) + 1) ≤ prob F (· ∈ E) := by
  have h := prob_le_ratio_iff (P := fun x ↦ x ∉ E) (a := 1) hF (Nat.succ_pos k)
  rw [prob_compl hF, Nat.cast_one, Nat.cast_succ, one_mul, sub_le_comm] at h
  exact (and_iff_right (mem_masses.mp hF).2.1).trans h.symm

theorem prob_cover {α : Type*} (hF : F ∈ masses V) (s : Finset α)
    (R : α → ZFSet.{u} → Prop) (h : ∀ x, P x → ∃ i ∈ s, R i x) :
    prob F P ≤ ∑ i ∈ s, prob F (R i) := by
  classical
  simp_rw [prob_sum hF]
  rw [Finset.sum_comm (s := s)]
  refine Finset.sum_le_sum fun z _ ↦ ?_
  split
  · rename_i hp
    obtain ⟨i, hi, hr⟩ := h _ hp
    convert Finset.single_le_sum (f := fun i ↦ if R i (fst z) then (1 : ℝ) / count F else 0)
      (fun _ _ ↦ by split <;> positivity) hi using 1
    rw [ite_eq_left hr]
  · exact Finset.sum_nonneg fun _ _ ↦ by split <;> positivity

theorem prob_disjoint {α : Type*} (hF : F ∈ masses V) (s : Finset α)
    (R : α → ZFSet.{u} → Prop) (h : ∀ i ∈ s, ∀ x, R i x → P x)
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ∀ x, R i x → ¬ R j x) :
    ∑ i ∈ s, prob F (R i) ≤ prob F P := by
  classical
  simp_rw [prob_sum hF]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun z _ ↦ ?_
  by_cases he : ∃ i ∈ s, R i (fst z)
  · obtain ⟨i, hi, hr⟩ := he
    rw [Finset.sum_eq_single_of_mem i hi, ite_eq_left hr, ite_eq_left (h i hi _ hr)]
    exact fun j hj hji ↦ ite_eq_right (hd i hi j hj hji.symm _ hr)
  · push Not at he
    rw [Finset.sum_eq_zero (fun i hi ↦ ite_eq_right (he i hi))]
    split <;> positivity

end TopologyByExample.Forcing.SubOstaszewski.Weighted
