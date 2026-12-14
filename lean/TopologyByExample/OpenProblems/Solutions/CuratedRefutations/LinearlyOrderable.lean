/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SmallClasses

/-!
# Linearly ordered spaces: sequential discreteness and total separation

A sequentially discrete linearly ordered space is a P-space, hence zero-dimensional, totally
separated and (being `T₁`) anticompact. An extremally disconnected Hausdorff space and an
anticompact `T₁` space are sequentially discrete, so both hypotheses lead to the same
conclusions for linearly ordered spaces.

A totally disconnected linearly ordered space is totally separated, and so is a linearly ordered
space that is meagre in itself. A connected space that is totally disconnected has at most one
point, and a nonempty such space has an isolated point and is therefore not meagre in itself.
So a connected linearly ordered space (for instance a contractible or simply connected one, or one
with the fixed-point property) is of the second category.

This answers the following questions of the catalogue negatively, with no set-theoretic
hypothesis: TBE-OP-8116, 8330 (extremally disconnected linearly ordered spaces); 8315, 8327,
8375, 8588, 9372 (anticompact linearly ordered spaces); 8385 (sequentially discrete linearly
ordered spaces); 10469, 7611, 7626, 7917 (linearly ordered spaces of the first category); 10603,
10860 (scattered or totally disconnected linearly ordered spaces).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable

open FrontierMined

/-! ### Sequentially discrete linearly ordered spaces -/

/-- TBE-OP-8330. An extremally disconnected linearly ordered space is a P-space. -/
theorem disproved8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8116. An extremally disconnected linearly ordered space is anticompact. -/
theorem disproved8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  have := SequentiallyDiscreteSpace.pSpace_of_orderTopology (X := X)
  exact h anticompactSpace_of_pSpace_of_t1Space

/-- TBE-OP-9372. An anticompact linearly ordered space is a P-space. -/
theorem disproved9372 : ¬ Curated100Frontier9372 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8588. An anticompact linearly ordered space is zero-dimensional. -/
theorem disproved8588 : ¬ Curated100Frontier8588 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8375. An anticompact linearly ordered space is totally separated. -/
theorem disproved8375 : ¬ Curated100Frontier8375 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8327. An anticompact linearly ordered space is totally disconnected. -/
theorem disproved8327 : ¬ Curated100Frontier8327 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8315. An anticompact linearly ordered space has a countable dispersion set. -/
theorem disproved8315 : ¬ Curated100Frontier8315 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8385. A sequentially discrete linearly ordered space has a countable dispersion set. -/
theorem disproved8385 : ¬ Curated100Frontier8385 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-! ### Total separation and category -/

/-- TBE-OP-10860. A totally disconnected linearly ordered space is totally separated. -/
theorem disproved10860 : ¬ Curated100Frontier10860 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10603. A scattered linearly ordered space is totally separated. -/
theorem disproved10603 : ¬ Curated100Frontier10603 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10469. A linearly ordered space of the first category has a countable dispersion
set. -/
theorem disproved10469 : ¬ Curated100Frontier10469 := by
  rintro ⟨X, _, ⟨o, ho⟩, h, hm⟩
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact h inferInstance

/-- A nonempty preconnected linearly ordered space is of the second category. -/
private theorem not_isMeagre_univ {X : Type} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [Nonempty X] : ¬ IsMeagre (Set.univ : Set X) := by
  intro hm
  have := totallySeparatedSpace_of_isMeagre_univ hm
  have := discreteTopology_of_preconnectedSpace (X := X)
  obtain ⟨x⟩ := ‹Nonempty X›
  have : HasIsolatedPoint X := ⟨⟨x, isOpen_discrete _⟩⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint hm

/-- TBE-OP-7611. A contractible linearly ordered space is of the second category. -/
theorem disproved7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_contractible (X := X)
  have := PolishSpaces.contractible_pathPreconnected (X := X)
  exact hm not_isMeagre_univ

/-- TBE-OP-7626. A simply connected linearly ordered space is of the second category. -/
theorem disproved7626 : ¬ Curated100Frontier7626 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hm⟩
  have := CWComplexes.simplyConnected_connected (X := X)
  exact hm not_isMeagre_univ

/-- TBE-OP-7917. A linearly ordered space with the fixed-point property is of the second
category. -/
theorem disproved7917 : ¬ Curated100Frontier7917 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_fixedPointProperty (X := X)
  have := PolishSpaces.fixedPointProperty_preconnected (X := X)
  exact hm not_isMeagre_univ

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable
