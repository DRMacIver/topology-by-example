/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePattern
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Detecting a vertex on a row

For one row of coordinates use equally spaced values in the unit interval.
The bits of a vertex either disagree with one of the endpoints or change
between two adjacent entries. In each case we can choose a Boolean test
on a pair of coordinates which the vertex fails. After moving both
coordinates to one nearby value, the test is either an endpoint condition
or just requires agreement on the two bits.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

/-- Two positions in each of n rows. -/
abbrev Slots (n : ℕ) := Fin n ×ₗ Bool

/-- The rows of the homogeneous copy. -/
abbrev Rows := ℕ ×ₗ ℕ

instance : Countable Rows := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (ℕ × ℕ)
  exact ⟨f ∘ ofLex, hf.comp ofLex.injective⟩

variable {n : ℕ}

/-- The specified increasing pair from each row. -/
def pair (a b : Fin n → ℕ) (i : Slots n) : Rows :=
  toLex ((ofLex i).1.val, if (ofLex i).2 then b (ofLex i).1 else a (ofLex i).1)

theorem pair_mono {a b : Fin n → ℕ} (h : ∀ i, a i < b i) : StrictMono (pair a b) := by
  rintro ⟨i, u⟩ ⟨j, v⟩ hlt
  change toLex (i, u) < toLex (j, v) at hlt
  change pair a b (toLex (i, u)) < pair a b (toLex (j, v))
  rw [Prod.Lex.lt_iff] at hlt ⊢
  rcases hlt with hij | ⟨he, hb⟩
  · exact .inl hij
  · change i = j at he
    subst j
    refine .inr ⟨rfl, ?_⟩
    change u < v at hb
    cases u <;> cases v <;> first | exact h i | exact absurd hb (by decide)

/-- An endpoint requirement, or an equality of bits. -/
def holds : Option Bool → Bool → Bool → Prop
  | none, x, y => x = y
  | some b, x, y => x = b ∧ y = b

/-- The conjunction of all requirements, optionally omitting equality tests. -/
def check (all : Bool) (c : Fin n → Option Bool) (v : Slots n → Bool) : Bool := by
  classical
  exact decide (∀ i, (all = true ∨ c i ≠ none) →
    holds (c i) (v (toLex (i, false))) (v (toLex (i, true))))

theorem check_iff (all : Bool) (c : Fin n → Option Bool) (v : Slots n → Bool) :
    check all c v = true ↔ ∀ i, (all = true ∨ c i ≠ none) →
      holds (c i) (v (toLex (i, false))) (v (toLex (i, true))) := by
  classical
  simp only [check, decide_eq_true_eq]

private theorem transition (g : ℕ → Bool) (m : ℕ) (h : g 0 ≠ g m) :
    ∃ k < m, g k ≠ g (k + 1) := by
  by_contra! he
  apply h
  suffices ∀ j ≤ m, g 0 = g j from this m le_rfl
  intro j hj
  induction j with
  | zero => rfl
  | succ j ih => exact (ih (by omega)).trans (he _ hj)

theorem row (δ : ℝ) (hδ : 0 < δ) :
    ∃ (q : ℕ → unitInterval) (j : ℕ), q j = 1 ∧ q (j + 1) = 1 ∧
      ∀ g : ℕ → Bool, ∃ (k : ℕ) (c : Option Bool) (t : unitInterval),
        ¬ holds c (g k) (g (k + 1)) ∧ (∀ b, c = some b → t = corner b) ∧
        dist (q k) t < δ ∧ dist (q (k + 1)) t < δ := by
  obtain ⟨l, hl⟩ := exists_nat_one_div_lt hδ
  let m := l + 1
  have hm : 0 < (m : ℝ) := by unfold m; positivity
  have hs : 1 / (m : ℝ) < δ := by simpa [m] using hl
  let q (k : ℕ) : unitInterval := ⟨min ((k : ℝ) / m) 1,
    le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have hq (k : ℕ) (hk : k ≤ m) : (q k).val = (k : ℝ) / m :=
    min_eq_left ((div_le_one hm).mpr (by exact_mod_cast hk))
  have h1 (k : ℕ) (hk : m ≤ k) : q k = 1 :=
    Subtype.ext (min_eq_right ((one_le_div hm).mpr (by exact_mod_cast hk)))
  have h0 : q 0 = 0 := Subtype.ext (by rw [hq 0 (Nat.zero_le _), Nat.cast_zero, zero_div]; rfl)
  have hd (k : ℕ) (hk : k < m) : dist (q (k + 1)) (q k) < δ := by
    change dist (q (k + 1)).val (q k).val < _
    rw [Real.dist_eq, hq _ hk, hq _ hk.le, Nat.cast_add k 1, Nat.cast_one, add_div,
      add_sub_cancel_left, abs_of_pos (by positivity)]
    exact hs
  have he := h1 m le_rfl
  have he' := h1 _ (Nat.le_succ m)
  refine ⟨q, m, he, he', ?_⟩
  intro g
  by_cases ha : g 0 = false
  · by_cases hb : g m = true
    · obtain ⟨k, hk, hn⟩ := transition g m (by simp [ha, hb])
      exact ⟨k, none, q k, hn, by simp, by simpa only [dist_self] using hδ, hd k hk⟩
    · exact ⟨m, some true, 1, fun h ↦ hb h.1, by simp [corner],
        by simpa [he] using hδ, by simpa [he'] using hδ⟩
  · refine ⟨0, some false, 0, fun h ↦ ha h.1, by simp [corner], by simpa [h0] using hδ, ?_⟩
    simpa [h0] using hd 0 (Nat.succ_pos _)

end TopologyByExample.OpenProblems.Resolved.Cube
