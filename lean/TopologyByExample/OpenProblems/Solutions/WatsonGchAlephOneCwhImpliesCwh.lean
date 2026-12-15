/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStatGch
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular

/-!
# Under `♢` for stationary systems and GCH, first-countable normal spaces are collectionwise
Hausdorff

Under Fleissner's diamond for stationary systems and GCH every closed discrete set of a
first-countable normal `T₁` space is point-separated
(`TopologyByExample.FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch`), so such a space is
collectionwise Hausdorff whether or not it is `ℵ₁`-collectionwise Hausdorff. This proves the
statement of TBE-OP-2571 in any model of those two principles, certified by
`TopologyByExample.Forcing.diamondStatGchConsistentWithZFC` (both hold in `L`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.WatsonGchAlephOneCwhImpliesCwh

/-- TBE-OP-2571: under `♢` for stationary systems and GCH, every normal first-countable `T₁` space
is collectionwise Hausdorff, in particular if it is `ℵ₁`-collectionwise Hausdorff. -/
theorem op2571 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    Opit1SetTheoretic.WatsonGchNormalFcAlephOneCwhImpliesCwh := by
  intro X _ _ _ _ _ D hDc hDd
  obtain ⟨U, hU, hdisj⟩ :=
    FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2 hDc hDd
  exact ⟨fun x ↦ U x, fun x ↦ hU x x.property,
    fun x y hxy ↦ hdisj x.property y.property (Subtype.val_injective.ne hxy)⟩

end TopologyByExample.OpenProblems.Solutions.WatsonGchAlephOneCwhImpliesCwh
