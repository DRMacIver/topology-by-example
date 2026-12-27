/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionTransfers
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.Theorems.LocalHausdorffBumps
import TopologyByExample.Theorems.Paracompactness

/-!
# Submetrizability and bounded functions

The identity into the original topology witnesses submetrizability.
Boundedness of continuous functions is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem submetrizable [MetrizableSpace X] : SubmetrizableSpace (Space X κ) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_toBase toBase.injective

theorem pseudocompact [CompactSpace X] : PseudocompactSpace (Space X κ) := by
  refine pseudo_iff.mpr ⟨fun f ↦ ?_⟩
  have hc := isCompact_range f.continuous
  exact ⟨hc.bddAbove, hc.bddBelow⟩

theorem not_pseudocompact [T2Space X] [RegularSpace X] [LindelofSpace X]
    (hn : ¬CompactSpace X) : ¬PseudocompactSpace (Space X κ) := by
  intro hp
  have := pseudo_iff.mp hp
  have := LocallyHausdorffSpace.of_t2 (X := X)
  exact hn LocallyHausdorffSpace.compact_of_pseudocompact

end TopologyByExample.ThinDeletion
