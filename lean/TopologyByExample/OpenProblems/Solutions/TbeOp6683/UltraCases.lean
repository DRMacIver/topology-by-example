/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the cocountable attachment to the ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases

open FrontierMined CocountableAttachment

private theorem has_hyperconnected : PreirreducibleSpace WithBeta := inferInstance

private theorem has_kcSquare : KCSquare WithBeta := inferInstance

private theorem has_kcSpace : KCSpace WithBeta :=
  kcSpace_of_kcSquare

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace WithBeta := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space WithBeta := by
  have := has_uniqueSequentialLimits
  exact t1Space_of_uniqueSequentialLimitsSpace

private theorem has_stronglyConnected : StronglyConnectedSpace WithBeta :=
  inferInstance

/-- TBE-OP-8415 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8415 : Curated100Frontier8415 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-8457 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8457 : Curated100Frontier8457 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_t1⟩

/-- TBE-OP-8563 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8563 : Curated100Frontier8563 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_kcSpace⟩

/-- TBE-OP-8722 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8722 : Curated100Frontier8722 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_kcSquare⟩

/-- TBE-OP-9017 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9017 : Curated100Frontier9017 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_stronglyConnected, has_t1⟩

/-- TBE-OP-9058 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9058 : Curated100Frontier9058 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_stronglyConnected,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-9644 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9644 : Curated100Frontier9644 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_kcSpace, has_stronglyConnected⟩

/-- TBE-OP-10075 follows from the cocountable attachment to the ultrafilter space. -/
theorem op10075 : Curated100Frontier10075 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_kcSquare, has_stronglyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases
