/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.LongDispersionCone
public import TopologyByExample.Spaces.PositiveDispersionCantor
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# Locally relatively compact spaces with a dispersion point

The long dispersion cone is countably compact but not compact, so it is not metacompact. The
positive-height Cantor dispersion cone is not pseudocompact. A space with a dispersion point is
biconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.DispersionCones

/-- A countably compact metacompact space is compact, and the long dispersion cone is not. -/
theorem not_metacompactSpace : ¬ MetacompactSpace LongDispersionCone := fun _ ↦
  have := LongDispersionCone.countablyCompactSpace
  LongDispersionCone.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- TBE-OP-9933: some locally relatively compact space with a dispersion point is not
metacompact. -/
theorem curated100Frontier9933 : FrontierMined.Curated100Frontier9933 :=
  ⟨LongDispersionCone, inferInstance, LongDispersionCone.hasDispersionPoint,
    LongDispersionCone.locallyRelativelyCompactSpace, not_metacompactSpace⟩

/-- TBE-OP-10398: some locally relatively compact biconnected space is not metacompact. -/
theorem curated100Frontier10398 : FrontierMined.Curated100Frontier10398 :=
  have := LongDispersionCone.hasDispersionPoint
  ⟨LongDispersionCone, inferInstance, inferInstance,
    LongDispersionCone.locallyRelativelyCompactSpace, not_metacompactSpace⟩

/-- TBE-OP-9934: some locally relatively compact space with a dispersion point is not
pseudocompact. -/
theorem curated100Frontier9934 : FrontierMined.Curated100Frontier9934 :=
  ⟨PositiveDispersionCantor, inferInstance, PositiveDispersionCantor.hasDispersionPoint,
    PositiveDispersionCantor.locallyRelativelyCompactSpace,
    PositiveDispersionCantor.notPseudocompactSpace⟩

/-- TBE-OP-10399: some locally relatively compact biconnected space is not pseudocompact. -/
theorem curated100Frontier10399 : FrontierMined.Curated100Frontier10399 :=
  have := PositiveDispersionCantor.hasDispersionPoint
  ⟨PositiveDispersionCantor, inferInstance, inferInstance,
    PositiveDispersionCantor.locallyRelativelyCompactSpace,
    PositiveDispersionCantor.notPseudocompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.DispersionCones
