/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainBases

/-!
# Sequences in an infinite-chain extension

Every sequence converging after projection converges to the corresponding
old point. The additional restriction at each chain point also allows
limits witnessing the Fréchet–Urysohn property to be lifted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] [CompactSpace Z] (o : Z)

/-- Sequential compactness is equivalent for the extension and the original space. -/
theorem seqCompact_iff : SeqCompactSpace (Space o) ↔ SeqCompactSpace Z := by
  constructor
  · intro h
    have hs : Function.Surjective (proj o) := fun z ↦ ⟨mu o z, rfl⟩
    refine ⟨?_⟩
    rw [← hs.range_eq]
    exact IsSeqCompact.range (continuous_proj o).seqContinuous
  intro h
  refine ⟨?_⟩
  intro u _
  obtain ⟨z, φ, hp, ht⟩ := SeqCompactSpace.tendsto_subseq (proj o ∘ u)
  refine ⟨mu o z, mem_univ _, φ, hp, ?_⟩
  rw [nhds_mu o, tendsto_comap_iff]
  exact ht

variable [T1Space Z] [Nontrivial Z]

/-- Convergence is projected convergence with an eventual level restriction. -/
theorem tendsto_iff (h : ClosedResiduals o) {ι : Type*} {u : ι → Space o}
    {l : Filter ι} {y : Space o} :
    Tendsto u l (𝓝 y) ↔ Tendsto (proj o ∘ u) l (𝓝 (proj o y)) ∧
      ∀ᶠ i in l, u i ∈ window o y := by
  rw [nhds_eq o h, tendsto_inf, tendsto_comap_iff, tendsto_principal]

/-- The Fréchet–Urysohn property is preserved and reflected. -/
theorem frechetUrysohn_iff (h : ClosedResiduals o) :
    FrechetUrysohnSpace (Space o) ↔ FrechetUrysohnSpace Z := by
  refine ⟨fun _ ↦ (isEmbedding_mu o).toIsInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  intro S y hy
  have hc : proj o y ∈ closure (proj o '' (S ∩ window o y)) := by
    apply mem_closure_iff.mpr
    intro V hv hp
    have hw := (hv.preimage (continuous_proj o)).inter (isOpen_window o y)
    obtain ⟨x, ⟨hx, hwx⟩, hs⟩ := mem_closure_iff.mp hy _ hw ⟨hp, mem_window o y⟩
    exact ⟨_, hx, x, ⟨hs, hwx⟩, rfl⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hc
  choose v hv he using hu
  refine ⟨v, fun n ↦ (hv n).1, (tendsto_iff o h).mpr
    ⟨?_, Eventually.of_forall fun n ↦ (hv n).2⟩⟩
  simpa only [Function.comp_def, he] using ht

end TopologyByExample.InfiniteChain
