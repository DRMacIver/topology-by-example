/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionLuzinHome
public import TopologyByExample.Spaces.DeletionRefinements
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Refinements

/-!
# Covering properties of the condensed Luzin set with countable deletions

The countable-deletion refinement of the condensed generic Luzin set
has a coarser metrizable topology. Under CH it is k-Rothberger, but it
is neither countably metacompact nor subparacompact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.CondensedLuzinDeletion

open CoverGames

/-- The original metric topology on the condensed set is coarser. -/
theorem submetrizable : SubmetrizableSpace CondensedLuzinDeletion :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_forget injective_forget

/-- Pull back the diagonal in the original metric topology. -/
theorem gdeltaDiagonal : IsGδ (diagonal CondensedLuzinDeletion) :=
  gdeltaDiagonal_of_injective continuous_forget injective_forget isClosed_diagonal.isGδ

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- Countable sets are closed, so compact tests and finite tests agree. -/
theorem kRothberger : Wins .compact .one .sequence CondensedLuzinDeletion := by
  apply (wins_iff deletionHomeomorph).mpr
  have h := (wins_iff deletionHomeomorph).mp (omegaRothberger hCH)
  exact Classical.byContradiction (ForbiddenTriples.k13_2 _ CountableDeletion.anticompactSpace h)

/-- A Markov Menger strategy is impossible on this uncountable refinement. -/
theorem not_markovMenger : ¬Wins .point .fin .current CondensedLuzinDeletion := by
  have : Uncountable CondensedGenericLuzin :=
    ⟨(CondensedGenericLuzin.isLuzinSet hCH).not_countable_type⟩
  exact fun h ↦ CountableDeletion.not_markovMenger ((wins_iff deletionHomeomorph).mp h)

/-- A countable dense set of the metric topology obstructs both covering properties. -/
theorem covering_failures : ¬CountablyMetacompactSpace CondensedLuzinDeletion ∧
    ¬SubparacompactSpace CondensedLuzinDeletion := by
  have := CondensedGenericLuzin.nonempty hCH
  have := CondensedGenericLuzin.baireSpace hCH
  obtain ⟨hm, hs⟩ := CountableDeletion.covering_failures original_crowded
  exact ⟨fun h ↦ hm ((Homeomorph.countablyMetacompactSpace_iff deletionHomeomorph).mp h),
    fun h ↦ hs ((Homeomorph.subpara_iff deletionHomeomorph).mp h)⟩

/-- The condensed deletion does not have a base of regular open sets. -/
theorem not_semiregular : ¬SemiregularSpace CondensedLuzinDeletion := by
  have : Uncountable CondensedGenericLuzin :=
    ⟨(CondensedGenericLuzin.isLuzinSet hCH).not_countable_type⟩
  have := CountableDeletion.tight (X := CondensedGenericLuzin)
  exact fun h ↦ CountableDeletion.not_semiregular
    ((Homeomorph.semiregularSpace_iff deletionHomeomorph).mp h)

/-- Even countably many zero-dimensional subspaces cannot cover the refinement. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace CondensedLuzinDeletion := by
  have : Uncountable CondensedGenericLuzin :=
    ⟨(CondensedGenericLuzin.isLuzinSet hCH).not_countable_type⟩
  have := CountableDeletion.tight (X := CondensedGenericLuzin)
  exact fun h ↦ CountableDeletion.not_countableDimensional
    ((Homeomorph.countableDimensionalSpace_iff deletionHomeomorph).mp h)

/-- A countable dense set of the metric topology is closed without being a Gδ. -/
theorem not_gdeltaSpace : ¬GDeltaSpace CondensedLuzinDeletion := by
  have := CondensedGenericLuzin.nonempty hCH
  have := CondensedGenericLuzin.baireSpace hCH
  exact fun h ↦ CountableDeletion.not_gdeltaSpace original_crowded
    ((GDeltaSpace.invariant deletionHomeomorph).mp h)

/-- The original clopen basis still separates distinct points. -/
theorem totallySeparated : TotallySeparatedSpace CondensedLuzinDeletion := by
  have := CondensedGenericLuzin.zeroDimensionalSpace hCH
  exact (Homeomorph.totallySeparatedSpace_iff deletionHomeomorph).mpr
    CountableDeletion.totallySeparated

/-- Extremal disconnection would force discreteness of the coarser metric topology. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected CondensedLuzinDeletion := by
  have := CondensedGenericLuzin.nonempty hCH
  have := CondensedGenericLuzin.baireSpace hCH
  exact fun h ↦ CountableDeletion.not_extremallyDisconnected
    (CountableDeletion.large_open original_crowded)
    ((Homeomorph.extremallyDisconnected_iff deletionHomeomorph).mp h)

/-- A pseudocompact refinement would force compactness of the uncountable
Luzin subset in its original metric topology. -/
theorem not_pseudocompact : ¬PseudocompactSpace CondensedLuzinDeletion := by
  have hn : ¬CompactSpace CondensedGenericLuzin := by
    intro _
    have hL := CondensedGenericLuzin.isLuzinSet hCH
    exact hL.not_countable_type (countable_univ_iff.mp
      (LuzinRealSubsets.compact_countable hL isCompact_univ))
  exact fun h ↦ CountableDeletion.not_pseudocompact hn
    ((Homeomorph.pseudocompactSpace_iff deletionHomeomorph).mp h)

end TopologyByExample.CondensedLuzinDeletion
