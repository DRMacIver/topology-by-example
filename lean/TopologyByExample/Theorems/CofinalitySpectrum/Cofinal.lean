/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Recursion
public import TopologyByExample.Theorems.CofinalitySpectrum.Stages

/-!
# Representing an end by a well-ordered sequence

A nonempty linear order has a strictly increasing cofinal sequence indexed by
the initial ordinal of its cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

open Order

variable {Y : Type u} [LinearOrder Y] [Nonempty Y] {κ : Cardinal.{u}}

/-- A strictly increasing cofinal sequence with an explicit choice of index cardinal. -/
theorem cofinal_sequence (h : cof Y = κ) :
    ∃ f : Stage κ → Y, StrictMono f ∧ ∀ y, ∃ i, y ≤ f i := by
  obtain ⟨S, hs, hS⟩ := exists_cof_eq Y
  obtain ⟨e⟩ := Cardinal.eq.1 ((stage_size κ).trans (hS.trans h).symm)
  have step (i : Stage κ) (f : Iio i → Y) :
      ∃ y, (e i).val ≤ y ∧ ∀ j, f j < y := by
    have hlt : #(range f) < cof Y := mk_range_le.trans_lt ((stage_small i).trans_eq h.symm)
    have hh : ∃ x, ∀ j, f j < x := by
      by_contra! hn
      apply hlt.not_ge
      apply Order.cof_le
      intro x
      obtain ⟨j, hj⟩ := hn x
      exact ⟨f j, mem_range_self j, hj⟩
    obtain ⟨x, hx⟩ := hh
    exact ⟨max (e i).val x, le_max_left _ _, fun j ↦ (hx j).trans_le (le_max_right _ _)⟩
  obtain ⟨f, hf, hmono⟩ := sequence_of_step (fun i y ↦ (e i).val ≤ y)
    (fun x y ↦ x < y) (fun i f _ _ ↦ step i f)
  refine ⟨f, hmono, fun y ↦ ?_⟩
  obtain ⟨z, hz, hy⟩ := hs y
  obtain ⟨i, hi⟩ := e.surjective ⟨z, hz⟩
  exact ⟨i, hy.trans (by simpa only [hi] using hf i)⟩

end TopologyByExample.CofinalitySpectrum
