/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainCompact
public import TopologyByExample.Spaces.InfiniteChainBases

/-!
# Projection and sections of an infinite-chain extension

The old trace and the projection of an open set differ at most at the
mark. Closed residuals make each such projection open and ensure that
every section of the projection is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} (o : Z)

/-- Even with a level restriction, every fibre still has a representative. -/
theorem image_window (y : Space o) (A : Set Z) :
    proj o '' (proj o ⁻¹' A ∩ window o y) = A := by
  refine subset_antisymm (image_subset_iff.mpr inter_subset_left) ?_
  intro z hz
  rcases y with x | n
  · exact ⟨mu o z, ⟨hz, mem_univ _⟩, rfl⟩
  by_cases h : z = o
  · subst z
    exact ⟨pt o n, ⟨hz, le_refl n⟩, rfl⟩
  exact ⟨mu o z, ⟨hz, h⟩, rfl⟩

/-- A section can be chosen through any given subset above its projection. -/
theorem exists_section (S : Set (Space o)) :
    ∃ s : Z → Space o, Function.RightInverse s (proj o) ∧ s '' (proj o '' S) ⊆ S := by
  classical
  have h (z : Z) : ∃ y : Space o, proj o y = z ∧ (z ∈ proj o '' S → y ∈ S) := by
    by_cases hz : z ∈ proj o '' S
    · obtain ⟨y, hy, he⟩ := hz
      exact ⟨y, he, fun _ ↦ hy⟩
    exact ⟨mu o z, rfl, fun h ↦ (hz h).elim⟩
  choose s he hs using h
  exact ⟨s, he, image_subset_iff.mpr fun z hz ↦ hs z hz⟩

variable [TopologicalSpace Z] [PreirreducibleSpace Z]

private theorem intermediate_open (h : ClosedResiduals o) {U : Set (Space o)} (hu : IsOpen U)
    {V : Set Z} (hl : mu o ⁻¹' U ⊆ V) (hr : V ⊆ proj o '' U) : IsOpen V := by
  by_cases he : V ⊆ mu o ⁻¹' U
  · rw [subset_antisymm he hl]
    exact hu.preimage (continuous_mu o)
  obtain ⟨z, hz, hn⟩ := not_subset.mp he
  obtain ⟨x | n, hy, rfl⟩ := hr hz
  · exact (hn hy).elim
  have ht := (isOpen_iff o).mp hu
  obtain ⟨hne, hc⟩ := ht.residual n hy
  have hv : V = mu o ⁻¹' U ∪ {o} := by
    refine subset_antisymm ?_ (union_subset hl (singleton_subset_iff.mpr hz))
    intro z hz
    by_cases hzo : z = o
    · exact Or.inr hzo
    exact Or.inl ((mem_image_proj o hzo).mp (hr hz))
  rw [hv]
  exact isClosed_compl_iff.mp (h _ ht.isOpen_trace hne hc)

/-- The projection is an open map. -/
theorem isOpenMap_proj (h : ClosedResiduals o) : IsOpenMap (proj o) := by
  intro U hu
  exact intermediate_open o h hu (fun z hz ↦ ⟨mu o z, hz, rfl⟩) (Subset.refl _)

/-- Every section of the projection is continuous. -/
theorem continuous_section (h : ClosedResiduals o) {s : Z → Space o}
    (hs : Function.RightInverse s (proj o)) : Continuous s := by
  apply continuous_def.mpr
  intro U hu
  refine intermediate_open o h hu ?_ (fun z hz ↦ ⟨s z, hz, hs z⟩)
  intro z hz
  apply old_open_lift o hu
  rw [mem_preimage, hs z]
  exact hz

end TopologyByExample.InfiniteChain
