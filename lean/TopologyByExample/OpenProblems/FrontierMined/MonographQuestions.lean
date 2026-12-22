/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Existence questions shared by the monographs

Each assertion asks for a single space. A negative answer excludes every profile
with the indicated signs. For a one-sided question the catalogue specifies which
consistency direction is needed, always relative to this existential statement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Countable dispersion and dimension above one in a path connected Polish space. -/
def PolishObstructionRowMUA11590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.DimAtMostOneSpace X)

/-- A homogeneous infinite-dimensional Polish space of weak infinite dimension. -/
def PolishObstructionRowMUA11591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Countable dispersion beyond countable dimension in a weakly infinite-dimensional Polish space.
-/
def PolishObstructionRowMUA11592 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- A rigid nowhere locally compact Polish space with fixed points and a nontrivial continuum. -/
def PolishObstructionRowMUA11593 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.PunctiformSpace X) ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X

/-- A connected punctiform Polish space without countable dispersion or dense set matching. -/
def PolishObstructionRowMUA11594 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    PreconnectedSpace X ∧
    TopologyByExample.PunctiformSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Fixed points in a noncompact locally compact path connected Polish space. -/
def PolishObstructionRowMUA11595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompactSpace X) ∧
    LocallyCompactSpace X

/-- Unbounded dimension in a totally path disconnected σ-compact Polish space. -/
def PolishObstructionRowMUA11596 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
    TopologyByExample.CountableDimensionalSpace X

/-- Dense set matching without paths or total separation in a Polish space. -/
def PolishObstructionRowMUA11597 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X

/-- A compact contractible locally connected Polish space with a fixed-point-free map. -/
def PolishObstructionRowMUA11598 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    CompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    LocallyConnectedSpace X

/-- Fixed points on a noncompact totally path disconnected σ-compact Polish space. -/
def PolishObstructionRowMUA11599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompactSpace X) ∧
    SigmaCompactSpace X

/-- A locally connected homogeneous Polish space without countable dense homogeneity. -/
def PolishObstructionRowMUA11600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Countable dispersion and dimension above one in a locally connected Polish space. -/
def PolishObstructionRowMUA11601 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.DimAtMostOneSpace X)

/-- A compact countable dense homogeneous space of unbounded countable dimension. -/
def PolishObstructionRowMUA11602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
    TopologyByExample.CountableDimensionalSpace X ∧
    CompactSpace X

/-- Fixed points and local connectedness beyond countable dimension in a Polish space. -/
def PolishObstructionRowMUA11603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Countable dispersion and fixed points on a space containing continua but no nonconstant paths.
-/
def PolishObstructionRowMUA11604 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.PunctiformSpace X) ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.FixedPointProperty X

/-- A σ-compact Polish space of dimension one with dense set matching and no countable dispersion
set. -/
def PolishObstructionRowMUA11605 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    SigmaCompactSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.DimAtMostOneSpace X

/-- A homogeneous connected Polish space without nonconstant paths or the fixed-point property. -/
def PolishObstructionRowMUA11606 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    PreconnectedSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(ZeroDimensionalSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    TopologyByExample.HomogeneousSpace X

/-- A rigid punctiform Polish space without a countable dispersion set. -/
def PolishObstructionRowMUA11607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PunctiformSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    TopologyByExample.RigidSpace X

/-- A nowhere locally compact totally separated Polish space without dense set matching. -/
def PolishObstructionRowMUA11608 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TotallySeparatedSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Fixed points without path connectedness beyond countable dimension in a σ-compact Polish
space. -/
def PolishObstructionRowMUA11609 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    TopologyByExample.FixedPointProperty X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Dense set matching in higher dimension without compact neighbourhoods. -/
def PolishObstructionRowMUA11610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.DimAtMostOneSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- A homogeneous Polish space of dimension one with paths but no group law or dense set matching.
-/
def PolishObstructionRowMUA11611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    TopologyByExample.DimAtMostOneSpace X

/-- Homogeneity without total separation in a punctiform Polish space. -/
def PolishObstructionRowMUA11612 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TotallySeparatedSpace X) ∧
    TopologyByExample.PunctiformSpace X ∧
    TopologyByExample.HomogeneousSpace X

/-- A rigid totally separated Polish space of positive dimension. -/
def PolishObstructionRowMUA11613 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(ZeroDimensionalSpace X) ∧
    TopologyByExample.RigidSpace X

/-- Countable dense homogeneity in the noncompact σ-compact strongly infinite-dimensional case. -/
def PolishObstructionRowMUA11614 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(CompactSpace X) ∧
    SigmaCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- A punctiform Polish space between countable dimension and strong infinite dimension. -/
def PolishObstructionRowMUA11615 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PunctiformSpace X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- A Polish group without nonconstant paths or total separation. -/
def PolishObstructionRowMUA11616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X

/-- A one-dimensional punctiform Polish space without a countable dispersion set. -/
def PolishObstructionRowMUA11617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PunctiformSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    TopologyByExample.DimAtMostOneSpace X

/-- Fixed points without nonconstant paths beyond countable dimension. -/
def PolishObstructionRowMUA11618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Fixed points without nonconstant paths in a higher-dimensional σ-compact Polish space. -/
def PolishObstructionRowMUA11619 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.DimAtMostOneSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Homogeneity and fixed points with a nonconstant path but no dense set matching. -/
def PolishObstructionRowMUA11620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- A connected Polish group of weak infinite dimension that fails σ-compactness. -/
def PolishObstructionRowMUA11621 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    PreconnectedSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- A contractible compact metric space of dimension at most one with a fixed-point-free map. -/
def PolishObstructionRowMUA11622 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    CompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    TopologyByExample.DimAtMostOneSpace X

/-- Dense set matching without a group law on a homogeneous compactum. -/
def PolishObstructionRowMUA11623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(ContractibleSpace X) ∧
    CompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- A homogeneous noncompact contractible Polish space admitting no group law. -/
def PolishObstructionRowMUA11624 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ContractibleSpace X ∧
    ¬(CompactSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X)

/-- A locally connected Polish group of weak infinite dimension that fails σ-compactness. -/
def PolishObstructionRowMUA11625 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Countable dense homogeneity without homogeneity in dimension one. -/
def PolishObstructionRowMUA11626 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(ZeroDimensionalSpace X) ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.DimAtMostOneSpace X

/-- A connected homogeneous Polish space of dimension one without compactness or local
connectedness. -/
def PolishObstructionRowMUA11627 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    PreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(CompactSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.DimAtMostOneSpace X

/-- A homogeneous Polish space of dimension one without local connectedness, σ-compactness or a
group law. -/
def PolishObstructionRowMUA11628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    TopologyByExample.DimAtMostOneSpace X

/-- Rigidity and countable dispersion without paths between all points or compact neighbourhoods.
-/
def PolishObstructionRowMUA11629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X

/-- Local connectedness and dense set matching without homogeneity or compact neighbourhoods. -/
def PolishObstructionRowMUA11630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Rigidity and punctiformity with nontrivial components in dimension one. -/
def PolishObstructionRowMUA11631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(PreconnectedSpace X) ∧
    ¬(TotallyDisconnectedSpace X) ∧
    TopologyByExample.PunctiformSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.DimAtMostOneSpace X

/-- A locally connected compact metric space of dimension one with dense set matching but no
transitivity. -/
def PolishObstructionRowMUA11632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    LocallyConnectedSpace X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.HasIsolatedPoint X) ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.DimAtMostOneSpace X

/-- Rigidity and countable dispersion in a disconnected locally connected compactum without
isolated points. -/
def PolishObstructionRowMUA11633 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.HasIsolatedPoint X) ∧
    TopologyByExample.RigidSpace X

/-- A finite-dimensional Kinoshita example with explicit dimension bounds and failure of local
connectedness. -/
def PolishObstructionRowMUA11634 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    CompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(TopologyByExample.DimAtMostOneSpace X) ∧
    TopologyByExample.FiniteDimensionalSpace X

/-- An infinite-dimensional contractible compactum with a fixed-point-free map and failure of
local connectedness. -/
def PolishObstructionRowMUA11635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    CompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(TopologyByExample.FiniteDimensionalSpace X)

/-- A nowhere locally compact Polish space of unbounded countable dimension
with dense set matching. -/
def PolishObstructionRowMUA11636 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
    TopologyByExample.CountableDimensionalSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X

/-- Homogeneity, infinite fundamental group and fixed points for homeomorphisms. -/
def CWObstructionRowMUA11637 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- Fixed points and Euler characteristic zero with nontrivial finite fundamental group. -/
def CWObstructionRowMUA11638 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(SimplyConnectedSpace X) ∧
    TopologyByExample.FiniteFundamentalGroupSpace X ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    TopologyByExample.FixedPointProperty X

/-- Separating the two fixed-point properties on homogeneous complexes. -/
def CWObstructionRowMUA11639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- Fixed points on an H-space with nontrivial reduced rational homology. -/
def CWObstructionRowMUA11640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    TopologyByExample.AdmitsHSpaceStructure X ∧
    ¬(TopologyByExample.RationallyAcyclicSpace X) ∧
    TopologyByExample.FixedPointProperty X

/-- A nontrivial homogeneous aspherical complex with vanishing first homology. -/
def CWObstructionRowMUA11641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    TopologyByExample.AsphericalSpace X ∧
    TopologyByExample.TrivialFirstHomologySpace X ∧
    ¬(Subsingleton X) ∧
    TopologyByExample.HomogeneousSpace X

/-- Homogeneous complexes with torsion in higher homology and fixed points for homeomorphisms. -/
def CWObstructionRowMUA11642 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    TopologyByExample.TrivialFirstHomologySpace X ∧
    ¬(TopologyByExample.TorsionFreeHomologySpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- A homogeneous complex of Euler characteristic zero with fixed points for every homeomorphism.
-/
def CWObstructionRowMUA11643 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- Fixed points for homeomorphisms on a homogeneous complex with nontrivial perfect fundamental
group. -/
def CWObstructionRowMUA11644 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(SimplyConnectedSpace X) ∧
    TopologyByExample.TrivialFirstHomologySpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- A nontrivial rationally acyclic homogeneous aspherical complex. -/
def CWObstructionRowMUA11645 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    TopologyByExample.AsphericalSpace X ∧
    TopologyByExample.RationallyAcyclicSpace X ∧
    ¬(Subsingleton X) ∧
    TopologyByExample.HomogeneousSpace X

/-- An infinite periodic homeomorphism group with continuous operations and local motions. -/
def HomeomorphismObstructionRowMUA11646 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Double transitivity without local motions or dense set matching for a nonperiodic group. -/
def HomeomorphismObstructionRowMUA11647 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- Transitivity and fixed points on a noncompact connected Hausdorff space without dense set
matching. -/
def HomeomorphismObstructionRowMUA11648 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    T2Space X ∧
    ¬(CompactSpace X) ∧
    PreconnectedSpace X

/-- Local motions and periodicity without Hausdorff separation. -/
def HomeomorphismObstructionRowMUA11649 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    ¬(T2Space X)

/-- An uncountable periodic transitive group with fixed points but no double transitivity. -/
def HomeomorphismObstructionRowMUA11650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X

/-- Discontinuous compact-open operations on a groupable space with periodic symmetries. -/
def HomeomorphismObstructionRowMUA11651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Fixed points and a homeomorphism of infinite order on a disconnected homogeneous space. -/
def HomeomorphismObstructionRowMUA11652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(PreconnectedSpace X)

/-- A Hausdorff space with a countably infinite doubly transitive homeomorphism group. -/
def HomeomorphismObstructionRowMUA11653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
    TopologyByExample.CountableHomeomorphismGroup X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    T2Space X

/-- Local motions without double transitivity for a periodic transitive action. -/
def HomeomorphismObstructionRowMUA11654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Double transitivity and fixed points without local motions for a nonperiodic group. -/
def HomeomorphismObstructionRowMUA11655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)

/-- Dense set matching without double transitivity on a groupable space with periodic symmetries.
-/
def HomeomorphismObstructionRowMUA11656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.AdmitsTopologicalGroupStructure X

/-- Transitivity and fixed points without closed points or dense set matching. -/
def HomeomorphismObstructionRowMUA11657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(T1Space X)

/-- Transitivity and fixed points on a compact space that is not Hausdorff. -/
def HomeomorphismObstructionRowMUA11739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(T2Space X) ∧
    CompactSpace X

/-- Transitivity and fixed points without continuous group operations on a connected Hausdorff
space. -/
def HomeomorphismObstructionRowMUA11740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    T2Space X ∧
    PreconnectedSpace X

/-- Double transitivity and fixed points on a nonmetrizable compact space. -/
def HomeomorphismObstructionRowMUA11741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.StronglyTwoHomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    CompactSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Interchanges and dense set matching without local motions on a connected metric space. -/
def HomeomorphismObstructionRowMUA11742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.CompactOpenHomeoGroup X ∧
    TopologyByExample.BihomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Interchanges, local motions and fixed points without double transitivity. -/
def HomeomorphismObstructionRowMUA11743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.BihomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Transitivity and fixed points without dense set matching on a nonmetrizable compact space. -/
def HomeomorphismObstructionRowMUA11744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.HomeomorphismFixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    CompactSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- Open orbits without interchanges on a connected metric space with stabilisers. -/
def HomeomorphismObstructionRowMUA11745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.BihomogeneousSpace X) ∧
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    PreconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- Local compactness, countable tightness and uniqueness of sequential limits versus the KC
property. -/
def WeakSeparationObstructionRowMUA11658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X) ∧
    LocallyCompactSpace X ∧
    TopologyByExample.CountablyTightSpace X

/-- Regular, locally connected, separable, countably compact spaces without first countability or
σ-compactness. -/
def GeneralObstructionRowMUA11659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X

/-- Completely normal, locally connected, countably compact spaces without weak local compactness.
-/
def GeneralObstructionRowMUA11660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Normal, connected, locally connected, weakly locally compact spaces without regularity, path
connectedness, or compactness. -/
def GeneralObstructionRowMUA11661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    ¬(CompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Completely normal, countably compact spaces without σ-compactness or sequential compactness.
-/
def GeneralObstructionRowMUA11662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- Regular, normal, locally connected, separable spaces without perfect normality or the Lindelöf
property. -/
def GeneralObstructionRowMUA11663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    NormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X)

/-- Regular, connected, countably compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    PreconnectedSpace X ∧
    CountablyCompactSpace X

/-- Completely normal, connected, separable spaces without regularity, the Lindelöf property, or
sequential compactness. -/
def GeneralObstructionRowMUA11665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    CompletelyNormalSpace X ∧
    PreconnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(SeqCompactSpace X)

/-- T₁, locally connected, separable, sequentially compact spaces without σ-compactness. -/
def GeneralObstructionRowMUA11666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    SeqCompactSpace X

/-- Hausdorff, locally connected, countably compact spaces without complete regularity or
separability. -/
def GeneralObstructionRowMUA11667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬(CompletelyRegularSpace X) ∧
    LocallyConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    CountablyCompactSpace X

/-- Normal, connected, locally connected, separable, σ-compact spaces without regularity or path
connectedness. -/
def GeneralObstructionRowMUA11668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    SigmaCompactSpace X

/-- Completely normal, connected, countably compact spaces without perfect normality or weak local
compactness. -/
def GeneralObstructionRowMUA11669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    PreconnectedSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Regular, path connected, separable, weakly locally compact spaces without perfect normality or
σ-compactness. -/
def GeneralObstructionRowMUA11670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, locally connected, first countable, sequentially compact spaces without normality or
separability. -/
def GeneralObstructionRowMUA11671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    LocallyConnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SeqCompactSpace X

/-- Perfectly normal, first countable, Lindelöf spaces without separability. -/
def GeneralObstructionRowMUA11672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X

/-- Urysohn, locally connected, σ-compact spaces without regularity or second countability. -/
def GeneralObstructionRowMUA11673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T25Space X ∧
    ¬(RegularSpace X) ∧
    LocallyConnectedSpace X ∧
    ¬(SecondCountableTopology X) ∧
    SigmaCompactSpace X

/-- Normal, connected, weakly locally compact spaces without regularity or complete normality. -/
def GeneralObstructionRowMUA11674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(SecondCountableTopology X) ∧
    ¬(CompactSpace X) ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, path connected, locally connected, separable, σ-compact spaces without local path
connectedness or second countability. -/
def GeneralObstructionRowMUA11675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(SecondCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    SigmaCompactSpace X

/-- Perfectly normal, locally path connected, σ-compact spaces without separability. -/
def GeneralObstructionRowMUA11676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SigmaCompactSpace X

/-- Regular, connected, first countable, weakly locally compact spaces without normality or local
path connectedness. -/
def GeneralObstructionRowMUA11677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    PreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    FirstCountableTopology X ∧
    WeaklyLocallyCompactSpace X

/-- Normal, connected, locally connected, separable, weakly locally compact spaces without first
countability or σ-compactness. -/
def GeneralObstructionRowMUA11678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    PreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Hausdorff, separable, countably compact spaces without Urysohn separation. -/
def GeneralObstructionRowMUA11679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬(T25Space X) ∧
    TopologicalSpace.SeparableSpace X ∧
    CountablyCompactSpace X

/-- T₁, connected, separable, countably compact, weakly locally compact spaces without perfect
normality or σ-compactness. -/
def GeneralObstructionRowMUA11680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(PerfectlyNormalSpace X) ∧
    PreconnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X ∧
    WeaklyLocallyCompactSpace X

/-- Regular, completely normal, path connected, first countable, Lindelöf spaces without perfect
normality or local path connectedness. -/
def GeneralObstructionRowMUA11681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    CompletelyNormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    FirstCountableTopology X ∧
    LindelofSpace X

/-- Completely normal, connected, weakly locally compact spaces without regularity or path
connectedness. -/
def GeneralObstructionRowMUA11682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    CompletelyNormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(SigmaCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₁, path connected, locally path connected, first countable, Lindelöf spaces without complete
normality or separability. -/
def GeneralObstructionRowMUA11683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(CompletelyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X

/-- Regular, locally connected, separable, weakly locally compact spaces without path
connectedness or σ-compactness. -/
def GeneralObstructionRowMUA11684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Normal, connected, locally connected, separable spaces without path connectedness or the
Lindelöf property. -/
def GeneralObstructionRowMUA11685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X)

/-- Normal, connected, locally connected spaces without regularity or path connectedness. -/
def GeneralObstructionRowMUA11686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    ¬(SecondCountableTopology X) ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- Regular, locally path connected, sequentially compact spaces without normality or
separability. -/
def GeneralObstructionRowMUA11687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SeqCompactSpace X

/-- Regular, separable, countably compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    TopologicalSpace.SeparableSpace X ∧
    CountablyCompactSpace X

/-- Perfectly normal, sequentially compact spaces without separability or σ-compactness. -/
def GeneralObstructionRowMUA11689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    ¬(SigmaCompactSpace X) ∧
    SeqCompactSpace X

/-- Perfectly normal, connected, σ-compact spaces without path connectedness, separability, or
weak local compactness. -/
def GeneralObstructionRowMUA11690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SigmaCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Normal, connected, countably compact spaces without regularity or complete normality. -/
def GeneralObstructionRowMUA11691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    PreconnectedSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Urysohn, locally connected, second countable spaces without regularity or path connectedness.
-/
def GeneralObstructionRowMUA11692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T25Space X ∧
    ¬(RegularSpace X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    SecondCountableTopology X

/-- Regular, normal, connected, separable, weakly locally compact spaces without perfect normality
or σ-compactness. -/
def GeneralObstructionRowMUA11693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    NormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    PreconnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Normal, connected, locally connected, first countable spaces without regularity, path
connectedness, or the Lindelöf property. -/
def GeneralObstructionRowMUA11694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(LindelofSpace X)

/-- Regular, normal, connected, locally connected, countably compact spaces without path
connectedness or weak local compactness. -/
def GeneralObstructionRowMUA11695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Regular, completely normal, path connected spaces without local connectedness or first
countability. -/
def GeneralObstructionRowMUA11696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    CompletelyNormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(FirstCountableTopology X) ∧
    ¬(CompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, completely normal, path connected spaces without separability or sequential
compactness. -/
def GeneralObstructionRowMUA11697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    CompletelyNormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, normal, connected spaces without complete normality or first countability. -/
def GeneralObstructionRowMUA11698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    PreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(SigmaCompactSpace X) ∧
    SeqCompactSpace X ∧
    WeaklyLocallyCompactSpace X

/-- Urysohn, locally connected, countably compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T25Space X ∧
    ¬(CompletelyRegularSpace X) ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X

/-- Completely normal, separable, countably compact spaces without weak local compactness. -/
def GeneralObstructionRowMUA11700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Regular, first countable, sequentially compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    FirstCountableTopology X ∧
    SeqCompactSpace X

/-- Hausdorff, connected, countably compact spaces without Urysohn separation. -/
def GeneralObstructionRowMUA11702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬(T25Space X) ∧
    PreconnectedSpace X ∧
    CountablyCompactSpace X

/-- Regular, locally path connected, first countable, weakly locally compact spaces without
normality. -/
def GeneralObstructionRowMUA11703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    LocallyPathConnectedSpace X ∧
    FirstCountableTopology X ∧
    WeaklyLocallyCompactSpace X

/-- Perfectly normal, path connected, Lindelöf spaces without local path connectedness or
separability. -/
def GeneralObstructionRowMUA11704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X

/-- Urysohn, connected, locally connected, second countable spaces without regularity. -/
def GeneralObstructionRowMUA11705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T25Space X ∧
    ¬(RegularSpace X) ∧
    PreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    SecondCountableTopology X

/-- Regular, path connected, sequentially compact, weakly locally compact spaces without normality
or local path connectedness. -/
def GeneralObstructionRowMUA11706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    SeqCompactSpace X ∧
    WeaklyLocallyCompactSpace X

/-- Normal, connected, weakly locally compact spaces without regularity or path connectedness. -/
def GeneralObstructionRowMUA11707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(FirstCountableTopology X) ∧
    ¬(CountablyCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, path connected, locally path connected, first countable, Lindelöf spaces without
complete normality or separability. -/
def GeneralObstructionRowMUA11708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X

/-- Regular, path connected, first countable spaces without perfect normality or local
connectedness. -/
def GeneralObstructionRowMUA11709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    FirstCountableTopology X ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Completely normal, connected, locally connected spaces without perfect normality or local path
connectedness. -/
def GeneralObstructionRowMUA11710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    PreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(SecondCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Normal, connected, locally connected spaces without complete normality or path connectedness.
-/
def GeneralObstructionRowMUA11711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    ¬(SigmaCompactSpace X) ∧
    ¬(CountablyCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, normal, path connected spaces without complete normality or local path connectedness.
-/
def GeneralObstructionRowMUA11712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(FirstCountableTopology X) ∧
    ¬(SigmaCompactSpace X) ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Regular, locally connected, countably compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X

/-- Regular, totally separated, countably compact spaces without complete regularity. -/
def GeneralObstructionRowMUA11714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    TotallySeparatedSpace X ∧
    CountablyCompactSpace X

/-- Hausdorff, totally disconnected, separable, countably compact spaces without total separation.
-/
def GeneralObstructionRowMUA11715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X) ∧
    TopologicalSpace.SeparableSpace X ∧
    CountablyCompactSpace X

/-- Completely normal, connected, separable, countably compact spaces without first countability
or σ-compactness. -/
def GeneralObstructionRowMUA11716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X

/-- T₁, locally connected, separable, countably compact, weakly locally compact spaces without
σ-compactness. -/
def GeneralObstructionRowMUA11717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    LocallyConnectedSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X ∧
    WeaklyLocallyCompactSpace X

/-- Regular, locally connected, first countable, weakly locally compact spaces without normality
or path connectedness. -/
def GeneralObstructionRowMUA11718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    FirstCountableTopology X ∧
    WeaklyLocallyCompactSpace X

/-- Regular, path connected, locally path connected, sequentially compact spaces without first
countability or weak local compactness. -/
def GeneralObstructionRowMUA11719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    SeqCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Regular, connected, separable spaces without local path connectedness or the Lindelöf
property. -/
def GeneralObstructionRowMUA11720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    PreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X) ∧
    CountablyCompactSpace X ∧
    WeaklyLocallyCompactSpace X

/-- T₀, normal, connected, locally connected, countably compact spaces without path connectedness
or weak local compactness. -/
def GeneralObstructionRowMUA11721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- Regular, completely normal, path connected, first countable, Lindelöf spaces without
separability or σ-compactness. -/
def GeneralObstructionRowMUA11722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    CompletelyNormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X ∧
    ¬(SigmaCompactSpace X)

/-- Regular, path connected, locally connected spaces without normality or local path
connectedness. -/
def GeneralObstructionRowMUA11723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(NormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(CountablyCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Hausdorff, path connected, locally path connected, Lindelöf spaces without Urysohn separation,
first countability, or σ-compactness. -/
def GeneralObstructionRowMUA11724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬(T25Space X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    LindelofSpace X ∧
    ¬(SigmaCompactSpace X)

/-- Completely normal, connected, separable spaces without perfect normality or path
connectedness. -/
def GeneralObstructionRowMUA11725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(PerfectlyNormalSpace X) ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(SecondCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(CompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₀, normal, connected spaces without local connectedness or σ-compactness. -/
def GeneralObstructionRowMUA11726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- Normal, path connected, locally path connected spaces without complete normality or
separability. -/
def GeneralObstructionRowMUA11727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    LindelofSpace X ∧
    ¬(SigmaCompactSpace X)

/-- Normal, path connected, locally connected spaces without local path connectedness or second
countability. -/
def GeneralObstructionRowMUA11728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    FirstCountableTopology X ∧
    ¬(SecondCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₁, path connected, locally connected, separable, countably compact spaces without local path
connectedness or σ-compactness. -/
def GeneralObstructionRowMUA11729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    CountablyCompactSpace X

/-- Normal, connected, locally connected, countably compact spaces without regularity, path
connectedness, or sequential compactness. -/
def GeneralObstructionRowMUA11730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(RegularSpace X) ∧
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    LocallyConnectedSpace X ∧
    CountablyCompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- T₁, path connected, locally path connected, σ-compact spaces without Hausdorff separation,
separability, or weak local compactness. -/
def GeneralObstructionRowMUA11731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(T2Space X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SigmaCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- T₁, path connected, locally path connected, compact spaces without Urysohn separation,
separability, or sequential compactness. -/
def GeneralObstructionRowMUA11732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(T25Space X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    CompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- Normal, connected, first countable spaces without local connectedness or σ-compactness. -/
def GeneralObstructionRowMUA11733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    PreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    FirstCountableTopology X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₁, path connected, first countable spaces without perfect normality or local connectedness.
-/
def GeneralObstructionRowMUA11734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(PerfectlyNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₁, path connected, locally connected spaces without local path connectedness or second
countability. -/
def GeneralObstructionRowMUA11735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    FirstCountableTopology X ∧
    ¬(SecondCountableTopology X) ∧
    TopologicalSpace.SeparableSpace X ∧
    SigmaCompactSpace X ∧
    ¬(SeqCompactSpace X) ∧
    WeaklyLocallyCompactSpace X

/-- T₀, normal, path connected spaces without Urysohn separation or local connectedness. -/
def GeneralObstructionRowMUA11736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(T25Space X) ∧
    NormalSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    FirstCountableTopology X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(SeqCompactSpace X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- The infinite perfect fundamental group case at Euler characteristic zero. -/
def CWObstructionRowMUA11737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.TrivialFirstHomologySpace X ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    TopologyByExample.FixedPointProperty X

/-- The infinite torsion-free fundamental group case at Euler characteristic zero. -/
def CWObstructionRowMUA11738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    PreconnectedSpace X ∧
    CompactSpace X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.TorsionFreeFundamentalGroupSpace X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X) ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    TopologyByExample.FixedPointProperty X

end TopologyByExample.OpenProblems.FrontierMined
