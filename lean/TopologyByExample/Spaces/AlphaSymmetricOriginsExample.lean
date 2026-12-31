/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetricOriginsTest
public import TopologyByExample.Spaces.AlphaSymmetricExample

/-!
# Lines with labelled origins

The almost-disjoint labelling gives a family of lines which is symmetrizable,
Fréchet–Urysohn, coherent and hyperconnected, with α₄ and without α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.LabelledOrigins

/-- The family of lines indexed by the countable labelled space. -/
abbrev Point := OriginLines Slice.origin

/-- The α₄ selection at zero in the labelled space suffices. -/
theorem four : Space .four Point :=
  (OriginLines.space_iff (by nofun)).mpr (Slice.four.out _)

/-- Restrict to the origins to recover the failure of α₃. -/
theorem not_three : ¬Space .three Point := fun h ↦ Slice.not_three_atOrigin (OriginLines.atPoint h)

/-- Dense labelling on each line gives symmetric balls. -/
theorem symmetrizable : Develop.Symmetrizable Point := OriginLines.symmetrizable

/-- The countably many lines provide a countable network. -/
theorem countableNetwork : CountableNetwork Point := OriginLines.countableNetwork

/-- The uniform condition near the origins supplies sequences of points converging
from different lines. -/
theorem frechet : FrechetUrysohnSpace Point := OriginLines.frechet

/-- Each line is σ-compact. -/
theorem sigmaCompact : SigmaCompactSpace Point := OriginLines.sigmaCompact

/-- Compactness on the individual lines combines with a finite exception condition. -/
theorem coherent : CoherentSpace Point := OriginLines.coherent

/-- Every pair of nonempty open sets meets on the origins. -/
theorem hyperconnected : PreirreducibleSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact OriginLines.hyperconnected hi ha

/-- The countably many origins are dense. -/
theorem separable : SeparableSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact ⟨_, countable_range _, OriginLines.dense_origin hi ha⟩

/-- One sequence of origins converges everywhere. -/
theorem not_unique : ¬UniqueSequentialLimitsSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact OriginLines.not_unique hi ha

/-- Cofinite subsets of a suitable set of origins witness failure of well-filteredness. -/
theorem not_wellFiltered : ¬WellFilteredSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact OriginLines.not_wellFiltered hi ha

/-- A countable deletion leaves a nontrivial hyperconnected subspace. -/
theorem not_countableDispersion : ¬HasCountableDispersionSet Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact OriginLines.not_countableDispersion hi ha

/-- The individual lines contain nonconstant paths. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace Point :=
  OriginLines.not_totallyPathDisconnected

/-- A countable family of real lines has size continuum. -/
theorem cardinality : Cardinal.mk Point = Cardinal.continuum := OriginLines.cardinality

end TopologyByExample.Alpha.LabelledOrigins
