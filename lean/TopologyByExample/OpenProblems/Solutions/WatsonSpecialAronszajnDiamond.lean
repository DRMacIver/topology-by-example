/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.SpecialAronszajnCountablyParacompact

/-!
# Watson: under `♢`, special Aronszajn trees are not countably paracompact

Watson showed that `♢_S` for every stationary `S ⊆ ω₁` implies that no special Aronszajn tree is
countably paracompact in the tree topology. The main library proves this from Fleissner's `♢` for
stationary systems
(`SpecialAronszajn.not_countablyParacompactSpace_of_diamondStat`), which proves the statement of
TBE-OP-2576 in a model of that principle, certified by
`TopologyByExample.Forcing.diamondForStationarySystemsIndependentOfZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.WatsonSpecialAronszajnDiamond

open TopologyByExample.OrdinalCombinatorics

/-- TBE-OP-2576: under `♢` for stationary systems, no special Aronszajn tree is countably
paracompact. -/
theorem op2576 (h : DiamondForStationarySystems) :
    Opit1SetTheoretic.WatsonSpecialAronszajnTreeNotCountablyParacompact := by
  intro T _ _ ht hmono hpred hlin hlev hspec htop
  exact SpecialAronszajn.not_countablyParacompactSpace_of_diamondStat h ht hmono hpred hlin hlev
    hspec htop

end TopologyByExample.OpenProblems.Solutions.WatsonSpecialAronszajnDiamond
