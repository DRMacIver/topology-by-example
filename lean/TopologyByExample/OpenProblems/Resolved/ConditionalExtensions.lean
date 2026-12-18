/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Operators.LeafBundle001
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.LeafBundle007
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.UniformConeCompact
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Two independent applications of extension operators

Each set-theoretic hypothesis is used only for its own starting space.
The cone adds paths but preserves the obstruction to local path connectedness.
The cofinite point destroys coherence while preserving uniqueness of sequence limits.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.ConditionalExtensions

open TopologicalSpace FrontierMined

/-- TBE-OP-5240 under the existence of a binary Souslin tree. -/
public theorem op5240 (h : SuslinLine.ExistsBinarySouslinTree) :
    OtherPropertiesRowMUA7x112RegularAndCompletelyNormalAndPathConnectedAndLoH2A5AED := by
  let X := SuslinProductCone.Interval h
  have : CompactSpace (UniformCone X) := UniformCone.compactSpace
  have : PerfectlyNormalSpace (UniformCone X) := UniformCone.perfectlyNormalSpace
  have : InjectivelyPathConnectedSpace (UniformCone X) :=
    UniformCone.injectivelyPathConnectedSpace_any
  refine ⟨UniformCone X, inferInstance, inferInstance,
    UniformCone.firstCountableTopology_iff.mpr inferInstance, UniformCone.locallyConnectedSpace,
    ?_, inferInstance, inferInstance, inferInstance⟩
  intro _
  have : LocallyPathConnectedSpace X := UniformCone.locallyPathConnectedSpace_of
  have : DiscreteTopology X := TotallyPathDisconnectedSpace.discreteTopology
  have : Finite X := finite_of_compact_of_discrete
  exact SuslinProductCone.interval_not_separable h inferInstance

/-- TBE-OP-10456 under diamond. The old compactum is infinite, ruling out coherence. -/
public theorem op10456 (h : OrdinalCombinatorics.Diamond) :
    Curated100Frontier10456 := by
  refine ⟨CofinitePoint (Fedorchuk.Space h), inferInstance,
    CofinitePoint.hereditarilySeparable_iff.mpr Fedorchuk.hereditarilySeparableSpace,
    SinglePointUnique.cofinitePoint_iff.mpr
      (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        Fedorchuk.not_hasNontrivialConvergentSequence), ?_⟩
  intro hc
  have : KCSpace (Fedorchuk.Space h) := kcSpace_of_t2Space
  have ha := CofinitePoint.anticompact_of_coherent hc
  exact Fedorchuk.not_finite h (Set.finite_univ_iff.mp (ha.finite_of_isCompact _ isCompact_univ))

end TopologyByExample.OpenProblems.Resolved.ConditionalExtensions
