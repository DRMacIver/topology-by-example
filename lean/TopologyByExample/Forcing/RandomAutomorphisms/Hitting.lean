/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.ApproximateHom
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Random subsets of a finite set

Let `Y` be a finite weighted set of total weight at most one, and let `X` be a finite set.

* `exists_hitting_set`: for a point `v y` and a set `S y` with at least `N` elements, both depending
  on `y`, some subset of `X` contains `v y` only for `y` of small weight, but meets `S y` for most
  `y`. The subset is a colour class of a random colouring of `X` with `m` colours.
* `exists_detecting_set`: if two families of points of `X`, depending on `y`, are different for `y`
  of weight `ε`, then some subset of `X` tells them apart for `y` of weight at least `ε / 2`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RandomAutomorphisms

open Finset

variable {X Y ι : Type*} [Fintype Y] {w : Y → ℝ}

theorem weight_nonneg (hw : ∀ y, 0 ≤ w y) (p : Y → Prop) : 0 ≤ weight w p :=
  sum_nonneg fun y _ ↦ by by_cases h : p y <;> simp [h, hw y]

/-- The sum of the weights of the sections of a set in a product. -/
theorem sum_weight [Fintype ι] (R : Y → ι → Prop) [∀ y, DecidablePred (R y)] :
    ∑ i, weight w (fun y ↦ R y i) = ∑ y, w y * #{i | R y i} := by
  unfold weight
  rw [sum_comm]
  refine sum_congr rfl fun y _ ↦ ?_
  rw [card_filter, Nat.cast_sum, mul_sum]
  refine sum_congr rfl fun i _ ↦ ?_
  by_cases h : R y i <;> simp [h]

/-- The number of colourings which avoid the first colour on a given set. -/
private theorem card_avoiding [Fintype X] [DecidableEq X] (m : ℕ) (S : Finset X) :
    #{c : X → Fin (m + 1) | ∀ x ∈ S, c x ≠ 0} * (m + 1) ^ #S =
      m ^ #S * Fintype.card (X → Fin (m + 1)) := by
  have h1 : ({c : X → Fin (m + 1) | ∀ x ∈ S, c x ≠ 0} : Finset _) =
      Fintype.piFinset fun x ↦ if x ∈ S then univ.erase 0 else univ := by
    ext c
    simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset]
    refine forall_congr' fun x ↦ ?_
    by_cases hx : x ∈ S <;> simp [hx]
  have h2 : ∀ x, #(if x ∈ S then (univ.erase 0 : Finset (Fin (m + 1))) else univ) =
      if x ∈ S then m else m + 1 := by
    intro x
    by_cases hx : x ∈ S <;> simp [hx]
  have h3 : #S + #(univ.filter fun x ↦ x ∉ S) = Fintype.card X := by
    have := card_filter_add_card_filter_not (s := (univ : Finset X)) (fun x ↦ x ∈ S)
    simpa using this
  rw [h1, Fintype.card_piFinset]
  simp only [h2]
  rw [prod_ite, prod_const, prod_const, Fintype.card_fun, Fintype.card_fin, ← h3, pow_add]
  simp only [filter_mem_eq_inter, univ_inter]
  ring

/-- **A set which avoids a point and hits many points.** Let the total weight be at most one, let
`v y` be a point and `S y` a set with at least `N` elements for each `y` with the property `Q`. Then
some set contains `v y` for `y` of weight at most `4 / m` only, and is disjoint from `S y` for `y`
in `Q` of weight at most `2 (1 - 1 / m) ^ N` only. -/
theorem exists_hitting_set [Finite X] (hw : ∀ y, 0 ≤ w y) (hw1 : ∑ y, w y ≤ 1) (v : Y → X)
    (S : Y → Finset X) {Q : Y → Prop} {N m : ℕ} (hS : ∀ y, Q y → N ≤ #(S y)) (hm : 2 ≤ m) :
    ∃ A : Set X, weight w (fun y ↦ v y ∈ A) ≤ 4 / m ∧
      weight w (fun y ↦ Q y ∧ ∀ x ∈ S y, x ∉ A) ≤ 2 * (1 - 1 / m) ^ N := by
  classical
  have := Fintype.ofFinite X
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  have hk : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  let T : ℝ := Fintype.card (X → Fin (k + 1))
  have hT : 0 < T := by
    exact Nat.cast_pos.mpr Fintype.card_pos
  let q : ℝ := k / (k + 1)
  have hq0 : 0 < q := by positivity
  have hq1 : q ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith
  have hq : (1 - 1 / ((k + 1 : ℕ) : ℝ)) = q := by
    push_cast
    simp only [q]
    field_simp
    ring
  let a : ℝ := 1 / (k + 1)
  have ha : 0 < a := by positivity
  have haq : a = 1 - q := by
    simp only [q, a]
    field_simp
    ring
  have hcount (s : Finset X) :
      (#{c : X → Fin (k + 1) | ∀ x ∈ s, c x ≠ 0} : ℝ) = q ^ #s * T := by
    have h : (#{c : X → Fin (k + 1) | ∀ x ∈ s, c x ≠ 0} : ℝ) * (k + 1) ^ #s =
        k ^ #s * (Fintype.card (X → Fin (k + 1)) : ℝ) := by
      exact_mod_cast card_avoiding k s
    change _ = _ * T at h
    simp only [q, div_pow]
    field_simp
    linarith
  let f : (X → Fin (k + 1)) → ℝ := fun c ↦ weight w (fun y ↦ c (v y) = 0)
  let g : (X → Fin (k + 1)) → ℝ := fun c ↦ weight w (fun y ↦ Q y ∧ ∀ x ∈ S y, c x ≠ 0)
  have hbound {R : Y → (X → Fin (k + 1)) → Prop} [∀ y, DecidablePred (R y)] {b : ℝ}
      (hb0 : 0 ≤ b) (hb : ∀ y, (#{c | R y c} : ℝ) ≤ b * T) :
      ∑ c, weight w (fun y ↦ R y c) ≤ b * T := by
    rw [sum_weight]
    calc ∑ y, w y * #{c | R y c} ≤ ∑ y, w y * (b * T) :=
          sum_le_sum fun y _ ↦ mul_le_mul_of_nonneg_left (hb y) (hw y)
      _ = (∑ y, w y) * (b * T) := (sum_mul _ _ _).symm
      _ ≤ 1 * (b * T) := mul_le_mul_of_nonneg_right hw1 (by positivity)
      _ = b * T := one_mul _
  have hf : ∑ c, f c ≤ a * T := by
    refine hbound (R := fun y c ↦ c (v y) = 0) ha.le fun y ↦ ?_
    have h1 := hcount {v y}
    simp only [mem_singleton, forall_eq, card_singleton, pow_one] at h1
    have h2 := card_filter_add_card_filter_not
      (s := (univ : Finset (X → Fin (k + 1)))) (fun c ↦ c (v y) = 0)
    rw [card_univ] at h2
    have h3 : (#{c : X → Fin (k + 1) | c (v y) = 0} : ℝ) +
      #{c : X → Fin (k + 1) | ¬ c (v y) = 0} = (Fintype.card (X → Fin (k + 1)) : ℝ) := by
      exact_mod_cast h2
    change _ = T at h3
    simp only [ne_eq] at h1
    rw [haq]
    linarith
  have hg : ∑ c, g c ≤ q ^ N * T := by
    refine hbound (R := fun y c ↦ Q y ∧ ∀ x ∈ S y, c x ≠ 0) (by positivity) fun y ↦ ?_
    by_cases hy : Q y
    · simp only [hy, true_and]
      rw [hcount]
      exact mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hq0.le hq1 (hS y hy)) hT.le
    · simp only [hy, false_and, filter_false, card_empty, Nat.cast_zero]
      positivity
  have hqN : 0 < q ^ N := by positivity
  obtain ⟨c, hc⟩ : ∃ c, f c ≤ 4 * a ∧ g c ≤ 2 * q ^ N := by
    by_contra! hc
    have h1 : ∀ c, 8 * a * q ^ N ≤ 2 * q ^ N * f c + 4 * a * g c := by
      intro c
      have hf0 : 0 ≤ f c := weight_nonneg hw _
      have hg0 : 0 ≤ g c := weight_nonneg hw _
      by_cases h : f c ≤ 4 * a
      · have h2 := mul_le_mul_of_nonneg_left (hc c h).le ha.le
        have h3 : 0 ≤ q ^ N * f c := by positivity
        linarith
      · have h2 := mul_le_mul_of_nonneg_left (not_le.mp h).le hqN.le
        have h3 : 0 ≤ a * g c := by positivity
        linarith
    have h2 := sum_le_sum fun c (_ : c ∈ (univ : Finset (X → Fin (k + 1)))) ↦ h1 c
    rw [sum_const, card_univ, nsmul_eq_mul, sum_add_distrib, ← mul_sum, ← mul_sum] at h2
    have h3 := mul_le_mul_of_nonneg_left hf hqN.le
    have h4 := mul_le_mul_of_nonneg_left hg ha.le
    have h5 : 0 < a * q ^ N * T := by positivity
    change T * (8 * a * q ^ N) ≤ _ at h2
    linarith
  refine ⟨{x | c x = 0}, ?_, ?_⟩
  · refine hc.1.trans_eq ?_
    simp only [a]
    push_cast
    ring
  · rw [hq]
    exact hc.2

/-- **A set which tells two families of points apart.** Subsets of `X` are given by functions with
values in the two-element field. -/
theorem exists_detecting_set {K : Type*} [Finite X] (hw : ∀ y, 0 ≤ w y) (θ θ' : Y → K → X) :
    ∃ b : X → ZMod 2, weight w (fun y ↦ ∃ k, θ y k ≠ θ' y k) ≤
      2 * weight w (fun y ↦ ∃ k, b (θ y k) ≠ b (θ' y k)) := by
  classical
  have := Fintype.ofFinite X
  by_contra! hc
  have h1 : ∀ y, (∃ k, θ y k ≠ θ' y k) → 1 * Fintype.card (X → ZMod 2) ≤
      2 * #{b : X → ZMod 2 | ∃ k, b (θ y k) ≠ b (θ' y k)} := by
    rintro y ⟨k, hk⟩
    let φ : (X → ZMod 2) →+ ZMod 2 :=
      Pi.evalAddMonoidHom (fun _ ↦ ZMod 2) (θ y k) - Pi.evalAddMonoidHom (fun _ ↦ ZMod 2) (θ' y k)
    have hφ : ∀ b, φ b = b (θ y k) - b (θ' y k) := fun _ ↦ rfl
    have h2 := card_le_two_mul_card_ne_zero φ (a := Pi.single (θ y k) 1) (by
      rw [hφ, Pi.single_eq_same, Pi.single_eq_of_ne hk.symm, sub_zero]
      exact one_ne_zero)
    rw [one_mul]
    refine h2.trans (Nat.mul_le_mul_left _ (card_le_card fun b hb ↦ ?_))
    simp only [mem_filter, mem_univ, true_and, hφ, sub_ne_zero] at hb ⊢
    exact ⟨k, hb⟩
  obtain ⟨b, -, hb⟩ := exists_max_image (univ : Finset (X → ZMod 2))
    (fun b ↦ weight w (fun y ↦ ∃ k, b (θ y k) ≠ b (θ' y k))) univ_nonempty
  have h2 := weight_mul_card_le hw (fun y (b : X → ZMod 2) ↦ ∃ k, b (θ y k) ≠ b (θ' y k))
    (fun b' ↦ hb b' (mem_univ _)) h1 Fintype.card_pos
  have h3 := hc b
  push_cast at h2
  linarith

end TopologyByExample.RandomAutomorphisms
