/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Spaces.SuslinProperties
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The positive consistency direction of Tall's question G4

The Souslin line obtained from a binary Souslin tree witnesses TBE-OP-2949.
It is already nonseparable as a whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- A Souslin line is a first-countable, hereditarily normal Hausdorff ccc space
that fails hereditary separability. -/
theorem tallG4_of_binarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    CardinalInvariantsAndPartitions.TallFirstCountableT5CccNotHereditarilySeparableZfc := by
  refine ⟨SuslinLine.Space h, inferInstance, inferInstance, inferInstance,
    SuslinLine.firstCountableTopology h, ?_, ?_⟩
  · refine csSup_le' ?_
    rintro κ ⟨U, hu, hd, rfl⟩
    exact Cardinal.le_aleph0_iff_set_countable.mpr (SuslinLine.countableChainCondition h U hu hd)
  · intro hs
    exact SuslinLine.not_separableSpace h CompactHausdorff.hereditarilySeparable_separable

end TopologyByExample.OpenProblems.Solutions
