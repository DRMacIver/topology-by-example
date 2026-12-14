/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RealcompactBetaBouquet
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Further properties of the realcompact bouquet over the ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet

open FrontierMined ListWedge

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_radialSpace
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_sequential : ¬(SequentialSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_countablyTightSpace
  exact CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7769 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op7769 : Curated100Frontier7769 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8142 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8142 : Curated100Frontier8142 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8858 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8858 : Curated100Frontier8858 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_hereditarilyParacompactSpace⟩

/-- TBE-OP-9311 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9311 : Curated100Frontier9311 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_completelyNormalSpace⟩

/-- TBE-OP-9408 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9408 : Curated100Frontier9408 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_perfectlyNormalSpace⟩

/-- TBE-OP-9583 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9583 : Curated100Frontier9583 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_countablyTightSpace⟩

/-- TBE-OP-10046 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10046 : Curated100Frontier10046 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_frechetUrysohn⟩

/-- TBE-OP-10093 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10093 : Curated100Frontier10093 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_sequential⟩

/-- TBE-OP-10292 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10292 : Curated100Frontier10292 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10297 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10297 : Curated100Frontier10297 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

/-- TBE-OP-10323 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10323 : Curated100Frontier10323 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10324 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10324 : Curated100Frontier10324 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
