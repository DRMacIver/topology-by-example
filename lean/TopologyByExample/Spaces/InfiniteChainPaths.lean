/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainProjection
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Path connectedness in an infinite-chain extension

A section through a subset of the extension lifts paths of its projection.
Every fibre is totally ordered by specialisation, so each remaining
point can be joined to the section within its own fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] (o : Z)
  {S : Set (Space o)}

private theorem joinedIn_fibre {x y : Space o} (hx : x ∈ S) (hy : y ∈ S)
    (he : proj o x = proj o y) : JoinedIn S x y := by
  have h : SpecLe x y ∨ SpecLe y x := by
    rcases x with a | m <;> rcases y with b | n
    · rw [show a = b from he]
      exact Or.inl (specLe_refl _)
    · rw [show a = o from he]
      exact Or.inl (specLe_mu_z₀_pt o n)
    · rw [show b = o from he.symm]
      exact Or.inr (specLe_mu_z₀_pt o m)
    exact (le_total m n).imp (specLe_pt_pt o) (specLe_pt_pt o)
  rcases h with h | h
  · exact ((specLe_iff_specializes.mp h).joinedIn hy hx).symm
  exact (specLe_iff_specializes.mp h).joinedIn hx hy

variable [CompactSpace Z]

/-- Two points can be joined inside a set exactly when the projected
points can be joined inside the projection of that set. -/
theorem joinedIn_iff (h : ClosedResiduals o) {x y : Space o} (hx : x ∈ S) (hy : y ∈ S) :
    JoinedIn S x y ↔ JoinedIn (proj o '' S) (proj o x) (proj o y) := by
  refine ⟨fun hxy ↦ hxy.map (continuous_proj o).continuousOn, fun hxy ↦ ?_⟩
  obtain ⟨s, hs, hS⟩ := exists_section o S
  have hm := (hxy.map (continuous_section o h hs).continuousOn).mono hS
  exact (joinedIn_fibre o hx hm.mem.1 (hs _).symm).trans
    (hm.trans (joinedIn_fibre o hm.mem.2 hy (hs _)))

/-- Projection preserves and reflects path connectedness of all subsets. -/
theorem isPathConnected_iff (h : ClosedResiduals o) :
    IsPathConnected S ↔ IsPathConnected (proj o '' S) := by
  refine ⟨fun hp ↦ hp.image (continuous_proj o), fun hp ↦ ?_⟩
  obtain ⟨z, x, hx, rfl⟩ := hp.nonempty
  exact ⟨x, hx, fun _ hy ↦ (joinedIn_iff o h hx hy).mpr
    (hp.joinedIn _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy))⟩

/-- The extension is path connected precisely when the original space is. -/
theorem pathConnected_iff (h : ClosedResiduals o) :
    PathConnectedSpace (Space o) ↔ PathConnectedSpace Z := by
  have hs : Function.Surjective (proj o) := fun z ↦ ⟨mu o z, rfl⟩
  rw [pathConnectedSpace_iff_univ, isPathConnected_iff o h, image_univ, hs.range_eq,
    pathConnectedSpace_iff_univ]

variable [T1Space Z] [Nontrivial Z]

/-- Local path connectedness also transfers in both directions. -/
theorem locallyPathConnected_iff (h : ClosedResiduals o) :
    LocallyPathConnectedSpace (Space o) ↔ LocallyPathConnectedSpace Z := by
  constructor
  · intro hc
    refine ⟨fun z ↦ hasBasis_self.mpr fun U hu ↦ ?_⟩
    have hp : proj o ⁻¹' U ∈ 𝓝 (mu o z) := (continuous_proj o).continuousAt hu
    obtain ⟨V, ⟨hv, ht⟩, hs⟩ := (hc.path_connected_basis _).mem_iff.mp hp
    exact ⟨proj o '' V, (isOpenMap_proj o h).image_mem_nhds hv, ht.image (continuous_proj o),
      image_subset_iff.mpr hs⟩
  intro hc
  refine ⟨fun y ↦ hasBasis_self.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, ha, hp, hs⟩ := refine_open o h ho hy
  obtain ⟨B, ⟨hb, ht⟩, hba⟩ := (hc.path_connected_basis _).mem_iff.mp (ha.mem_nhds hp)
  have hw := (isOpen_window o y).mem_nhds (mem_window o y)
  refine ⟨proj o ⁻¹' B ∩ window o y, inter_mem ((continuous_proj o).continuousAt hb) hw,
    (isPathConnected_iff o h).mpr ?_, ?_⟩
  · rwa [image_window]
  exact (inter_subset_inter_left _ (preimage_mono hba)).trans (hs.trans hv)

end TopologyByExample.InfiniteChain
