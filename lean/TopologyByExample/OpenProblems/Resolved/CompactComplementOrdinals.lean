/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CompactComplementTests
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact complements of countable ordinals and of the weak P-point deletion

For TBE-OP-9651, use the compact-complement topology on the countable
ordinals. For TBE-OP-9542 and TBE-OP-10388, apply the same construction to
the weak P-point deletion and take the upper Vietoris space of finite sets.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactComplementOrdinals

open CompactComplementCopy

/-- The compact-complement topology on the countable ordinals witnesses TBE-OP-9651. -/
public theorem op9651 : FrontierMined.Curated100Frontier9651 := by
  refine ⟨CompactComplementCopy OmegaOne, inferInstance, hereditarilyLindelof ?_,
    uniqueSequentialLimits OmegaOne.omegaBounded, fun hw ↦
      OmegaOne.not_compactSpace (compactSpace_of_wellFiltered hw)⟩
  intro K hk
  obtain ⟨a, ha⟩ := hk.bddAbove
  exact (OmegaOne.countable_Iic a).mono ha

assert_standard_axioms op9651

open UpperVietorisFinite

/-- The finite subsets of the compact-complement copy of the weak P-point
deletion witness TBE-OP-9542. -/
public theorem op9542 : FrontierMined.Curated100Frontier9542 := by
  refine ⟨UV CoWeakPPointDeletion, inferInstance, ultraconnectedSpace,
    no_sequence_copy WeakPPointDeletion.omegaBounded
      CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, ?_⟩
  intro hw
  exact WeakPPointDeletion.not_compactSpace (compactSpace_of_wellFiltered (wellFiltered_of_uv hw))

assert_standard_axioms op9542

/-- TBE-OP-10388 follows because ultraconnected spaces are normal. -/
public theorem op10388 : FrontierMined.Curated100Frontier10388 := by
  obtain ⟨X, t, h, hn, hw⟩ := op9542
  exact ⟨X, t, inferInstance, hn, hw⟩

assert_standard_axioms op10388

end TopologyByExample.OpenProblems.Solutions.CompactComplementOrdinals
