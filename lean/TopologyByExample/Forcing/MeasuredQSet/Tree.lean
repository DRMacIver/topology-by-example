/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Creature
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Thinning a tree of creatures to a set of nodes of positive measure

A finite nonempty set of labels at each node defines a uniform measure on the nodes of a given
length above a node. If a set `G` of nodes of a given length has measure at least `1 / 8` above a
node, then we can thin the sets of labels, with a loss of one unit of the norm at each node, such
that all nodes of this length in the thinner tree belong to `G`.

The nodes are elements of an arbitrary type with an operation which adds a label.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

variable {α : Type*} {ext : α → ℕ → α} {O : α → Finset ℕ} {G : α → Prop}

open Classical in
/-- The measure of the nodes in `G` among the nodes which are `n` steps above a node. -/
noncomputable def meas (ext : α → ℕ → α) (O : α → Finset ℕ) (G : α → Prop) : ℕ → α → ℝ
  | 0, t => if G t then 1 else 0
  | n + 1, t => (∑ d ∈ O t, meas ext O G n (ext t d)) / (O t).card

/-- The measure at a node is the average of the measures at its immediate successors. -/
theorem meas_succ (n : ℕ) (t : α) :
    meas ext O G (n + 1) t = (∑ d ∈ O t, meas ext O G n (ext t d)) / (O t).card := rfl

/-- Measures are not negative. -/
theorem meas_nonneg (n : ℕ) (t : α) : 0 ≤ meas ext O G n t := by
  induction n generalizing t with
  | zero => unfold meas; split_ifs <;> norm_num
  | succ n ih => exact div_nonneg (Finset.sum_nonneg fun d _ ↦ ih _) (Nat.cast_nonneg _)

/-- Measures are at most one. -/
theorem meas_le_one (n : ℕ) (t : α) : meas ext O G n t ≤ 1 := by
  induction n generalizing t with
  | zero => unfold meas; split_ifs <;> norm_num
  | succ n ih =>
    refine div_le_one_of_le₀ ?_ (Nat.cast_nonneg _)
    calc _ ≤ ∑ _d ∈ O t, (1 : ℝ) := Finset.sum_le_sum fun d _ ↦ ih _
      _ = _ := by simp

/-- **Many labels have a large value.** If the average of a function with values in `[0, 1]` is at
least `c`, then the labels whose value is at least `c * (1 - 1 / C)` have the relative measure at
least `c / C`. -/
theorem card_large_values {A : Finset ℕ} {g : ℕ → ℝ} {c C : ℝ} (hC : 1 ≤ C)
    (hc : 0 ≤ c) (h1 : ∀ d ∈ A, g d ≤ 1) (h : c * A.card ≤ ∑ d ∈ A, g d) :
    open Classical in
    c * A.card ≤ C * (A.filter fun d ↦ c * (1 - 1 / C) ≤ g d).card := by
  classical
  have hC0 : 0 < C := by linarith
  have hC1 : 0 ≤ 1 - 1 / C := by
    have := (div_le_one hC0).mpr hC
    linarith
  have h2 : ∑ d ∈ A, g d ≤
      (A.filter fun d ↦ c * (1 - 1 / C) ≤ g d).card + c * (1 - 1 / C) * A.card := by
    rw [← Finset.sum_filter_add_sum_filter_not A fun d ↦ c * (1 - 1 / C) ≤ g d]
    refine add_le_add ?_ ?_
    · refine (Finset.sum_le_sum fun d hd ↦ h1 d (Finset.mem_filter.mp hd).1).trans ?_
      simp
    · refine (Finset.sum_le_card_nsmul _ _ (c * (1 - 1 / C)) fun d hd ↦
        (not_le.mp (Finset.mem_filter.mp hd).2).le).trans ?_
      rw [nsmul_eq_mul, mul_comm]
      exact mul_le_mul_of_nonneg_left (by exact_mod_cast Finset.card_filter_le _ _)
        (mul_nonneg hc hC1)
  have h3 : c * (1 - 1 / C) * A.card = c * A.card - c * A.card / C := by ring
  have h4 : c * A.card / C ≤ (A.filter fun d ↦ c * (1 - 1 / C) ≤ g d).card := by linarith
  rwa [div_le_iff₀ hC0, mul_comm _ C] at h4

/-- The thresholds for the measure at the nodes of length `l`. -/
private noncomputable def thr (g : ℝ) (l : ℕ) : ℝ := g * (1 / 2 + 1 / 2 ^ (l + 1))

private theorem thr_succ_le {g : ℝ} (hg : 0 ≤ g) {l : ℕ} {C : ℝ} (hC : 2 ^ (l + 2) ≤ C) :
    thr g (l + 1) ≤ thr g l * (1 - 1 / C) := by
  have hx : (0 : ℝ) < 2 ^ l := by positivity
  have h1 : 1 / C ≤ 1 / 2 ^ (l + 2) := one_div_le_one_div_of_le (by positivity) hC
  have h2 : thr g l ≤ g := by
    refine mul_le_of_le_one_right hg ?_
    have : 1 / (2 : ℝ) ^ (l + 1) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num)
      (by rw [pow_succ]; nlinarith [one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) (n := l)])
    linarith
  have h3 : thr g l - thr g (l + 1) = g * (1 / 2 ^ (l + 2)) := by
    unfold thr
    simp only [pow_succ]
    field_simp
    ring
  have h4 : thr g l * (1 / C) ≤ g * (1 / 2 ^ (l + 2)) :=
    mul_le_mul h2 h1 (one_div_nonneg.mpr (by linarith [show (0:ℝ) < 2 ^ (l + 2) by positivity])) hg
  linarith

/-- **Thinning a tree.** Let `G` be a set of nodes of the length `L` whose measure above the node
`t₀` is at least `1 / 8`. Then there are a set `Q` of nodes which contains `t₀`, and nonempty
subsets of the sets of labels at the nodes in `Q`, whose norms are smaller by at most one, such
that `Q` is closed under adding these labels below the length `L`, and all nodes in `Q` of the
length `L` belong to `G`. -/
theorem exists_thin_tree {len : α → ℕ} {P N C M : ℕ → ℕ} {r : ℕ → ℕ → ℕ → Prop} {t₀ : α} {L : ℕ}
    (hlen : ∀ t d, len (ext t d) = len t + 1)
    (hU : ∀ j, Uniform (P j) (N j) (M j) j (r j)) (hC : ∀ j, len t₀ ≤ j → Fit j (C j))
    (hM : ∀ j, j * C j ≤ M j) (hO : ∀ t, (O t).Nonempty)
    (hG : 1 / 8 ≤ meas ext O G (L - len t₀) t₀) :
    ∃ (Q : α → Prop) (O₁ : α → Finset ℕ), Q t₀ ∧ (∀ t, Q t → len t₀ ≤ len t) ∧
      (∀ t, Q t → len t < L → O₁ t ⊆ O t ∧ (O₁ t).Nonempty ∧ (∀ d ∈ O₁ t, Q (ext t d)) ∧
        ∀ n, Creature (P (len t)) (N (len t)) (r (len t)) (len t) (C (len t)) (n + 1) (O t) →
          Creature (P (len t)) (N (len t)) (r (len t)) (len t) (C (len t)) n (O₁ t)) ∧
      ∀ t, Q t → len t = L → G t := by
  classical
  let Q (t : α) : Prop := len t₀ ≤ len t ∧ thr (1 / 8) (len t) ≤ meas ext O G (L - len t) t
  have hthr (l : ℕ) : 1 / 16 ≤ thr (1 / 8) l := by
    have : (0 : ℝ) ≤ 1 / 2 ^ (l + 1) := by positivity
    unfold thr
    linarith
  have key (t : α) (ht : Q t) (htL : len t < L) : ∃ O₁ ⊆ O t, O₁.Nonempty ∧
      (∀ d ∈ O₁, Q (ext t d)) ∧
        ∀ n, Creature (P (len t)) (N (len t)) (r (len t)) (len t) (C (len t)) (n + 1) (O t) →
          Creature (P (len t)) (N (len t)) (r (len t)) (len t) (C (len t)) n O₁ := by
    obtain ⟨ht0, ht⟩ := ht
    obtain ⟨n, hn⟩ : ∃ n, L - len t = n + 1 := ⟨L - len t - 1, by omega⟩
    have hcard : (0 : ℝ) < (O t).card := by exact_mod_cast (hO t).card_pos
    have hC2 := (hC _ ht0).two_pow_le
    have hCt : (1 : ℝ) ≤ C (len t) := by exact_mod_cast Nat.one_le_two_pow.trans hC2
    have h16 := hthr (len t)
    rw [hn, meas_succ, le_div_iff₀ hcard] at ht
    have h1 := card_large_values hCt (by linarith) (fun d _ ↦ meas_le_one n _) ht
    have h2 : (O t).card ≤ 16 * C (len t) * ((O t).filter fun d ↦
        thr (1 / 8) (len t) * (1 - 1 / C (len t)) ≤ meas ext O G n (ext t d)).card := by
      have := mul_le_mul_of_nonneg_right h16 hcard.le
      have h3 : ((O t).card : ℝ) ≤ 16 * C (len t) * ((O t).filter fun d ↦
        thr (1 / 8) (len t) * (1 - 1 / C (len t)) ≤ meas ext O G n (ext t d)).card := by linarith
      exact_mod_cast h3
    have h3 : ((O t).filter fun d ↦
        thr (1 / 8) (len t) * (1 - 1 / C (len t)) ≤ meas ext O G n (ext t d)).Nonempty := by
      rw [← Finset.card_pos]
      by_contra h0
      rw [Nat.eq_zero_of_not_pos h0, mul_zero] at h2
      exact absurd (hO t).card_pos (not_lt.mpr h2)
    obtain ⟨O₁, hO₁, hne, h⟩ := exists_thin (O := O t) (s := ∅) (σ := fun _ ↦ True) (hU (len t))
      (hC _ ht0) (hM _) (Finset.empty_subset _) (by simp) (by simp)
      (by rw [sel_empty]; exact Finset.filter_subset _ _) h3 (by rwa [sel_empty])
    refine ⟨O₁, hO₁.trans (Finset.filter_subset _ _), hne, fun d hd ↦ ?_, h⟩
    have hd := (Finset.mem_filter.mp (hO₁ hd)).2
    refine ⟨by rw [hlen]; omega, ?_⟩
    rw [hlen, show L - (len t + 1) = n by omega]
    exact (thr_succ_le (by norm_num) (by exact_mod_cast hC2)).trans hd
  choose! O₁ h₁ using key
  refine ⟨Q, O₁, ⟨le_rfl, le_trans ?_ hG⟩, fun t ht ↦ ht.1, h₁, fun t ht htL ↦ ?_⟩
  · have : 1 / (2 : ℝ) ^ (len t₀ + 1) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num)
      (by rw [pow_succ]; nlinarith [one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) (n := len t₀)])
    unfold thr
    linarith
  · have h := (hthr _).trans ht.2
    rw [htL, Nat.sub_self] at h
    unfold meas at h
    by_contra hG'
    rw [ite_eq_right hG'] at h
    norm_num at h

end TopologyByExample.Forcing.MeasuredQSet
