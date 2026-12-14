/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Further properties of the wedge over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Beta := inferInstance

private theorem has_biconnected : BiconnectedSpace Beta :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat Beta := inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Beta) :=
  SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat

private theorem no_countable : ¬(Countable Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact hereditarilyLindelofSpace_of_countable

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Beta ≤ Cardinal.continuum) :=
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Beta < Cardinal.continuum) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.cardinalityLessThanContinuum_le h

private theorem no_secondCountable : ¬(SecondCountableTopology Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact inferInstance

private theorem no_countableTightness : ¬(CountablyTightSpace Beta) :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem no_radial : ¬(RadialSpace Beta) :=
  containsBetaNat_not_radialSpace

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Beta) := by
  intro h
  apply no_radial
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_firstCountable : ¬(FirstCountableTopology Beta) := by
  intro h
  apply no_frechetUrysohn
  exact inferInstance

private theorem no_sequential : ¬(SequentialSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.sequential_countablyTight

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase Beta) := by
  intro h
  apply no_firstCountable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_t1 : T1Space Beta := inferInstance

/-- TBE-OP-7020 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7020 : Curated100Frontier7020 :=
  ⟨Beta, inferInstance, has_biconnected, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7114 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7114 : Curated100Frontier7114 :=
  ⟨Beta, inferInstance, has_biconnected, no_cardinalityLessThanC, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7225 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7225 : Curated100Frontier7225 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7296 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7296 : Curated100Frontier7296 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countableTightness,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7375 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7375 : Curated100Frontier7375 :=
  ⟨Beta, inferInstance, has_biconnected, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7402 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7402 : Curated100Frontier7402 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7404 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7404 : Curated100Frontier7404 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7438 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7438 : Curated100Frontier7438 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7483 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7483 : Curated100Frontier7483 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7501 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7501 : Curated100Frontier7501 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilyLindelof⟩

/-- TBE-OP-7522 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7522 : Curated100Frontier7522 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7556 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7556 : Curated100Frontier7556 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7561 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7561 : Curated100Frontier7561 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7567 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7567 : Curated100Frontier7567 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_cardinalityLessThanC,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7571 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7571 : Curated100Frontier7571 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7577 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7577 : Curated100Frontier7577 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7583 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7583 : Curated100Frontier7583 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilySeparable⟩

/-- TBE-OP-7585 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7585 : Curated100Frontier7585 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7651 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7651 : Curated100Frontier7651 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilySeparable⟩

/-- TBE-OP-7699 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7699 : Curated100Frontier7699 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7713 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7713 : Curated100Frontier7713 :=
  ⟨Beta, inferInstance, has_biconnected, no_countableTightness, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7758 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7758 : Curated100Frontier7758 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7851 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7851 : Curated100Frontier7851 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7936 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7936 : Curated100Frontier7936 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, has_t1⟩

/-- TBE-OP-8161 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8161 : Curated100Frontier8161 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, Beta.not_fixedPointProperty⟩

/-- TBE-OP-8414 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8414 : Curated100Frontier8414 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
