/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InducedLabels
public import TopologyByExample.Theorems.EventualCount
public import TopologyByExample.Theorems.EventualOrder
public import TopologyByExample.Theorems.EventualMotion
public import TopologyByExample.Theorems.EventualLocal
public import TopologyByExample.Theorems.LabelQuotient

/-!
# A homogeneous aspherical acyclic space with torsion in its fundamental group

The induced group acts by simultaneous translation on eventually constant
labels. The quotient is homogeneous and has acyclic integral chains in
positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EventualInduced

open InducedLabels EventualLabels

/-- Eventually constant labels on even indices, modulo simultaneous left translation. -/
abbrev Space := EventualLabels.Space G

/-- The identity label gives a point. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- Each representative is specified by a finite prefix and a final label. -/
theorem countable : Countable Space := by
  have := InducedLabels.countable
  exact EventualLabels.countable

/-- There are only countably many single-entry tests. -/
theorem secondCountable : SecondCountableTopology Space := by
  have := InducedLabels.countable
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

/-- The generators of the induced group suffice. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  InducedLabels.fg_fundamentalGroup fundamentalGroup

/-- The conditional involution survives in the fundamental group. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact InducedLabels.not_torsionFree fundamentalGroup

attribute [local instance] pathConnected aspherical

/-- The action on the labels gives an acyclic classifying space. -/
theorem acyclic : AcyclicSpace Space := InducedLabels.acyclic fundamentalGroup

end TopologyByExample.EventualInduced
