/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicLabels
public import TopologyByExample.Theorems.EventualCount
public import TopologyByExample.Theorems.EventualOrder
public import TopologyByExample.Theorems.EventualMotion
public import TopologyByExample.Theorems.EventualLocal
public import TopologyByExample.Theorems.LabelQuotient

/-!
# A homogeneous space with dyadic second homology

Use eventually constant labels in the group of the dyadic double. The
cover is contractible and permutations of the coordinates together with
changes of labels give a transitive action on the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EventualDyadic

open DyadicLabels EventualLabels

/-- Eventually constant labels on even indices, modulo simultaneous left translation. -/
abbrev Space := EventualLabels.Space G

/-- The identity label gives a point. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- Each representative is specified by a finite prefix and a final label. -/
theorem countable : Countable Space := by
  have := DyadicLabels.countable
  exact EventualLabels.countable

/-- There are only countably many single-entry tests. -/
theorem secondCountable : SecondCountableTopology Space := by
  have := DyadicLabels.countable
  exact EventualLabels.secondCountable

/-- Normalise the eventual label and truncate to a common tail. -/
theorem ultraconnected : UltraconnectedSpace Space := EventualLabels.ultraconnected

/-- Changes of positions and labels act transitively. -/
theorem homogeneous : HomogeneousSpace Space := EventualLabels.homogeneous

/-- A finite set of prescribed labels can be held fixed during contraction. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  EventualLabels.localContractible

/-- Project paths from the contractible cover. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := contractible (G := G)
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- The orbit space is path connected. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- The cover is contractible. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- Lifting loops identifies the fundamental group with the label group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.group_of_cover quotient_covering contractible x

attribute [local instance] pathConnected aspherical

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  DyadicLabels.fg fundamentalGroup

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  DyadicLabels.torsionFree fundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space :=
  DyadicLabels.trivialFirst fundamentalGroup

theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  DyadicLabels.torsionFreeHomology fundamentalGroup

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  DyadicLabels.infinite fundamentalGroup

theorem finiteRational : IndependentProjection.FiniteRationalHomology Space :=
  DyadicLabels.finiteRational fundamentalGroup

end TopologyByExample.EventualDyadic
