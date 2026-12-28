/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Indices

/-!
# Spacing a pattern with a prescribed final index

After the first strict gap, increase every label by the same amount.
This preserves the gap pattern. With nine gaps, every nonconstant
pattern can therefore have continuum ℵ₁₀.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

open Thinning

namespace Indices

variable (e : Pattern 4)

theorem index_le (n : ℕ) : Pattern.index e n ≤ n + 1 := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [Pattern.index]
    split
    · split <;> omega
    · omega

/-- Fix indices 0 and 1, and increase every larger index by k. -/
def raise (k n : ℕ) : ℕ := if n ≤ 1 then n else n + k

theorem strict_raise (k : ℕ) : StrictMono (raise k) := by
  intro i j hij
  unfold raise
  split <;> split <;> omega

/-- Enlarge just the first strict gap by k further successor steps. -/
def spread (r : Indices) (k : ℕ) : Indices where
  label := raise k ∘ r.label
  first := by rw [Function.comp_apply, first]; rfl
  mono := (strict_raise k).monotone.comp r.mono

theorem pattern_spread (r : Indices) (k : ℕ) : (r.spread k).pattern = r.pattern := by
  funext i
  exact Bool.eq_iff_iff.mpr (((r.spread k).pattern_iff i).trans
    ((strict_raise k).lt_iff_lt.trans (r.pattern_iff i).symm))

/-- Synchronise all nonconstant patterns at the same continuum. -/
def commonLast : Indices := (consecutive e).spread (10 - (consecutive e).last)

theorem pattern_commonLast : (commonLast e).pattern = e :=
  (pattern_spread _ _).trans (pattern_consecutive e)

theorem last_commonLast :
    (commonLast e).last = if e = ⊥ then 1 else 10 := by
  classical
  have ha : 1 ≤ (consecutive e).last := (consecutive e).positive 9
  have hb : (consecutive e).last ≤ 10 := index_le e 9
  have he : (consecutive e).last = 1 ↔ e = ⊥ := by
    rw [last_eq_one_iff, pattern_consecutive]
  change raise (10 - (consecutive e).last) (consecutive e).last = _
  by_cases h : e = ⊥
  · rw [ite_eq_left h, he.mpr h]
    rfl
  have hn := mt he.mp h
  rw [ite_eq_right h, raise, ite_eq_right (by omega)]
  omega

end Indices

end TopologyByExample.Forcing.Cichon
