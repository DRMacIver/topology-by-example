/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupRelations

/-!
# Coding an antichain of optional choices

Allocate separate stages to relation witnesses and to two generators
for every real number. Each subset of the real line keeps the first
kind of stage and exactly one of the two generators in each pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open Cardinal

/-- Indices for the subgroups. -/
abbrev Index := Set ℝ

/-- Stages of the simultaneous splitting recursion. -/
abbrev Stage := BernsteinRecursion.Index

/-- Either a closed relation or one of two slots for a real number. -/
abbrev Slot := Stage ⊕ ℝ × Bool

theorem size : #Index = 2 ^ 𝔠 := by
  rw [Index, mk_set, mk_real]

theorem slot_count : #Slot = #Stage := by
  have h : (2 : Cardinal.{0}) ≤ 𝔠 :=
    (show (2 : Cardinal.{0}) ≤ ℵ₀ by simp).trans aleph0_le_continuum
  simp only [Slot, Stage, mk_sum, mk_prod, lift_id, BernsteinRecursion.cardinal_index, mk_real,
    mk_bool, mul_eq_left aleph0_le_continuum h two_ne_zero, add_eq_self aleph0_le_continuum]

/-- Fix a simultaneous enumeration of all slots. -/
def enumerate : Slot ≃ Stage := Classical.choice (Cardinal.eq.mp slot_count)

/-- The retained stages include all mandatory slots, and otherwise follow
the indicator function of the index. -/
def retained (A : Index) : Set Stage := {i | match enumerate.symm i with
  | .inl _ => True
  | .inr (r, b) => r ∈ A ↔ b = true}

theorem mandatory (i : Stage) (A : Index) : enumerate (.inl i) ∈ retained A := by
  simp [retained]

/-- In either order, distinct indices differ by a retained slot. -/
theorem separates {A B : Index} (h : A ≠ B) : ∃ i ∈ retained A, i ∉ retained B := by
  by_contra! hs
  apply h
  ext r
  constructor
  · intro ha
    simpa [retained] using hs (enumerate (.inr (r, true))) (by simp [retained, ha])
  intro hb
  by_contra ha
  exact (show r ∉ B by
    simpa [retained] using hs (enumerate (.inr (r, false))) (by simp [retained, ha])) hb

end TopologyByExample.BernsteinCross
