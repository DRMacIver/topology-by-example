/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Linarith

/-!
# A longest simple path starting at a vertex of degree at most one

The maximum principle forces at least one vertex to have at most one
neighbour. Starting there, take an injective path of maximum length.
Its last vertex has no neighbours outside the path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

/-- A vertex with at most one neighbour. -/
def End (s : I) := ∀ j k, D.Edge s j → D.Edge s k → j = k

theorem exists_end [Nonempty I] : ∃ s, D.End s := by
  classical
  by_contra! h
  have h₀ : D.C *ᵥ 1 ≤ 0 := by
    intro i
    have he := h i
    unfold End at he
    push Not at he
    obtain ⟨j, k, hj, hk, hne⟩ := he
    have hs := Finset.sum_le_sum_of_subset_of_nonpos (f := fun l ↦ D.C i l)
      (Finset.subset_univ ({i, j, k} : Finset I)) (by
        intro l _ hl
        exact D.off _ _ fun e ↦ hl (by simp [e]))
    rw [Finset.sum_insert (by simp [hj.ne, hk.ne]),
      Finset.sum_insert (by simp [hne]), Finset.sum_singleton, D.diag] at hs
    change ∑ l, D.C i l * (1 : ℝ) ≤ 0
    simp only [mul_one]
    linarith [hj.unit, hk.unit]
  obtain ⟨i⟩ := ‹Nonempty I›
  exact one_pos.not_ge (D.maximum _ h₀ i)

/-- An injective edge path on the indicated initial segment. -/
structure Trail (s : I) (p : ℕ → I) (n : ℕ) : Prop where
  start : p 0 = s
  simple : ∀ i ≤ n, ∀ j ≤ n, p i = p j → i = j
  step : ∀ i < n, D.Edge (p i) (p (i + 1))

variable {D} {s : I} {p : ℕ → I} {n : ℕ}

theorem Trail.length (h : D.Trail s p n) : n ≤ Fintype.card I := by
  have hi : Injective (fun i : Fin (n + 1) ↦ p i.val) :=
    fun i j he ↦ Fin.ext (h.simple _ (Nat.le_of_lt_succ i.isLt)
      _ (Nat.le_of_lt_succ j.isLt) he)
  have he := Fintype.card_le_of_injective _ hi
  rw [Fintype.card_fin] at he
  omega

theorem Trail.extend (h : D.Trail s p n) {y : I} (hy : D.Edge (p n) y)
    (hn : ∀ i ≤ n, p i ≠ y) : ∃ q, D.Trail s q (n + 1) := by
  let q (i : ℕ) := if i ≤ n then p i else y
  have e (i) (hi : i ≤ n) : q i = p i := ite_eq_left hi
  have e' : q (n + 1) = y := ite_eq_right (by omega)
  refine ⟨q, (e 0 (Nat.zero_le _)).trans h.start,?_,?_⟩
  · intro i hi j hj he
    rcases (Nat.le_succ_iff.mp hi) with hi | rfl
    · rw [e i hi] at he
      rcases (Nat.le_succ_iff.mp hj) with hj | rfl
      · exact h.simple i hi j hj (he.trans (e j hj))
      · exact (hn i hi (he.trans e')).elim
    · rcases (Nat.le_succ_iff.mp hj) with hj | rfl
      · exact (hn j hj ((e j hj).symm.trans (he.symm.trans e'))).elim
      · rfl
  · intro i hi
    by_cases he : i = n
    · subst i
      rw [e _ le_rfl, e']
      exact hy
    · rw [e i (by omega), e (i + 1) (by omega)]
      exact h.step i (by omega)

theorem longest (D : Diagram I) (s : I) :
    ∃ (n : ℕ) (p : ℕ → I), D.Trail s p n ∧
      ∀ y, D.Edge (p n) y → ∃ i ≤ n, p i = y := by
  classical
  let P (n : ℕ) := ∃ p, D.Trail s p n
  have hp : P 0 :=
    ⟨fun _ ↦ s, rfl, fun i hi j hj _ ↦ by omega, fun i hi ↦ by omega⟩
  obtain ⟨p, hp⟩ := Nat.findGreatest_spec (Nat.zero_le (Fintype.card I)) hp
  refine ⟨_, p, hp, fun y hy ↦ ?_⟩
  by_contra! hh
  obtain ⟨q, hq⟩ := hp.extend hy hh
  exact Nat.not_succ_le_self _ (Nat.le_findGreatest (P := P) hq.length ⟨q, hq⟩)

end TopologyByExample.MaltsevCompact.Diagram
