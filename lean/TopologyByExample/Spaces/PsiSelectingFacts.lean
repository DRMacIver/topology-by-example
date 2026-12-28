/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.PsiBranchMap
public import TopologyByExample.Spaces.PsiSelectingSet
public import TopologyByExample.Spaces.RealExtensions

/-!
# Submetrizability of branch spaces and a family of size 𝔱

Every family of branches gives a submetrizable Ψ-space.
The space of the selected family has size exactly the tower number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.PsiPartitions

/-- Binary branch spaces are submetrizable even for arbitrary sets of branches. -/
theorem branches.submetrizable (X : Set Bits) : SubmetrizableSpace (branches X).Space := by
  obtain ⟨f, hf, hi⟩ := branches.continuous_injection X
  exact RealExtension.submetrizableSpace_of_continuous_injective hf hi

/-- The Ψ-space of the chosen branches. -/
abbrev SelectingSpace : Type := (branches selectingSet).Space

/-- Adding the countable set of nodes does not increase the cardinal. -/
theorem selectingSpace_size : #SelectingSpace = towerNumber :=
  ((branches selectingSet).cardinality_of_uncountable selectingSet_uncountable).trans
    selectingSet_size

/-- The first uncountable cardinal is attained precisely when 𝔱 is that cardinal. -/
theorem selectingSpace_aleph : #SelectingSpace = ℵ₁ ↔ towerNumber = ℵ₁ := by
  rw [selectingSpace_size]

/-- The continuum is attained precisely when 𝔱 is the continuum. -/
theorem selectingSpace_c : #SelectingSpace = 𝔠 ↔ towerNumber = 𝔠 := by
  rw [selectingSpace_size]

/-- The family is small precisely when 𝔱 is small. -/
theorem selectingSpace_small : #SelectingSpace < 𝔠 ↔ ¬towerNumber = 𝔠 := by
  rw [selectingSpace_size]
  exact ⟨ne_of_lt, lt_of_le_of_ne towerNumber_le_continuum⟩

end TopologyByExample.PsiPartitions
