/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6672
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Spaces.RigidTreeExamples

/-!
# Further properties of the rigid extension of the power of the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase

open FrontierMined RigidTreeAttachment

attribute [local instance] NaturalsContinuumPower.separableSpace

private theorem has_rigid : RigidSpace Power := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Power := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Power := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Power :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Power :=
  inferInstance

private theorem has_regular : RegularSpace Power := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Power :=
  inferInstance

private theorem has_urysohn : T25Space Power :=
  inferInstance

private theorem has_t2 : T2Space Power := inferInstance

private theorem has_kcSquare : KCSquare Power :=
  kcSquare_of_t2Space

private theorem has_kcSpace : KCSpace Power :=
  kcSpace_of_t2Space

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Power := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_t1 : T1Space Power :=
  inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Power := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem no_lindelof : ¬(LindelofSpace Power) := by
  intro h
  have := has_regular
  have := h
  apply Power.not_normal
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Power := by
  have := has_regular
  exact inferInstance

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Power ≤ Cardinal.continuum) := by
  intro h
  apply Power.continuum_lt.ne'
  exact CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h Power.continuum_lt.not_gt

private theorem no_radial : ¬(RadialSpace Power) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.t2_radial_separable_cardAtMostContinuum

/-- TBE-OP-6777 follows from the rigid extension of the power of the natural numbers. -/
theorem op6777 : Curated100Frontier6777 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_countablyMetacompact⟩

/-- TBE-OP-6785 follows from the rigid extension of the power of the natural numbers. -/
theorem op6785 : Curated100Frontier6785 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_countablyMetacompact⟩

/-- TBE-OP-6937 follows from the rigid extension of the power of the natural numbers. -/
theorem op6937 : Curated100Frontier6937 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-6977 follows from the rigid extension of the power of the natural numbers. -/
theorem op6977 : Curated100Frontier6977 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-7016 follows from the rigid extension of the power of the natural numbers. -/
theorem op7016 : Curated100Frontier7016 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_submetrizable⟩

/-- TBE-OP-7031 follows from the rigid extension of the power of the natural numbers. -/
theorem op7031 : Curated100Frontier7031 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_submetrizable⟩

/-- TBE-OP-7121 follows from the rigid extension of the power of the natural numbers. -/
theorem op7121 : Curated100Frontier7121 :=
  ⟨Power, inferInstance, has_completelyRegular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7240 follows from the rigid extension of the power of the natural numbers. -/
theorem op7240 : Curated100Frontier7240 :=
  ⟨Power, inferInstance, has_regular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7261 follows from the rigid extension of the power of the natural numbers. -/
theorem op7261 : Curated100Frontier7261 :=
  ⟨Power, inferInstance, has_functionallyHausdorff, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7392 follows from the rigid extension of the power of the natural numbers. -/
theorem op7392 : Curated100Frontier7392 :=
  ⟨Power, inferInstance, has_rigid, has_urysohn, Power.not_countablyMetacompact⟩

/-- TBE-OP-7403 follows from the rigid extension of the power of the natural numbers. -/
theorem op7403 : Curated100Frontier7403 :=
  ⟨Power, inferInstance, has_rigid, has_t2, Power.not_countablyMetacompact⟩

/-- TBE-OP-7542 follows from the rigid extension of the power of the natural numbers. -/
theorem op7542 : Curated100Frontier7542 :=
  ⟨Power, inferInstance, has_kcSquare, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7730 follows from the rigid extension of the power of the natural numbers. -/
theorem op7730 : Curated100Frontier7730 :=
  ⟨Power, inferInstance, has_kcSpace, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7792 follows from the rigid extension of the power of the natural numbers. -/
theorem op7792 : Curated100Frontier7792 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-8023 follows from the rigid extension of the power of the natural numbers. -/
theorem op8023 : Curated100Frontier8023 :=
  ⟨Power, inferInstance, has_rigid, has_t1, Power.not_countablyMetacompact⟩

/-- TBE-OP-8061 follows from the rigid extension of the power of the natural numbers. -/
theorem op8061 : Curated100Frontier8061 :=
  ⟨Power, inferInstance, has_rigid, has_uniqueSequentialLimits, Power.not_countablyMetacompact⟩

/-- TBE-OP-8221 follows from the rigid extension of the power of the natural numbers. -/
theorem op8221 : Curated100Frontier8221 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-9500 follows from the rigid extension of the power of the natural numbers. -/
theorem op9500 : Curated100Frontier9500 :=
  ⟨Power, inferInstance, has_rigid, Power.continuum_lt.ne', no_lindelof⟩

/-- TBE-OP-9724 follows from the rigid extension of the power of the natural numbers. -/
theorem op9724 : Curated100Frontier9724 :=
  ⟨Power, inferInstance, has_rigid, has_semiregular, Power.not_countablyMetacompact⟩

/-- TBE-OP-10717 follows from the rigid extension of the power of the natural numbers. -/
theorem op10717 : Curated100Frontier10717 :=
  ⟨Power, inferInstance, has_rigid, no_lindelof, no_radial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
