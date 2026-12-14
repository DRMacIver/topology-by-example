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
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.TriageBatch5Theorems

/-!
# Further properties of the wedge with the bouquet over the deleted plank

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts

open FrontierMined ListWedge

private theorem has_biconnected : BiconnectedSpace Plank := by
  have := Plank.hasDispersionPoint
  exact inferInstance

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace Plank) := by
  intro h
  apply Plank.not_pseudocompactSpace
  exact inferInstance

private theorem no_separable : ¬(SeparableSpace Plank) := by
  intro h
  apply Plank.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem has_countableDenseHomogeneous : CountableDenseHomogeneousSpace Plank :=
  not_separable_countableDenseHomogeneous no_separable

/-- TBE-OP-6888 follows from the wedge with the bouquet over the deleted plank. -/
theorem op6888 : Curated100Frontier6888 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_stronglyConnected⟩

/-- TBE-OP-7168 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7168 : Curated100Frontier7168 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-7189 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7189 : Curated100Frontier7189 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7191 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7191 : Curated100Frontier7191 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    no_stronglyConnected⟩

/-- TBE-OP-7377 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7377 : Curated100Frontier7377 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-7736 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7736 : Curated100Frontier7736 :=
  ⟨Plank, inferInstance, has_countableDenseHomogeneous, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-7841 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7841 : Curated100Frontier7841 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7865 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7865 : Curated100Frontier7865 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-8013 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8013 : Curated100Frontier8013 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-8972 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8972 : Curated100Frontier8972 :=
  ⟨Plank, inferInstance, Plank.cardinal_eq_continuum, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-10066 follows from the wedge with the bouquet over the deleted plank. -/
theorem op10066 : Curated100Frontier10066 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.cardinal_eq_continuum,
    Plank.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
