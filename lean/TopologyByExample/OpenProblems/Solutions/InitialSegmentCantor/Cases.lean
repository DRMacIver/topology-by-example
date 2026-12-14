/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Facts
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Catalogue applications of a refined well-ordered Cantor subspace

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor

open FrontierMined

private theorem has_t2 : T2Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSquare : KCSquare InitialFacts.Space := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace InitialFacts.Space) := by
  intro h
  apply InitialFacts.no_lindelof
  exact inferInstance

private theorem has_urysohn : T25Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSpace : KCSpace InitialFacts.Space := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace InitialFacts.Space := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space InitialFacts.Space := by
  have := has_t2
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

/-- TBE-OP-7673 follows from the Cantor subspace refined by initial segments. -/
theorem op7673 : Curated100Frontier7673 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7681 follows from the Cantor subspace refined by initial segments. -/
theorem op7681 : Curated100Frontier7681 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7694 follows from the Cantor subspace refined by initial segments. -/
theorem op7694 : Curated100Frontier7694 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7705 follows from the Cantor subspace refined by initial segments. -/
theorem op7705 : Curated100Frontier7705 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-7797 follows from the Cantor subspace refined by initial segments. -/
theorem op7797 : Curated100Frontier7797 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, no_hereditarilyLindelof⟩

/-- TBE-OP-7817 follows from the Cantor subspace refined by initial segments. -/
theorem op7817 : Curated100Frontier7817 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7882 follows from the Cantor subspace refined by initial segments. -/
theorem op7882 : Curated100Frontier7882 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

/-- TBE-OP-7911 follows from the Cantor subspace refined by initial segments. -/
theorem op7911 : Curated100Frontier7911 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    no_hereditarilyLindelof⟩

/-- TBE-OP-8030 follows from the Cantor subspace refined by initial segments. -/
theorem op8030 : Curated100Frontier8030 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8038 follows from the Cantor subspace refined by initial segments. -/
theorem op8038 : Curated100Frontier8038 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8055 follows from the Cantor subspace refined by initial segments. -/
theorem op8055 : Curated100Frontier8055 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8056 follows from the Cantor subspace refined by initial segments. -/
theorem op8056 : Curated100Frontier8056 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8155 follows from the Cantor subspace refined by initial segments. -/
theorem op8155 : Curated100Frontier8155 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8189 follows from the Cantor subspace refined by initial segments. -/
theorem op8189 : Curated100Frontier8189 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, InitialFacts.no_lindelof⟩

/-- TBE-OP-8280 follows from the Cantor subspace refined by initial segments. -/
theorem op8280 : Curated100Frontier8280 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_lindelof⟩

/-- TBE-OP-8727 follows from the Cantor subspace refined by initial segments. -/
theorem op8727 : Curated100Frontier8727 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, InitialFacts.no_lindelof⟩

/-- TBE-OP-8745 follows from the Cantor subspace refined by initial segments. -/
theorem op8745 : Curated100Frontier8745 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-8779 follows from the Cantor subspace refined by initial segments. -/
theorem op8779 : Curated100Frontier8779 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, no_hereditarilyLindelof⟩

/-- TBE-OP-9455 follows from the Cantor subspace refined by initial segments. -/
theorem op9455 : Curated100Frontier9455 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9527 follows from the Cantor subspace refined by initial segments. -/
theorem op9527 : Curated100Frontier9527 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_metacompact⟩

/-- TBE-OP-9595 follows from the Cantor subspace refined by initial segments. -/
theorem op9595 : Curated100Frontier9595 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-9596 follows from the Cantor subspace refined by initial segments. -/
theorem op9596 : Curated100Frontier9596 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9696 follows from the Cantor subspace refined by initial segments. -/
theorem op9696 : Curated100Frontier9696 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-9797 follows from the Cantor subspace refined by initial segments. -/
theorem op9797 : Curated100Frontier9797 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-10028 follows from the Cantor subspace refined by initial segments. -/
theorem op10028 : Curated100Frontier10028 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_metacompact⟩

/-- TBE-OP-10321 follows from the Cantor subspace refined by initial segments. -/
theorem op10321 : Curated100Frontier10321 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor
