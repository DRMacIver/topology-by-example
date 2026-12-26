/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainCofinite
public import TopologyByExample.Spaces.InfiniteChainKC
public import TopologyByExample.Spaces.InfiniteChainLocal
public import TopologyByExample.Spaces.InfiniteChainOrder
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Examples of infinite-chain extensions

The compact co-sober kernel example of Xu, Xu, Ji and Qiu uses
van Douwen's countable compact-closed space. Cofinite seeds furnish
examples with different countability and compactness properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] (o : Z)

/-- The old copy and the chain form a partition into two nondegenerate
connected sets. -/
theorem not_biconnectedSpace [Nontrivial Z] : ¬ BiconnectedSpace (Space o) := by
  have ht : IsPathConnected (range (pt o)) := by
    refine ⟨pt o 0, mem_range_self _, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact ((specLe_iff_specializes.mp (specLe_pt_pt o (Nat.zero_le n))).joinedIn
      (mem_range_self n) (mem_range_self _)).symm
  refine not_biconnectedSpace_of_partition (isPreconnected_range (continuous_mu o))
    ht.isConnected.isPreconnected ?_ ?_ ?_ ?_
  · rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨n, hn⟩
    cases hn
  · exact eq_univ_iff_forall.mpr (by
      rintro (x | n)
      · exact Or.inl ⟨x, rfl⟩
      exact Or.inr ⟨n, rfl⟩)
  · obtain ⟨z, hz⟩ := exists_ne o
    intro h
    exact hz (Sum.inl.inj (h (mem_range_self z) (mem_range_self o)))
  intro h
  exact Nat.zero_ne_one (Sum.inr.inj (h (mem_range_self 0) (mem_range_self 1)))

variable [CompactSpace Z]

/-- A dense subset of the old space remains dense and the projection is onto. -/
theorem separable_iff : SeparableSpace (Space o) ↔ SeparableSpace Z := by
  have hs : Function.Surjective (proj o) := fun z ↦ ⟨mu o z, rfl⟩
  exact ⟨fun _ ↦ hs.denseRange.separableSpace (continuous_proj o),
    fun _ ↦ (dense_mu o).separableSpace (continuous_mu o)⟩

/-- Any cofinite seed gives a separable extension. -/
theorem separable_of_cofinite [HasCofiniteTopology Z] : SeparableSpace (Space o) := by
  have := HasCofiniteTopology.canonical (A := Z)
  have : SeparableSpace (_root_.CofiniteTopology Z) := CofiniteTopology.separableSpace
  let e := (HasCofiniteTopology.homeomorph (_root_.CofiniteTopology.of (X := Z))).symm
  exact (separable_iff o).mpr (e.surjective.denseRange.separableSpace e.continuous)

/-- Van Douwen's seed has singleton compact irreducibles off every mark. -/
theorem vanDouwen_singletonsAway (d : MADSlicing.LabelledFamily)
    (x : TopologyByExample.VanDouwen.Space d) : SingletonsAway x := by
  intro K hn hc hx hi
  exact OpenProblems.Solutions.CoSober.VanDouwen.eq_singleton_of_isKIrr d hn hc
    (fun e ↦ hx (e.symm ▸ mem_univ x)) hi

open Cardinal in
/-- The cofinite real line has at least continuum many points. -/
theorem continuum_le_cofinite_real : 𝔠 ≤ #(_root_.CofiniteTopology ℝ) := by
  rw [← mk_congr (_root_.CofiniteTopology.of (X := ℝ)), mk_real]

end TopologyByExample.InfiniteChain
