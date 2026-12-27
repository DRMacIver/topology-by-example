/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainCoSober
public import TopologyByExample.Spaces.InfiniteChainCore
public import TopologyByExample.Spaces.InfiniteChainPaths
public import TopologyByExample.Spaces.InfiniteChainSequences
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Spaces.VanDouwenProperties

/-!
# Infinite-chain extensions with compact-closed seeds

An extension of a compact-closed seed can be co-sober with a kernel
image that fails co-sobriety. Coherence survives the extension, while
first countability and core compactness are both impossible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] [CompactSpace Z]
  [T1Space Z] [Nontrivial Z] (o : Z)

/-- A countable seed admits no nonconstant path, even after projection
from the extension. -/
theorem not_pathConnected_of_countable [Countable Z] :
    ¬ PathPreconnectedSpace (Space o) := by
  intro h
  obtain ⟨z, hz⟩ := exists_ne o
  exact hz ((h.joined (mu o z) (mu o o)).map (continuous_proj o)).eq_of_countable

variable [KCSpace Z]

omit [Nontrivial Z] in
/-- Intersections of compact sets in the seed are compact by closedness. -/
theorem coherent_of_kc : CoherentSpace (Space o) :=
  (coherentSpace_iff o (closedResiduals_of_kc o)).mpr coherentSpace_of_kcSpace

omit [T1Space Z] in
/-- First countability would make the original compact-closed seed Hausdorff. -/
theorem not_firstCountable_of_kc : ¬ FirstCountableTopology (Space o) := by
  intro h
  have : FirstCountableTopology Z := (isEmbedding_mu o).firstCountableTopology
  have : UniqueSequentialLimitsSpace Z := uniqueSequentialLimitsSpace_of_kcSpace
  have : T2Space Z := TopologyByExample.VanDouwen.t2Space_of_unique_sequential_limits
    fun _ _ _ ↦ UniqueSequentialLimitsSpace.eq_of_tendsto
  exact not_subsingleton Z subsingleton_of_preirreducibleSpace_of_t2Space

/-- Core compactness would imply local compactness and hence Hausdorffness
for the original compact-closed seed. -/
theorem not_coreCompact_of_kc : ¬ CoreCompactSpace (Space o) := by
  intro h
  have : CoreCompactSpace Z := (coreCompact_iff o (closedResiduals_of_kc o)).mp h
  have : WellFilteredSpace Z := wellFilteredSpace_of_kcSpace
  have : CoherentSpace Z := coherentSpace_of_kcSpace
  have : LocallyCompactSpace Z := locallyCompactSpace_of_wellFiltered_of_coreCompact
  have : T2Space Z := t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact
  exact not_subsingleton Z subsingleton_of_preirreducibleSpace_of_t2Space

/-- A co-sober space whose continuous kernel has a non-co-sober range. -/
theorem kernel_counterexample (h : SingletonsAway o) :
    IsCoSoberSpace (Space o) ∧ ¬ IsCoSoberSpace (range (kernel o)) :=
  ⟨(coSober_iff o (closedResiduals_of_kc o)).mpr h,
    not_isCoSoberSpace_range_kernel o not_isCoSoberSpace⟩

end TopologyByExample.InfiniteChain
