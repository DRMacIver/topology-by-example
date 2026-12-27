/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Down

/-!
# Exact sequence for the loop projection

The kernel on a free system is computed coordinate by coordinate.
It vanishes in odd input degrees and consists of the top squares
in even input degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P Q : Generators} {n : ℕ}

theorem down_top (x : P.V (n + 1)) :
    P.down (n + 1 + n) (P.apply (SqOp.top (n + 1)) x) = 0 := by
  rw [down_apply (p := n), SqOp.loop_top, apply_zero]

theorem down_even {x : P.V (n + 1 + n + 1)} (h : P.down (n + 1 + n) x = 0) :
    ∃ y : P.V (n + 1), P.apply (SqOp.top (n + 1)) y = x := by
  have e (i : P.I) : ∃ b : SqOp (P.deg i) (n + 1), (SqOp.top (n + 1)).comp b = x i := by
    by_cases hi : 0 < P.deg i
    · have he := congrFun h (⟨i, hi⟩ : P.loop.I)
      exact SqOp.down_even hi he
    · have hz : x i = 0 := by
        have vanish {p : ℕ} (hp : p = 0) (a : SqOp p (n + 1 + n + 1)) : a = 0 := by
          subst p
          exact a.zero_left (Nat.succ_pos _)
        exact vanish (by omega) _
      exact ⟨0, (SqOp.comp_zero _).trans hz.symm⟩
  choose y hy using e
  exact ⟨y, funext hy⟩

theorem down_odd {x : P.V (n + n + 1)} (h : P.down (n + n) x = 0) : x = 0 := by
  funext i
  by_cases hi : 0 < P.deg i
  · exact SqOp.down_odd hi (congrFun h (⟨i, hi⟩ : P.loop.I))
  · have vanish {p : ℕ} (hp : p = 0) (a : SqOp p (n + n + 1)) : a = 0 := by
      subst p
      exact a.zero_left (Nat.succ_pos _)
    exact vanish (by omega) _

theorem split_parity (n : ℕ) : (∃ k, n = k + k) ∨ (∃ k, n = k + 1 + k) := by
  by_cases h : n % 2 = 0
  · exact Or.inl ⟨n / 2, by omega⟩
  · exact Or.inr ⟨n / 2, by omega⟩

theorem Map.down_zero (f : P.Map Q) {x : P.V (n + 1)} (h : P.down n x = 0) :
    Q.down n (f.atDegree _ x) = 0 := by
  rcases split_parity n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · rw [down_odd h, map_zero, map_zero]
  · obtain ⟨y, rfl⟩ := down_even h
    rw [f.natural]
    exact down_top _

end Generators

end TopologyByExample.CellLike
