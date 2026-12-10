/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.LSigmaGroup.Network

/-!
# `LΣ(≤ n)` topological groups have a countable network

A Hausdorff topological group `G` is completely regular. If it is an `LΣ(≤ n)`-space, it has a
`G_δ` point, hence by homogeneity `{1} = ⋂ⱼ Uⱼ` with each `Uⱼ` open. For each `j` choose a closed
symmetric neighbourhood `Vⱼ` of `1` with `Vⱼ * Vⱼ ⊆ Uⱼ`. Since `G` is Lindelöf, countably many
translates of the interiors of the `Vⱼ` cover `G`, and these translates separate points in the
sense needed for a countable network.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.LSigmaGroup

universe u

/-- A Hausdorff topological group that is an `LΣ(≤ n)`-space has a countable network. -/
theorem exists_countable_network_of_group {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] {n : ℕ} (h : IsLSigmaLeFin G n) :
    ∃ 𝒩 : Set (Set G), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨M, _, _, Φ, hcover, hΦ, husc⟩ := h
  have : CompletelyRegularSpace G := by
    let _ := IsTopologicalGroup.rightUniformSpace G
    infer_instance
  have hfin : ∀ m, (Φ m).Finite := fun m => (hΦ m).2.1
  obtain ⟨g, hg⟩ := exists_isGδ_singleton hcover hfin (fun m => (hΦ m).2.2) husc
  have h1 : IsGδ ({1} : Set G) := by
    have : ({1} : Set G) = (fun h => g * h) ⁻¹' {g} := by ext; simp
    rw [this]
    exact hg.preimage (continuous_const.mul continuous_id)
  obtain ⟨U, hUo, hU⟩ := h1.eq_iInter_nat
  have h1U : ∀ j, (1 : G) ∈ U j := fun j => mem_iInter.1 (hU ▸ mem_singleton 1) j
  choose V hV hVc hVinv hVU using
    fun j => exists_closed_nhds_one_inv_eq_mul_subset ((hUo j).mem_nhds (h1U j))
  have hcov : ∀ j, ∃ S : Set G, S.Countable ∧
      ⋃ s ∈ S, (fun h => s⁻¹ * h) ⁻¹' interior (V j) = univ := fun j =>
    exists_countable_cover hcover hfin husc _
      (fun _ => isOpen_interior.preimage (continuous_const.mul continuous_id))
      (fun _ => by simpa using mem_interior_iff_mem_nhds.2 (hV j))
  choose S hS hScov using hcov
  refine exists_countable_network hcover hfin husc
    (𝒲 := ⋃ j, (fun s => (fun h => s⁻¹ * h) ⁻¹' interior (V j)) '' S j)
    (countable_iUnion fun j => (hS j).image _) ?_
  intro x y hxy
  have hne : x⁻¹ * y ∉ ({1} : Set G) := by
    simpa [inv_mul_eq_one] using hxy
  rw [hU, mem_iInter, not_forall] at hne
  obtain ⟨j, hj⟩ := hne
  have hx : x ∈ ⋃ s ∈ S j, (fun h => s⁻¹ * h) ⁻¹' interior (V j) := hScov j ▸ mem_univ x
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
  refine ⟨_, mem_iUnion.2 ⟨j, mem_image_of_mem _ hs⟩, hxs, fun hy => hj ?_⟩
  have hcl : closure ((fun h => s⁻¹ * h) ⁻¹' interior (V j)) ⊆ (fun h => s⁻¹ * h) ⁻¹' V j :=
    closure_minimal (preimage_mono interior_subset)
      ((hVc j).preimage (continuous_const.mul continuous_id))
  have hy' : s⁻¹ * y ∈ V j := hcl hy
  have hx' : s⁻¹ * x ∈ V j := interior_subset hxs
  have heq : x⁻¹ * y = (s⁻¹ * x)⁻¹ * (s⁻¹ * y) := by group
  rw [heq]
  refine hVU j (Set.mul_mem_mul ?_ hy')
  rw [← hVinv j, Set.mem_inv, inv_inv]
  exact hx'

end TopologyByExample.OpenProblems.Solutions.LSigmaGroup
