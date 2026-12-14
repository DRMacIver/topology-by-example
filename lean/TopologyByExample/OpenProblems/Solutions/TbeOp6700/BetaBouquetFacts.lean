/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the bouquet over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_t2 : T2Space BetaBouquet := inferInstance

private theorem has_kcSpace : KCSpace BetaBouquet :=
  kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace BetaBouquet := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_completelyRegular : CompletelyRegularSpace BetaBouquet := inferInstance

private theorem has_t1 : T1Space BetaBouquet :=
  inferInstance

private theorem has_t0 : T0Space BetaBouquet := by
  have := has_t1
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace BetaBouquet := by
  have := has_t0
  exact inferInstance

private theorem has_kcSquare : KCSquare BetaBouquet :=
  kcSquare_of_t2Space

private theorem has_regular : RegularSpace BetaBouquet :=
  inferInstance

private theorem has_urysohn : T25Space BetaBouquet := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_normal : NormalSpace BetaBouquet := by
  have := BetaBouquet.paracompactSpace
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space BetaBouquet := by
  have := has_normal
  have := BetaBouquet.paracompactSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space BetaBouquet ∧ T1Space BetaBouquet := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_submetrizable : ¬(SubmetrizableSpace BetaBouquet) :=
  SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat

/-- TBE-OP-7967 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7967 : Curated100Frontier7967 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_uniqueSequentialLimits⟩

/-- TBE-OP-7976 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7976 : Curated100Frontier7976 :=
  ⟨BetaBouquet, inferInstance, has_completelyRegular, has_containsBetaNat,
    has_hasDispersionPoint⟩

/-- TBE-OP-8160 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8160 : Curated100Frontier8160 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSpace⟩

/-- TBE-OP-8175 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8175 : Curated100Frontier8175 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_functionallyHausdorff,
    has_hasDispersionPoint⟩

/-- TBE-OP-8187 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8187 : Curated100Frontier8187 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSquare⟩

/-- TBE-OP-8198 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8198 : Curated100Frontier8198 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_regular⟩

/-- TBE-OP-8216 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8216 : Curated100Frontier8216 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_t2⟩

/-- TBE-OP-8227 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8227 : Curated100Frontier8227 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_urysohn⟩

/-- TBE-OP-8238 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8238 : Curated100Frontier8238 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_urysohn⟩

/-- TBE-OP-8299 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8299 : Curated100Frontier8299 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_fullyNormal,
    has_hasDispersionPoint⟩

/-- TBE-OP-8436 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8436 : Curated100Frontier8436 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t2⟩

/-- TBE-OP-8455 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8455 : Curated100Frontier8455 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_completelyRegular, has_containsBetaNat⟩

/-- TBE-OP-8456 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8456 : Curated100Frontier8456 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-8463 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8463 : Curated100Frontier8463 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSquare⟩

/-- TBE-OP-8645 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8645 : Curated100Frontier8645 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_functionallyHausdorff⟩

/-- TBE-OP-8646 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8646 : Curated100Frontier8646 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_regular⟩

/-- TBE-OP-8649 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8649 : Curated100Frontier8649 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSpace⟩

/-- TBE-OP-8760 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8760 : Curated100Frontier8760 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_fullyNormal⟩

/-- TBE-OP-8995 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8995 : Curated100Frontier8995 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_functionallyHausdorff, no_submetrizable⟩

/-- TBE-OP-9619 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op9619 : Curated100Frontier9619 :=
  ⟨BetaBouquet, inferInstance, has_functionallyHausdorff, has_hasDispersionPoint,
    no_submetrizable⟩

/-- TBE-OP-10288 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10288 : Curated100Frontier10288 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_fullyNormal,
    no_submetrizable⟩

/-- TBE-OP-10320 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10320 : Curated100Frontier10320 :=
  ⟨BetaBouquet, inferInstance, has_fullyNormal, has_hasDispersionPoint,
    no_submetrizable⟩

end TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples
