/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoKCantor
public import TopologyByExample.Theorems.AlphaTwoKProduct
public import TopologyByExample.Spaces.AlphaTwoTowerRamsey
public import TopologyByExample.Spaces.AlphaTwoGroup

/-!
# Two countable precompact groups fail k-Menger

The nonarchimedean obstruction applies to both countable Boolean
groups separating adjacent α-properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactTails

open CoverGames

universe u


open Cardinal CardinalCharacteristics OpenProblems.Solutions.OkunevProduct

/-- The countable Ramsey group fails k-Menger. -/
theorem ramsey (h : pseudoIntersectionNumber = continuum) :
    ¬ Wins .compact .fin .sequence (RamseyGroup.Carrier h) := by
  have := of_product (RamseyGroup.eval h) (RamseyGroup.embedding h).isInducing
  exact fun hk ↦ RamseyGroup.not_alpha_two h (half_two (one_half (one_of_countable hk)))

/-- Okunev's group on the sparse tower fails k-Menger. -/
theorem sparse (h : continuum.{0} = aleph 1) :
    ¬ Wins .compact .fin .sequence (TowerGroup.Carrier h) := by
  have := of_product (Hgrp (TowerGroup.base h)).subtype IsInducing.subtypeVal
  exact fun hk ↦ TowerGroup.not_alpha_half h (one_half (one_of_countable hk))

end TopologyByExample.Alpha.CompactTails
