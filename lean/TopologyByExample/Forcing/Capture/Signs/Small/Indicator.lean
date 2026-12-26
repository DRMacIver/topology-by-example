/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Weight
public import TopologyByExample.Forcing.Capture.Signs.Small.Cylinder
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Finite sign conditions as Walsh series

An indicator uses only submonomials of the prescribed labels. When further
signs are imposed away from a given monomial its coefficient is multiplied
by the fair probability of those further signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {κ : Type*} [DecidableEq κ] (S : Finset κ) (e : κ → Bool)

/-- The coefficients of a finite sign prescription. -/
def indicator (a : Finset κ) : ℝ :=
  if a ⊆ S then prob S.card * char a e else 0

theorem weight_indicator : Weight (indicator S e) S.card 1 := by
  refine ⟨fun a ha ↦ ite_eq_right (fun h ↦ ha.not_ge (Finset.card_le_card h)), fun s ↦ ?_⟩
  have hs : ∑ a ∈ s, |indicator S e a| = ∑ _a ∈ s.filter (· ⊆ S), prob S.card := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases h : a ⊆ S <;> simp [indicator, h, abs_mul, abs_of_pos (prob_pos _)]
  rw [hs]
  have hsub : s.filter (· ⊆ S) ⊆ S.powerset :=
    fun _ ha ↦ Finset.mem_powerset.mpr (Finset.mem_filter.mp ha).2
  refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg hsub
    (f := fun _ ↦ prob S.card) (fun _ _ _ ↦ (prob_pos _).le)) ?_
  rw [Finset.sum_const, Finset.card_powerset, nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat,
    prob, mul_one_div, div_self (by positivity)]

theorem value_indicator (z : κ → Bool) :
    value (indicator S e) z = bit (∀ i ∈ S, z i = e i) := by
  let f (i : κ) := sign (e i) * sign (z i)
  have hs : value (indicator S e) z = prob S.card * ∏ i ∈ S, (f i + 1) := by
    rw [value, tsum_eq_sum (s := S.powerset), Finset.prod_add_one, Finset.mul_sum]
    · refine Finset.sum_congr rfl fun a ha ↦ ?_
      simp only [indicator, ite_eq_left (Finset.mem_powerset.mp ha), f, char, mul_assoc,
        Finset.prod_mul_distrib]
    · exact fun a ha ↦ by simp [indicator, Finset.mem_powerset.not.mp ha]
  rw [hs]
  by_cases he : ∀ i ∈ S, z i = e i
  · rw [bit_true he]
    have hh : (∏ i ∈ S, (f i + 1)) = ∏ _i ∈ S, (2 : ℝ) :=
      Finset.prod_congr rfl fun i hi ↦ by simp [f, he i hi, one_add_one_eq_two]
    rw [hh, Finset.prod_const, prob, one_div, inv_mul_cancel₀ (by positivity)]
  rw [bit_false he]
  obtain ⟨i, hi⟩ := not_forall.mp he
  obtain ⟨hi, he'⟩ := not_forall.mp hi
  have hzero : f i + 1 = 0 := by
    unfold f
    cases h : z i <;> cases h' : e i <;> simp [h, h', sign] at he' ⊢
  rw [Finset.prod_eq_zero hi hzero, mul_zero]

@[simp] theorem indicator_empty : indicator S e ∅ = prob S.card := by simp [indicator]

theorem indicator_away {F K A : Finset κ} {g : κ → Bool} (hd : Disjoint F K)
    (ha : Disjoint A K) (he : ∀ i ∈ F, g i = e i) :
    indicator (F ∪ K) g A = prob K.card * indicator F e A := by
  by_cases h : A ⊆ F
  · have hh : char A g = char A e :=
      Finset.prod_congr rfl fun i hi ↦ congrArg sign (he i (h hi))
    rw [indicator, indicator, ite_eq_left (h.trans Finset.subset_union_left), ite_eq_left h,
      Finset.card_union_of_disjoint hd, prob_add, hh, mul_comm (prob F.card), mul_assoc]
  have hn : ¬ A ⊆ F ∪ K := fun hh ↦ h fun i hi ↦ (Finset.mem_union.mp (hh hi)).resolve_right
    (Finset.disjoint_left.mp ha hi)
  simp [indicator, h, hn]

/-- Use the same normalizing factor on all subtuples of a tuple of length `b`. -/
def normalized (b : ℕ) (a : Finset κ) : ℝ :=
  if a ⊆ S then prob b * char a e else 0

theorem normalized_eq (b : ℕ) :
    normalized S e b = fun a ↦ (prob b / prob S.card) * indicator S e a := by
  funext a
  by_cases hs : a ⊆ S
  · rw [normalized, indicator, ite_eq_left hs, ite_eq_left hs, ← mul_assoc,
      div_mul_cancel₀ _ (prob_pos _).ne']
  simp [normalized, indicator, hs]

theorem weight_normalized {b : ℕ} (hb : S.card ≤ b) : Weight (normalized S e b) b 1 := by
  rw [normalized_eq]
  refine ((weight_indicator S e).scale _).mono hb ?_
  rw [mul_one, abs_of_pos (div_pos (prob_pos _) (prob_pos _)), div_le_one (prob_pos _)]
  exact prob_anti hb

theorem normalized_pos (b : ℕ) (z : κ → Bool) :
    0 < value (normalized S e b) z ↔ ∀ i ∈ S, z i = e i := by
  rw [normalized_eq, value_scale, value_indicator]
  by_cases h : ∀ i ∈ S, z i = e i
  · rw [bit_true h, mul_one]
    exact iff_of_true (div_pos (prob_pos _) (prob_pos _)) h
  simp [h]

@[simp] theorem normalized_empty (b : ℕ) : normalized S e b ∅ = prob b := by simp [normalized]

theorem normalized_away {F K A : Finset κ} {g : κ → Bool} (ha : ∀ i ∈ A, i ∈ K → i ∈ F)
    (he : ∀ i ∈ F, g i = e i) (hf : F ⊆ K) (b : ℕ) :
    normalized K g b A = normalized F e b A := by
  by_cases h : A ⊆ F
  · have hh : char A g = char A e :=
      Finset.prod_congr rfl fun i hi ↦ congrArg sign (he i (h hi))
    simp [normalized, h, h.trans hf, hh]
  have hn : ¬ A ⊆ K := fun hh ↦ h fun i hi ↦ ha i hi (hh hi)
  simp [normalized, h, hn]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
