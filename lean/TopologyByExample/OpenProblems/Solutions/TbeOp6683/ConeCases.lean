/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CocountableRealCone
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the uniform cone over the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases

open FrontierMined CocountableReal

private abbrev ConeSpace := UniformCone (CocountableTopology ℝ)

private theorem has_simplyConnected : SimplyConnectedSpace ConeSpace := by
  have : ContractibleSpace ConeSpace := PolishSpaces.uniformCone_contractible
  exact CWComplexes.contractible_simplyConnected

private theorem has_kcSpace : KCSpace ConeSpace := by
  have := cone_kcSquare
  exact kcSpace_of_kcSquare

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace ConeSpace := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_pathConnected : PathPreconnectedSpace ConeSpace := by
  have : InjectivelyPathConnectedSpace ConeSpace := UniformCone.injectivelyPathConnectedSpace_any
  exact inferInstance

/-- TBE-OP-8287 follows from the uniform cone over the cocountable reals. -/
theorem op8287 : Curated100Frontier8287 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits, cone_not_t2Space⟩

/-- TBE-OP-8604 follows from the uniform cone over the cocountable reals. -/
theorem op8604 : Curated100Frontier8604 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_t2Space⟩

/-- TBE-OP-8739 follows from the uniform cone over the cocountable reals. -/
theorem op8739 : Curated100Frontier8739 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_t2Space⟩

/-- TBE-OP-8747 follows from the uniform cone over the cocountable reals. -/
theorem op8747 : Curated100Frontier8747 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-8809 follows from the uniform cone over the cocountable reals. -/
theorem op8809 : Curated100Frontier8809 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-8974 follows from the uniform cone over the cocountable reals. -/
theorem op8974 : Curated100Frontier8974 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-8977 follows from the uniform cone over the cocountable reals. -/
theorem op8977 : Curated100Frontier8977 :=
  ⟨ConeSpace, inferInstance, has_pathConnected, has_uniqueSequentialLimits, cone_not_soberSpace⟩

/-- TBE-OP-9028 follows from the uniform cone over the cocountable reals. -/
theorem op9028 : Curated100Frontier9028 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9059 follows from the uniform cone over the cocountable reals. -/
theorem op9059 : Curated100Frontier9059 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-9068 follows from the uniform cone over the cocountable reals. -/
theorem op9068 : Curated100Frontier9068 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9069 follows from the uniform cone over the cocountable reals. -/
theorem op9069 : Curated100Frontier9069 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-9303 follows from the uniform cone over the cocountable reals. -/
theorem op9303 : Curated100Frontier9303 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9326 follows from the uniform cone over the cocountable reals. -/
theorem op9326 : Curated100Frontier9326 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_t2Space⟩

/-- TBE-OP-9327 follows from the uniform cone over the cocountable reals. -/
theorem op9327 : Curated100Frontier9327 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_t2Space⟩

/-- TBE-OP-9389 follows from the uniform cone over the cocountable reals. -/
theorem op9389 : Curated100Frontier9389 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9390 follows from the uniform cone over the cocountable reals. -/
theorem op9390 : Curated100Frontier9390 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9419 follows from the uniform cone over the cocountable reals. -/
theorem op9419 : Curated100Frontier9419 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9420 follows from the uniform cone over the cocountable reals. -/
theorem op9420 : Curated100Frontier9420 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-9566 follows from the uniform cone over the cocountable reals. -/
theorem op9566 : Curated100Frontier9566 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-9613 follows from the uniform cone over the cocountable reals. -/
theorem op9613 : Curated100Frontier9613 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9681 follows from the uniform cone over the cocountable reals. -/
theorem op9681 : Curated100Frontier9681 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9782 follows from the uniform cone over the cocountable reals. -/
theorem op9782 : Curated100Frontier9782 :=
  ⟨ConeSpace, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (UniformCone.injectivelyPathConnectedSpace_any) _), cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-10103 follows from the uniform cone over the cocountable reals. -/
theorem op10103 : Curated100Frontier10103 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-10281 follows from the uniform cone over the cocountable reals. -/
theorem op10281 : Curated100Frontier10281 :=
  ⟨ConeSpace, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (UniformCone.injectivelyPathConnectedSpace_any) _), has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-10286 follows from the uniform cone over the cocountable reals. -/
theorem op10286 : Curated100Frontier10286 :=
  ⟨ConeSpace, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (UniformCone.injectivelyPathConnectedSpace_any) _),
      has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-10397 follows from the uniform cone over the cocountable reals. -/
theorem op10397 : Curated100Frontier10397 :=
  ⟨ConeSpace, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (UniformCone.injectivelyPathConnectedSpace_any) _), cone_kcSquare,
      cone_not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
