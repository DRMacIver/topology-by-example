/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Unions
public import TopologyByExample.Theorems.AlphaCategory
public import TopologyByExample.Forcing.Nonmeagre.Principles
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Tactic.TypeStar

/-!
# Small hitting subfamilies of nonmeagre families and the first α gap

Use a small family of sets of row labels to upgrade cofinite capture
on infinitely many rows to cofinite capture on all rows. A failure
therefore requires a nonmeagre ideal without any such small family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open TallIdeal

/-- Each nonmeagre family of subsets of the natural numbers has a hitting
subfamily of cardinality strictly below the bounding number. -/
def NonmeagreHittingBelowBounding : Prop :=
  ∀ I : Set (Set ℕ), ¬ IsMeagre (codes I) → ∃ G ⊆ I, #G < boundingNumber ∧ Hitting G

/-- Splitting a sequence simultaneously implies hitting it simultaneously. -/
theorem OmegaSplitting.omegaHitting {K : Set (Set ℕ)} (h : OmegaSplitting K) :
    OmegaHitting K := by
  intro A ha
  obtain ⟨B, hb, hh⟩ := h A ha
  exact ⟨B, hb, fun i ↦ (hh i).1⟩

/-- The simultaneous splitting assertion supplies the required cardinal bound. -/
theorem SmallNonmeagreSplitting.below (h : SmallNonmeagreSplitting)
    (hb : ℵ₁ < boundingNumber) : NonmeagreHittingBelowBounding := by
  intro I hi
  obtain ⟨K, hk, hc, hs⟩ := h I hi
  exact ⟨K, hk, hc.trans_lt hb, hs.omegaHitting.hitting⟩

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- A point in the first gap supplies a nonmeagre ideal with no small hitting
subfamily. In fact it contains the entire double orthogonal of each small part. -/
theorem Selects.obstruction (h : Selects .half x) (hn : ¬ Selects .one x) :
    ∃ I : Set (Set ℕ), Law I ∧ ¬ IsMeagre (codes I) ∧ ClosedBelowBounding I ∧
      ∀ G ⊆ I, #G < boundingNumber → ¬ Hitting G := by
  obtain ⟨s, hs, -, hl, hm, -⟩ := half_not_one_ideal h hn
  have hc := rowIdeal.closedBelowBounding hs
  refine ⟨_, hl, hm, hc, fun G hg hG hh ↦ hl.proper ?_⟩
  rw [hc.full hg hG hh]
  exact mem_univ _

/-- The small hitting assertion, restricted to nonmeagre families, closes
the first gap at each point. -/
theorem Selects.one_of_half_of_nonmeagre (h : Selects .half x)
    (hp : NonmeagreHittingBelowBounding) : Selects .one x := by
  apply one_iff_full.mpr
  intro s hs hd
  obtain ⟨G, hg, hG, hh⟩ := hp _ (half_iff_nonmeagre.mp h s hs hd)
  exact (rowIdeal.closedBelowBounding hs).full hg hG hh

/-- The small hitting assertion for nonmeagre families implies the universal
implication from α₁.₅ to α₁. -/
theorem one_of_half_of_nonmeagre (hp : NonmeagreHittingBelowBounding)
    (h : Space .half X) : Space .one X :=
  ⟨fun x ↦ Selects.one_of_half_of_nonmeagre (h.out x) hp⟩

end TopologyByExample.Alpha
