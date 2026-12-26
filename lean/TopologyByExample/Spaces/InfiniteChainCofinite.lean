/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainCoSober
public import TopologyByExample.Spaces.InfiniteChainHomotopy
public import TopologyByExample.Spaces.InfiniteChainPaths
public import TopologyByExample.Spaces.InfiniteChainSequences
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.HomotopyMore

/-!
# Infinite-chain extensions of cofinite spaces

Every subset of a cofinite seed is compact. Splitting off one point
therefore shows that the compact irreducibles are singletons. This
gives co-sober extensions in all infinite cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] (o : Z)

/-- A Noetherian T₁ space has only singleton compact irreducibles. -/
theorem singletonsAway_of_noetherian [NoetherianSpace Z] [T1Space Z] :
    SingletonsAway o := by
  intro K hn _ _ hi
  obtain ⟨z, hz⟩ := hn
  have he : K = {z} ∪ (K \ {z}) := by
    rw [union_sdiff_self, union_eq_self_of_subset_left (singleton_subset_iff.mpr hz)]
  rcases hi.eq_or_eq isCompact_singleton (isSaturatedSet_of_t1Space _)
    (NoetherianSpace.isCompact _) (isSaturatedSet_of_t1Space _) he with h | h
  · exact ⟨z, h⟩
  exact ((show z ∈ K \ {z} from h ▸ hz).2 rfl).elim

variable [HasCofiniteTopology Z]

private def cofiniteEquiv : Z ≃ₜ _root_.CofiniteTopology Z :=
  have := HasCofiniteTopology.canonical (A := Z)
  HasCofiniteTopology.homeomorph _root_.CofiniteTopology.of

/-- The residuals for a cofinite seed are finite. -/
theorem closedResiduals_of_cofinite : ClosedResiduals o := by
  have : T1Space Z := HasCofiniteTopology.t1
  intro U ho hn _
  exact (((HasCofiniteTopology.out U).mp ho hn).subset
    (compl_subset_compl.mpr subset_union_left)).isClosed

variable [PreirreducibleSpace Z] [CompactSpace Z]

/-- Every subset of a cofinite-seed extension is compact. -/
theorem noetherian_of_cofinite : NoetherianSpace (Space o) :=
  (noetherianSpace_iff o (closedResiduals_of_cofinite o)).mpr HasCofiniteTopology.noetherian

/-- Extensions of cofinite spaces are sequentially compact. -/
theorem seqCompact_of_cofinite : SeqCompactSpace (Space o) := by
  have : SeqCompactSpace (_root_.CofiniteTopology Z) := CofiniteTopology.seqCompactSpace
  let e := (cofiniteEquiv (Z := Z)).symm
  refine (seqCompact_iff o).mpr ⟨?_⟩
  rw [← e.surjective.range_eq]
  exact IsSeqCompact.range e.continuous.seqContinuous

open Cardinal in
/-- Once the seed has at least continuum many points the extension contracts. -/
theorem contractible_of_cofinite (hc : 𝔠 ≤ #Z) : ContractibleSpace (Space o) :=
  (contractible_iff o).mpr ((cofiniteEquiv (Z := Z)).contractibleSpace_iff.mpr
    (HomotopyMore.cofinite hc))

/-- A cofinite seed of uncountable size does not give a first-countable extension. -/
theorem not_firstCountable_of_cofinite [Uncountable Z] :
    ¬ FirstCountableTopology (Space o) := by
  intro h
  have : FirstCountableTopology Z := (isEmbedding_mu o).firstCountableTopology
  exact CofiniteTopology.not_firstCountableTopology (X := Z)
    (cofiniteEquiv.symm.isEmbedding.firstCountableTopology)

variable [T1Space Z] [Nontrivial Z]

/-- All infinite cofinite seeds give co-sober extensions. -/
theorem coSober_of_cofinite : IsCoSoberSpace (Space o) := by
  have : NoetherianSpace Z := HasCofiniteTopology.noetherian
  exact (coSober_iff o (closedResiduals_of_cofinite o)).mpr (singletonsAway_of_noetherian o)

/-- All cofinite seeds give Fréchet–Urysohn extensions. -/
theorem frechetUrysohn_of_cofinite : FrechetUrysohnSpace (Space o) := by
  have : FrechetUrysohnSpace (_root_.CofiniteTopology Z) :=
    FamilyMainClosures.cofinite_frechetUrysohnSpace
  exact (frechetUrysohn_iff o (closedResiduals_of_cofinite o)).mpr
    cofiniteEquiv.isEmbedding.toIsInducing.frechetUrysohnSpace

/-- A countable cofinite seed gives a second-countable extension. -/
theorem secondCountable_of_cofinite [Countable Z] : SecondCountableTopology (Space o) := by
  have : SecondCountableTopology (_root_.CofiniteTopology Z) :=
    CofiniteTopology.secondCountableTopology
  exact (secondCountable_iff o (closedResiduals_of_cofinite o)).mpr
    cofiniteEquiv.isEmbedding.secondCountableTopology

open Cardinal in
/-- A cofinite seed of cardinality at least continuum gives a locally
path connected extension. -/
theorem locallyPathConnected_of_cofinite (hc : 𝔠 ≤ #Z) :
    LocallyPathConnectedSpace (Space o) := by
  have : LocallyPathConnectedSpace (_root_.CofiniteTopology Z) :=
    CofiniteTopology.locallyPathConnectedSpace hc
  exact (locallyPathConnected_iff o (closedResiduals_of_cofinite o)).mpr
    cofiniteEquiv.symm.locallyPathConnectedSpace

end TopologyByExample.InfiniteChain
