/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
public import TopologyByExample.Axioms.Independence.DiamondStatGch

/-!
# Under `♢` for stationary systems and GCH, closed discrete sets of normal first-countable spaces
are `G_δ`

Tall's account (Handbook of Set-Theoretic Topology, Chapter 15, Theorem 2.6) of the theorem that
`V = L` makes normal spaces of character at most `𝔠` collectionwise Hausdorff uses only
Fleissner's diamond for stationary systems (regular cardinals) and GCH (singular cardinals of
uncountable cofinality). The main library proves the first-countable case
(`TopologyByExample.FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch`). A separated closed
discrete set in a first-countable `T₁` space is a `G_δ`, so the statement of TBE-OP-2109 holds in
any model of `♢` for stationary systems and GCH (certified by
`TopologyByExample.Forcing.diamondStatGchConsistentWithZFC`).

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TallFirstCountableNormalCwh

/-- TBE-OP-2109: under `♢` for stationary systems and GCH, every closed discrete subset of a
normal first-countable `T₁` space is a `G_δ`-set. -/
theorem op2109 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    EncyclopediaAndHandbook.MaNotChNormalFirstCountableClosedDiscreteGDelta := by
  intro X _ _ _ _ D hDc hDd
  exact (FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2 hDc hDd).isGδ

end TopologyByExample.OpenProblems.Solutions.TallFirstCountableNormalCwh
