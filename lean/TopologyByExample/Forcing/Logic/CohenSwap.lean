/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenPermutations

/-!
# Moving a column outside a finite support

A condition need not stay fixed. It suffices to exchange
a column outside the support with a fresh one, so that the
original condition and its translate have a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

namespace Permutation

/-- Exchange two indices. -/
def exchange (i j k : Nat) : Nat := if k = i then j else if k = j then i else k

theorem twice (i j k : Nat) : exchange i j (exchange i j k) = k := by
  unfold exchange
  split <;> split <;> (try split) <;> omega

/-- The transposition of i and j. -/
def swap (i j : Nat) : Permutation :=
  ⟨exchange i j, exchange i j, twice i j, twice i j⟩

theorem swap_send (i j : Nat) : (swap i j).send i = j := by simp [swap, exchange]

theorem swap_fixes {n i j : Nat} (hi : n ≤ i) (hj : n ≤ j) : (swap i j).Fixes n := by
  intro k hk
  simp [swap, exchange, show k ≠ i by omega, show k ≠ j by omega]

theorem compatible (p : Condition) {j : Nat} (hf : ∀ k, p.bit j k = none) (i : Nat) :
    ∃ q, order.le q p ∧ order.le q ((swap i j).act p) := by
  refine ⟨_, p.merge_left _, Condition.merge_right ?_⟩
  intro l k b h
  change p.bit (exchange i j l) k = some b at h
  by_cases hi : l = i
  · simp [exchange, hi, hf] at h
  by_cases hj : l = j
  · exact .inl (hj ▸ hf k)
  exact .inr (by simpa [exchange, hi, hj] using h)

end Permutation

theorem move_outside (p : Condition) {n i : Nat} (hi : n ≤ i) :
    ∃ σ : Permutation, σ.Fixes n ∧ σ.send i ≠ i ∧
      ∃ q, order.le q p ∧ order.le q (σ.aut.act p) := by
  obtain ⟨b, hb⟩ := p.finite
  let j := max b (i+1)
  have h : i < j := by unfold j; omega
  refine ⟨Permutation.swap i j, Permutation.swap_fixes hi (by omega), ?_, ?_⟩
  · rw [Permutation.swap_send]
    omega
  exact Permutation.compatible p (fun k => hb j k (.inl (Nat.le_max_left _ _))) i

end BinaryCohen

end TopologyByExample.Forcing
