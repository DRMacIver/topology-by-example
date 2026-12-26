/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainExtension
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Theorems.SpecializationContractions

/-!
# The homotopy type of an infinite-chain extension

The kernel lies below the identity pointwise in the specialisation order.
It follows that the two maps are homotopic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] [CompactSpace Z] (o : Z)

/-- Projection and inclusion give inverse homotopy equivalences. -/
def projectionEquiv : ContinuousMap.HomotopyEquiv (Space o) Z where
  toFun := ⟨proj o, continuous_proj o⟩
  invFun := ⟨mu o, continuous_mu o⟩
  left_inv := ContinuousMap.Homotopic.symm (SpecializationContractions.homotopic_of_specializes
    fun y ↦ specLe_iff_specializes.mp (specLe_kernel o y))
  right_inv := ContinuousMap.Homotopic.refl _

/-- Contractibility is equivalent for the extension and the original space. -/
theorem contractible_iff : ContractibleSpace (Space o) ↔ ContractibleSpace Z :=
  (projectionEquiv o).contractibleSpace_iff

/-- The whole extension is irreducible but has no generic point. -/
theorem not_quasiSober [Nontrivial Z] [T1Space Z] : ¬ QuasiSober (Space o) := by
  intro h
  have hn : (univ : Set (Space o)).Nonempty := ⟨mu o o, mem_univ _⟩
  have hi : IsIrreducible (univ : Set (Space o)) :=
    ⟨hn, (preirreducibleSpace o).isPreirreducible_univ⟩
  obtain ⟨y, hy⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨z, hz⟩ := exists_ne (proj o y)
  have he : SpecLe (mu o z) y := by
    change mu o z ∈ closure {y}
    rw [hy]
    exact mem_univ _
  exact hz (specLe_iff_eq.mp (specLe_iff_specializes.mpr
    ((specLe_iff_specializes.mp he).map (continuous_proj o))))

end TopologyByExample.InfiniteChain
