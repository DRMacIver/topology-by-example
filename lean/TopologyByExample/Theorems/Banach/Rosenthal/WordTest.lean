/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Pointwise.Finset.Basic
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

/-!
# Approximately translation invariant Lipschitz tests

On a group with a bounded right invariant metric, penalize each word of
length at most N in a finite alphabet by its length divided by N. The
least cost of reaching a point by a word followed by a metric jump is a
1-Lipschitz function changing by at most 1/N under right translation by
a generator. It still detects every point far from all the short words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped Pointwise

namespace TopologyByExample.Banach

/-- One of k+1 separated points stays away from a given set of at most k points. -/
theorem exists_far_point {X : Type*} [MetricSpace X] {a : ℕ → X} {r : ℝ}
    (ha : ∀ i j, i ≠ j → 2 * r ≤ dist (a i) (a j))
    (s : Finset X) {k : ℕ} (hk : s.card ≤ k) :
    ∃ j ≤ k, ∀ w ∈ s, r ≤ dist (a j) w := by
  by_contra! h
  have h' (i : Fin (k + 1)) : ∃ w : s, dist (a i.val) w < r := by
    obtain ⟨w, hw, hd⟩ := h i.val (Nat.le_of_lt_succ i.isLt)
    exact ⟨⟨w, hw⟩, hd⟩
  choose b hb using h'
  have hi : Function.Injective b := by
    intro i j he
    by_contra hij
    have h₁ := hb i
    rw [he] at h₁
    have h₂ := hb j
    rw [dist_comm] at h₂
    have h₃ := ha i.val j.val (mt Fin.ext hij)
    linarith [dist_triangle (a i.val) (b j).val (a j.val)]
  have hc := Fintype.card_le_of_injective b hi
  rw [Fintype.card_fin, Fintype.card_coe] at hc
  omega

variable {G : Type*} [Group G] [MetricSpace G] [DecidableEq G]

/-- A bounded Lipschitz function vanishing at the identity, nearly invariant
under a prescribed finite set, and large away from short words. -/
theorem exists_word_test (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y)
    (hb : ∀ x y : G, dist x y ≤ 1) (S : Finset G) (hS : 1 ∈ S) {N : ℕ} (hN : 0 < N) :
    ∃ F : G → ℝ, F 1 = 0 ∧ (∀ x, F x ∈ Icc 0 1) ∧ (∀ x y, F x - F y ≤ dist x y) ∧
      (∀ g ∈ S, ∀ x, F (x * g) - F x ≤ 1 / N) ∧
      ∀ x (r : ℝ), (∀ w ∈ S ^ N, r ≤ dist x w) → r ≤ F x := by
  let W : Set (ℕ × G) := {p | p.1 ≤ N ∧ p.2 ∈ S ^ p.1}
  have hw : W.Finite := ((finite_Iic N).prod (S ^ N).finite_toSet).subset
    fun _ h ↦ ⟨h.1, Finset.pow_subset_pow_right hS h.1 h.2⟩
  have h₀ : (0, 1) ∈ W := ⟨Nat.zero_le _, Finset.one_mem_pow hS⟩
  let cost (x : G) (p : ℕ × G) := dist x p.2 + (p.1 : ℝ) / N
  choose p hp hmin using fun x ↦ Set.exists_min_image W (cost x) hw ⟨_, h₀⟩
  let F (x : G) := cost x (p x)
  have hc (x y : G) : F x ≤ cost x (p y) := hmin x _ (hp y)
  have h0 (x : G) : 0 ≤ F x := by unfold F cost; positivity
  have hu (x : G) : F x ≤ dist x 1 := by simpa [cost, F] using hmin x _ h₀
  refine ⟨F, le_antisymm ((hu 1).trans (dist_self _).le) (h0 _),
    fun x ↦ ⟨h0 x, (hu x).trans (hb _ _)⟩, ?_, ?_, ?_⟩
  · intro x y
    have h := hc x y
    unfold F cost at h ⊢
    linarith [dist_triangle x y (p y).2]
  · intro g hg x
    by_cases hk : (p x).1 < N
    · have hm : ((p x).1 + 1, (p x).2 * g) ∈ W := by
        refine ⟨hk, ?_⟩
        rw [pow_succ]
        exact Finset.mul_mem_mul (hp x).2 hg
      have h := hmin (x * g) _ hm
      unfold F cost
      simp only [cost, hd, Nat.cast_add, Nat.cast_one, add_div] at h
      linarith
    · have he : (p x).1 = N := le_antisymm (hp x).1 (not_lt.mp hk)
      have hl : 1 ≤ F x := by
        unfold F cost
        rw [he, div_self (by positivity : (N : ℝ) ≠ 0)]
        exact le_add_of_nonneg_left dist_nonneg
      exact (sub_nonpos.mpr ((hu _).trans ((hb _ _).trans hl))).trans (by positivity)
  · intro x r hr
    have hw' : (p x).2 ∈ S ^ N := Finset.pow_subset_pow_right hS (hp x).1 (hp x).2
    exact (hr _ hw').trans (le_add_of_nonneg_right (by positivity))

end TopologyByExample.Banach
