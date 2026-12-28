/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalScattered
public import TopologyByExample.Theorems.DeltaRothberger
public import TopologyByExample.Theorems.ProjectiveScattered
public import TopologyByExample.Theorems.FunctionallyCountableRothberger
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.RothbergerCompact
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Operators.StrategicMenger

/-!
# Selection principles and compact subsets of spaces with small diagonals

A small diagonal makes a compact scattered Hausdorff subspace countable.
The selection hypotheses below supply the scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem scattered_of_delta [CompactSpace X] [T2Space X]
    (hd : GerlitsNagyDelta X) : ScatteredSpace X :=
  ScatteredSpace.of_compact_rothberger (hd.rothberger inferInstance)

/-- A Cantor copy in a weak Hausdorff space is closed and cannot inherit δ. -/
theorem ContainsCantorSet.not_delta [WeakHausdorffSpace X] (hc : ContainsCantorSet X) :
    ¬ GerlitsNagyDelta X := by
  obtain ⟨f, hf⟩ := hc
  intro hd
  exact not_scattered_cantor (scattered_of_delta
    (hd.of_isInducing hf.isInducing (WeakHausdorffSpace.isClosed_range hf.continuous)))

/-- Weak Hausdorff separation suffices to exclude a Cantor copy in a Rothberger space. -/
theorem ContainsCantorSet.not_rothberger_of_weakHausdorff
    [WeakHausdorffSpace X] (hc : ContainsCantorSet X) :
    ¬ Wins .point .one .sequence X := by
  obtain ⟨f, hf⟩ := hc
  intro hr
  have he : IsClosedEmbedding f := ⟨hf, WeakHausdorffSpace.isClosed_range hf.continuous⟩
  exact not_scattered_cantor (ScatteredSpace.of_compact_rothberger (SumMenger.closed he hr))

/-- With Gδ points, KC separation suffices for countability of compact δ subspaces. -/
theorem CompactSetsCountable.of_delta [KCSpace X] (hd : GerlitsNagyDelta X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have he := (KCSpace.isClosed_of_isCompact K hk).isClosedEmbedding_subtypeVal
  have h := hd.of_isInducing he.isEmbedding.isInducing he.isClosed_range
  have ht := gdeltaPoints_of_injective he.continuous he.injective hg
  exact countable_coe_iff.mp (countable_univ_iff.mp
    (RothbergerCompact.countable (h.rothberger inferInstance) ht isCompact_univ))

namespace SmallDiagonal

private theorem compact_sets_countable [T2Space X] (h : SmallDiagonal X)
    (hs : ∀ K : Set X, IsCompact K → ScatteredSpace K) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have := hs K hk
  exact countable_coe_iff.mp (h.of_injective continuous_subtypeVal
    (Subtype.val_injective (p := (· ∈ K)))).countable_of_scattered

/-- The Gerlits–Nagy δ property gives scattered compacta in Hausdorff spaces. -/
theorem compactSetsCountable_of_delta [T2Space X] (h : SmallDiagonal X)
    (hd : GerlitsNagyDelta X) : CompactSetsCountable X := by
  refine compact_sets_countable h fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  have he := hk.isClosed.isClosedEmbedding_subtypeVal
  exact scattered_of_delta (hd.of_isInducing he.isEmbedding.isInducing he.isClosed_range)

/-- A compact subspace inherits Rothberger selection because it is closed. -/
theorem compactSetsCountable_of_rothberger [T2Space X] (h : SmallDiagonal X)
    (hr : Wins .point .one .sequence X) : CompactSetsCountable X := by
  refine compact_sets_countable h fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  exact ScatteredSpace.of_compact_rothberger
    (SumMenger.closed hk.isClosed.isClosedEmbedding_subtypeVal hr)

/-- In functionally Hausdorff spaces projective Rothberger selection suffices. -/
theorem compactSetsCountable_of_projectivelyRothberger [FunctionallyHausdorffSpace X]
    (h : SmallDiagonal X) (hr : ProjectivelyRothberger X) : CompactSetsCountable X :=
  compact_sets_countable h fun _ hk ↦ hr.compact_scattered hk

end SmallDiagonal

end TopologyByExample
