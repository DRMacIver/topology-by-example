/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.VaughanChainValues
public import TopologyByExample.Theorems.LeafBundle032
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Size, tightness and isolated points of the chains over the Franklin–Rajagopalan plank

The product of the Franklin–Rajagopalan space with its one-point compactification contains a copy
of the compactification, so it is not countably tight. The Jones chain of this product and the
upper half of the chain contain the product as a level. So they are not countably tight either.
Both have the cardinality of the tower number, and both are scattered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace FranklinRajagopalan

/-- The product of the Franklin–Rajagopalan space with its one-point compactification is not
countably tight. -/
theorem not_countablyTightSpace_prod_onePoint :
    ¬ CountablyTightSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  onePoint_franklinRajagopalan_not_countableTightness
    (CompactHausdorff.countablyTight_of_isEmbedding (isEmbedding_prodMkRight (nat 0)))

/-- The product of the Franklin–Rajagopalan space with its one-point compactification is not
sequential. -/
theorem not_sequentialSpace_prod_onePoint :
    ¬ SequentialSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_countablyTightSpace_prod_onePoint CompactHausdorff.sequential_countablyTight

/-- The product of the Franklin–Rajagopalan space with its one-point compactification is not a
Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace_prod_onePoint :
    ¬ FrechetUrysohnSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_sequentialSpace_prod_onePoint inferInstance

end FranklinRajagopalan

private theorem infinite_plank : Infinite (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  infinite_iff.2 (TowerCardinalityCases.plank ▸ aleph0_lt_towerNumber.le)

namespace FranklinRajagopalanChain

/-- The Franklin–Rajagopalan chain has the cardinality of the tower number. -/
theorem mk_eq : #FranklinRajagopalanChain = 𝔱 :=
  have := infinite_plank
  data.mk_space_eq.trans TowerCardinalityCases.plank

/-- The Franklin–Rajagopalan chain has at most continuum many points. -/
theorem mk_le_continuum : #FranklinRajagopalanChain ≤ 𝔠 := mk_eq.trans_le towerNumber_le_continuum

/-- The Franklin–Rajagopalan chain is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace FranklinRajagopalanChain := fun _ ↦
  FranklinRajagopalan.not_countablyTightSpace_prod_onePoint
    (CompactHausdorff.countablyTight_of_isEmbedding (data.closedEmbedding_chart 0).isEmbedding)

/-- The Franklin–Rajagopalan chain is scattered. -/
theorem scatteredSpace : ScatteredSpace FranklinRajagopalanChain :=
  have := FranklinRajagopalan.scatteredSpace_prod_onePoint
  data.scatteredSpace

end FranklinRajagopalanChain

namespace HalfFranklinRajagopalanChain

open FranklinRajagopalanChain

/-- The half Franklin–Rajagopalan chain has the cardinality of the tower number. -/
theorem mk_eq : #HalfFranklinRajagopalanChain = 𝔱 :=
  have := infinite_plank
  data.mk_half_eq.trans TowerCardinalityCases.plank

/-- The half Franklin–Rajagopalan chain has at most continuum many points. -/
theorem mk_le_continuum : #HalfFranklinRajagopalanChain ≤ 𝔠 :=
  mk_eq.trans_le towerNumber_le_continuum

/-- The half Franklin–Rajagopalan chain is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace HalfFranklinRajagopalanChain := fun _ ↦
  FranklinRajagopalan.not_countablyTightSpace_prod_onePoint
    (CompactHausdorff.countablyTight_of_isEmbedding
      ((data.closedEmbedding_chart 0).isEmbedding.codRestrict data.half
        fun y ↦ data.chart_mem_half le_rfl y))

/-- The half Franklin–Rajagopalan chain is scattered. -/
theorem scatteredSpace : ScatteredSpace HalfFranklinRajagopalanChain :=
  have := FranklinRajagopalanChain.scatteredSpace
  .of_injective Subtype.val_injective continuous_subtypeVal

end HalfFranklinRajagopalanChain

end TopologyByExample
