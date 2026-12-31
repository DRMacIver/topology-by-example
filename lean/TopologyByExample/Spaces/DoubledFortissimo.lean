/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestsWithOrigins
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Paracompactness

/-!
# The Fortissimo space with doubled limit

Replace the single nonisolated point of the Fortissimo space on ℝ by two.
Countable sets remain closed, but no regular open set distinguishes the two tips.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DoubledFortissimo

/-- Two Fortissimo spaces on the reals identified on all their isolated points. -/
abbrev Space := WithOrigins (Fortissimo ℝ) Fortissimo.point Bool

/-- Every countable set has closed trace in both sheets. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  let : CountableSetsClosed (Fortissimo ℝ) := Fortissimo.countableSetsClosed
  exact WithOrigins.countableSetsClosed

/-- Paracompactness survives the finite split. -/
theorem paracompactSpace : ParacompactSpace Space := by
  have : CountablyParacompactSpace (Fortissimo ℝ) :=
    countablyParacompactSpace_of_isCountablyCompact
      (K := {Fortissimo.point}) isCompact_singleton.isCountablyCompact
      fun _ h ↦ Fortissimo.isOpen_of_point_notMem (Ne.symm h)
  let : ParacompactSpace (Fortissimo ℝ) :=
    paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact WithOrigins.paracompactSpace

/-- Any regular open neighbourhood of either tip must contain both. -/
theorem not_semiHausdorff : ¬SemiHausdorffSpace Space := by
  have : (𝓝[≠] (Fortissimo.point : Fortissimo ℝ)).NeBot := by
    by_contra h
    rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at h
    apply not_countable_univ (α := ℝ)
    simpa using Fortissimo.isOpen_iff.mp h rfl
  exact WithOrigins.not_semiHausdorff

end TopologyByExample.DoubledFortissimo
