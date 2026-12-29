/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Spaces.SharedTailBridges
import Mathlib.Analysis.Real.Cardinality

/-!
# Shared tails above the continuum

Omit the apex and index the rows by sets of real numbers, using the
empty set for the shared sequence. With countable blocks this gives
countable neighbourhoods, even though every dense set must contain
all the isolated points of an entire level of size greater than the
continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.WideTailBridges

open SharedTailBridges SharedTailBridges.Point

/-- The wide version without an apex. -/
abbrev Space (B : Type) := Point Empty (∅ : Set ℝ) B

variable {B : Type}

/-- A basic neighbourhood at a block consists of the block, a tip and a countable tail. -/
instance [Countable B] : LocallyCountableSpace (Space B) where
  out x := by
    refine ⟨_, basic_mem_nhds x 0, ?_⟩
    cases x with
    | apex a => exact a.elim
    | tip _ => exact countable_singleton _
    | base i b =>
      have hb : (range (base i : B → Space B)).Countable := countable_range _
      apply ((hb.insert (tip i)).union (countable_range spine)).mono
      rintro y (hy | ⟨n, _, rfl⟩)
      · cases y with
        | apex a => exact a.elim
        | tip j => exact Or.inl (Or.inl (congrArg tip (Sum.inr.inj hy)))
        | base j c =>
          obtain rfl : j = i := Sum.inr.inj hy
          exact Or.inl (Or.inr (mem_range_self c))
      exact Or.inr (mem_range_self n)

/-- Each isolated point at height one is compulsory in a dense set. -/
theorem not_smallDensity : ¬ Cardinals.density (Space B) ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let f (r : Set ℝ) : D :=
    ⟨tip (r, 0), hd.mem_of_isOpen_singleton (isOpen_tip (r, 0))⟩
  have hi : Function.Injective f :=
    fun _ _ he ↦ congrArg Prod.fst (tip.inj (congrArg Subtype.val he))
  have hle := (mk_le_of_injective hi).trans hn
  rw [mk_set, mk_real] at hle
  exact (cantor _).not_ge hle

/-- The isolated points specialize to their blocks, the points of each block to each other. -/
theorem noClosedPoint : ¬ HasClosedPoint (Space Bool) := by
  rintro ⟨x, hx⟩
  obtain ⟨b, hb⟩ : ∃ b : Bool, x ≠ anchor b (label x) := by
    cases x with
    | apex a => exact a.elim
    | tip i => exact ⟨false, by simp [label, anchor]⟩
    | base i b => exact ⟨!b, by cases b <;> simp [label, anchor]⟩
  exact hb.symm ((specializes_anchor b x).mem_closed hx rfl)

end TopologyByExample.WideTailBridges
