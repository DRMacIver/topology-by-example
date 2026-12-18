/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Spaces.CofinalFlips
import all TopologyByExample.Spaces.CofinalFlips
import Mathlib.Tactic.TypeStar

/-!
# Countably compact sets in regular scattered spaces

A closed neighbourhood isolating one cluster point among all cluster points
gives a convergent subsequence. This extends the compact Hausdorff argument
from `CompactHausdorffCore` to countably compact subsets.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [RegularSpace X] [ScatteredSpace X]

/-- In a regular scattered space, each countably compact set is sequentially compact. -/
theorem isSeqCompact_of_countablyCompact_regular_scattered {A : Set X}
    (hA : IsCountablyCompact A) : IsSeqCompact A := by
  intro f hf
  let L := {x ∈ A | MapClusterPt x atTop f}
  obtain ⟨a, ha, hc⟩ := hA.seq_clusterPt f (.of_forall hf)
  obtain ⟨x, ⟨hx, hcx⟩, U, hU, hiso⟩ :=
    (scatteredSpace_iff_exists_isolated.mp inferInstance) L ⟨a, ha, hc⟩
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨φ, hφ, hmem⟩ := extraction_of_frequently_atTop
    (mapClusterPt_iff_frequently.mp hcx K hk)
  refine ⟨x, hx, φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro V hv hxv
  by_contra hn
  obtain ⟨ψ, hψ, hout⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨y, hy, hcy⟩ := hA.seq_clusterPt (f ∘ (φ ∘ ψ))
    (.of_forall fun n ↦ hf (φ (ψ n)))
  have hyK := hkc.mem_of_mapClusterPt hcy (.of_forall fun n ↦ hmem (ψ n))
  have hyV := hv.isClosed_compl.mem_of_mapClusterPt hcy (.of_forall hout)
  have hyL : y ∈ L := ⟨hy, hcy.of_comp (hφ.tendsto_atTop.comp hψ.tendsto_atTop)⟩
  exact hyV ((mem_singleton_iff.mp (hiso ⟨hku hyK, hyL⟩)).symm ▸ hxv)

/-- The whole-space case. -/
theorem seqCompact_regular_scattered [CountablyCompactSpace X] : SeqCompactSpace X :=
  ⟨isSeqCompact_of_countablyCompact_regular_scattered
    CountablyCompactSpace.isCountablyCompact_univ⟩

/-- Sequential discreteness now forces all countably compact subsets to be finite. -/
theorem stronglyKC_regular_scattered [SequentiallyDiscreteSpace X] : StronglyKCSpace X := by
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  constructor
  intro A hA
  suffices A.Finite from this.isClosed
  by_contra hinf
  let e := Set.Infinite.natEmbedding A hinf
  let u : ℕ → X := (↑) ∘ e
  have hu : Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨x, _, φ, hφ, hc⟩ := isSeqCompact_of_countablyCompact_regular_scattered hA
    (x := u) (fun n ↦ (e n).property)
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hc)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n))
    ((hu.comp hφ.injective) ((hn n le_rfl).trans (hn (n + 1) (Nat.le_succ n)).symm))

namespace CofinalFlips

/-- A neighbourhood of the limiting point misses at most countably many points. -/
theorem strategicallyRothberger : CoverGames.Wins .point .one .history space := by
  apply CoverGames.strategic_of_cocountable top
  intro U ho ht
  refine (((converge ho ht).image pt).union (countable_range nat)).mono fun x hx ↦ ?_
  rcases cases_pt x with rfl | ⟨j, rfl⟩ | ⟨n, rfl⟩
  · exact (hx ht).elim
  · exact Or.inl ⟨_, hx, rfl⟩
  · exact Or.inr (mem_range_self n)

end CofinalFlips
end TopologyByExample
