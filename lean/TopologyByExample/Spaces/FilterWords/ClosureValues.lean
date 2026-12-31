/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.ClosureSelections
public import TopologyByExample.Theorems.FilterWords.Involution
public import TopologyByExample.Theorems.FilterWords.Refinements
public import TopologyByExample.Theorems.FilterWords.GridWords
public import TopologyByExample.Theorems.FilterWords.Size
public import TopologyByExample.Theorems.FilterWords.Games
public import Mathlib.Analysis.Real.Cardinality

/-!
# The countable-closure tree over the unit interval

This homogeneous anticompact tree has countable π-character,
but no point is a countable intersection of open sets.
Its Pytkeev networks coexist with uncountable fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

open Cardinal hiding univ

/-- Finite words in the unit interval. At any word, the omitted
child labels may have at most countable closure. -/
abbrev ClosureWords := Tree (countableClosure unitInterval)

namespace ClosureWords

local instance : Uncountable unitInterval := by
  rw [← aleph0_lt_mk_iff,mk_unitInterval]
  exact aleph0_lt_continuum

/-- Cardinality of the countable-closure tree. -/
theorem card : #ClosureWords = 𝔠 := (mk_tree _).trans mk_unitInterval

/-- Under CH the cardinality is the first uncountable cardinal. -/
theorem aleph_one_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #ClosureWords = ℵ₁ := card.trans h

/-- Conversely, cardinality ℵ₁ would imply CH. -/
theorem not_aleph_one (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #ClosureWords ≠ ℵ₁ :=
  fun he ↦ h (card.symm.trans he)

/-- Countable exceptions suffice to code a base. -/
theorem weight : WeightAtMostContinuum ClosureWords :=
  weight_le CountableClosure.cocountable_le mk_unitInterval.le

/-- The first level witnesses failure of the small diagonal property. -/
theorem diagonal : ¬ SmallDiagonal ClosureWords :=
  not_small_diagonal CountableClosure.cocountable_le

/-- Arbitrary ordered pairs of distinct words can be matched. -/
theorem homogeneous : StronglyTwoHomogeneousSpace ClosureWords :=
  strongly_two_homogeneous CountableClosure.omits

/-- The star neighbourhoods supply a monotone normality operator. -/
theorem monotone : MonotonicallyNormalSpace ClosureWords :=
  monotonically_normal CountableClosure.omits

/-- Every subspace admits disjoint open refinements. -/
theorem hereditary : HereditarilyParacompactSpace ClosureWords :=
  hereditarily_paracompact CountableClosure.omits

/-- The tree admits a fixed-point-free involution. -/
theorem fixed : ¬ HomeomorphismFixedPointProperty ClosureWords :=
  no_fixed_point_property CountableClosure.omits

/-- Sequential compactness of the interval rules out infinite
compact subsets of the tree. -/
theorem anti : AnticompactSpace ClosureWords := anticompact CountableClosure.no_limit

/-- The alphabet has a countable dense subset. -/
theorem pi : CountablePiCharacter ClosureWords := CountableClosure.pi_character

/-- Countably many omitted sets still miss a label. -/
theorem almost : AlmostPSpace ClosureWords :=
  almost_p (countably_centred CountableClosure.cocountable_le)

/-- No word is a countable intersection of open sets. -/
theorem no_gdelta (s : ClosureWords) : ¬ IsGδ ({s} : Set ClosureWords) :=
  no_gdelta_point (countably_centred CountableClosure.cocountable_le) s

/-- A countable base for the alphabet provides the Pytkeev property. -/
theorem pytkeev : PytkeevSpace ClosureWords := CountableClosure.pytkeev

/-- Shrinking neighbourhoods in the alphabet obstruct fan tightness. -/
theorem fan : ¬ FanTightness .fin ClosureWords := CountableClosure.not_fan

/-- Finite ancestry gives the delta property. -/
theorem delta : DeltaSetSpace ClosureWords := delta_space

/-- Full history suffices even for single choices. -/
theorem strategic_rothberger : CoverGames.Wins .point .one .history ClosureWords :=
  strategic CountableClosure.cocountable_le

/-- Remembering just the last two covers fails even for finite choices. -/
theorem not_two : ¬ CoverGames.Wins .point .fin .two ClosureWords :=
  not_two_markov_of_noLimit CountableClosure.no_limit

end ClosureWords

end TopologyByExample.FilterTree
