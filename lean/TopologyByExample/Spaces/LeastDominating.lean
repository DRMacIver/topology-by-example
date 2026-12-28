/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CohenAndRandomTopology
import TopologyByExample.Theorems.TinyBundle014

/-!
# A dominating family of minimum cardinality

A set dominating the Baire space in the eventual order is never Menger.
Taking one of least size separates cardinality restrictions from covering
properties when the dominating number is small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.LeastDominating

open CardinalCharacteristics

/-- A dominating family in Baire space of minimum size. -/
noncomputable def family : Set (ℕ → ℕ) := exists_dominating_cardinal_eq.choose

/-- The family with the subspace topology. -/
abbrev Space := ↥family

/-- The inclusion has dominating range. -/
theorem dominating : IsDominating family := exists_dominating_cardinal_eq.choose_spec.1

/-- The size of our subspace is the dominating number. -/
theorem size : #Space = dominatingNumber := exists_dominating_cardinal_eq.choose_spec.2

/-- The least dominating family fails the Menger property. -/
theorem not_menger : ¬ CoverGames.Wins .point .fin .sequence Space :=
  fun h ↦ SelectionPrinciples.not_menger_of_dominating dominating
    (CohenAndRandomTopology.selectionMenger_of_coverGames h)

/-- The space is infinite even if its cardinality is strictly below the continuum. -/
instance infinite : Infinite Space := by
  refine aleph0_le_mk_iff.mp ?_
  rw [size]
  exact (aleph0_le_aleph 1).trans (aleph_one_le_boundingNumber.trans
    boundingNumber_le_dominatingNumber)

/-- The space realises the least uncountable cardinal precisely in this case. -/
theorem size_aleph_one : #Space = aleph 1 ↔ dominatingNumber = aleph 1 := by
  rw [size]

/-- If the dominating number is ℵ₁ but CH fails, this is a small subspace. -/
theorem small (hd : dominatingNumber = aleph 1) (hc : ¬ continuum.{0} = aleph 1) :
    #Space < continuum := by
  rw [size, hd]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm hc)

/-- Under CH its size is the continuum. -/
theorem not_small (hc : continuum.{0} = aleph 1) : ¬ #Space < continuum := by
  rw [size, (bounding_dominating_eq_of_ch hc).2]
  exact lt_irrefl _

end TopologyByExample.LeastDominating
