/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6698
public import TopologyByExample.Spaces.RigidCWComponent
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Further properties of the component through a vertex of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component

open FrontierMined RigidCW

private abbrev root : cellData.X := ⟨0, cellData.a₀⟩

private abbrev RootComponent := cellData.Component root

private theorem large : ¬ Cardinal.mk RootComponent ≤ 2 ^ Cardinal.continuum :=
  (lt_of_lt_of_le (RigidCellLabels.large_label _) (cellData.component_mk_le root)).not_ge

private theorem no_secondCountable : ¬(SecondCountableTopology RootComponent) := by
  intro h
  apply cellData.component_not_firstCountable root
  exact inferInstance

private theorem has_t0 : T0Space RootComponent := by
  have := (cellData.component_rigid root)
  exact rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum RootComponent) := by
  intro h
  have := has_t0
  apply large
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace RootComponent) := by
  intro h
  apply cellData.component_not_separable root
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace RootComponent) := by
  intro h
  apply cellData.component_not_lindelof root
  exact inferInstance

/-- TBE-OP-8561 follows from the component through a vertex of the rigid CW complex. -/
theorem op8561 : Curated100Frontier8561 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    no_secondCountable⟩

/-- TBE-OP-8787 follows from the component through a vertex of the rigid CW complex. -/
theorem op8787 : Curated100Frontier8787 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_cw root), no_weightAtMostC⟩

/-- TBE-OP-9374 follows from the component through a vertex of the rigid CW complex. -/
theorem op9374 : Curated100Frontier9374 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_cw root), large⟩

/-- TBE-OP-9641 follows from the component through a vertex of the rigid CW complex. -/
theorem op9641 : Curated100Frontier9641 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    (cellData.component_not_firstCountable root)⟩

/-- TBE-OP-9899 follows from the component through a vertex of the rigid CW complex. -/
theorem op9899 : Curated100Frontier9899 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    no_hereditarilySeparable⟩

/-- TBE-OP-10064 follows from the component through a vertex of the rigid CW complex. -/
theorem op10064 : Curated100Frontier10064 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    no_hereditarilyLindelof⟩

/-- TBE-OP-10196 follows from the component through a vertex of the rigid CW complex. -/
theorem op10196 : Curated100Frontier10196 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    (cellData.component_not_ccc root)⟩

/-- TBE-OP-10282 follows from the component through a vertex of the rigid CW complex. -/
theorem op10282 : Curated100Frontier10282 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    (cellData.component_not_separable root)⟩

/-- TBE-OP-10552 follows from the component through a vertex of the rigid CW complex. -/
theorem op10552 : Curated100Frontier10552 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root), large⟩

/-- TBE-OP-10554 follows from the component through a vertex of the rigid CW complex. -/
theorem op10554 : Curated100Frontier10554 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    (cellData.component_not_lindelof root)⟩

/-- TBE-OP-10655 follows from the component through a vertex of the rigid CW complex. -/
theorem op10655 : Curated100Frontier10655 :=
  ⟨RootComponent, inferInstance, (cellData.component_arcConnected root),
    (cellData.component_rigid root),
    no_weightAtMostC⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
