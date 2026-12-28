/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Bounded

/-!
# Connectedness across a frontier

A preconnected set can replace a piece of another preconnected set if it contains
the part of the cut frontier in that set. Applied in small neighbourhoods, this
shows that a closed set in a locally connected space inherits local connectedness
from any locally connected subset containing its frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

section Topology

variable {X : Type*} [TopologicalSpace X] {A B D S : Set X}

/-- Replace the part of `A` in `D` by a preconnected set `B` containing the entire
transition through `frontier D`. If the cut misses `A`, the last hypothesis asks
that the added set touch `A`. -/
theorem isPreconnected_sdiff_union_of_frontier_subset
    (hA : IsPreconnected A) (hB : IsPreconnected B) (hf : A ∩ frontier D ⊆ B)
    (hmeet : (A ∩ (D ∪ B)).Nonempty) :
    IsPreconnected ((A \ D) ∪ B) := by
  have oneSide (u v : Set X) (hu : IsOpen u) (hv : IsOpen v)
      (hcover : (A \ D) ∪ B ⊆ u ∪ v) (hdis : ((A \ D) ∪ B) ∩ (u ∩ v) = ∅)
      (hBu : B ⊆ u) : (A \ D) ∪ B ⊆ u := by
    have inside : ∀ x ∈ A, x ∈ closure D → x ∈ u ∪ interior D := by
      intro x hx hxD
      exact or_iff_not_imp_right.mpr fun h ↦ hBu (hf ⟨hx, hxD, h⟩)
    have cov : A ⊆ (u ∪ interior D) ∪ (v \ closure D) := by
      intro x hx
      by_cases hxD : x ∈ closure D
      · exact Or.inl (inside x hx hxD)
      · exact (hcover (Or.inl ⟨hx, fun h ↦ hxD (subset_closure h)⟩)).imp
          Or.inl fun h ↦ ⟨h, hxD⟩
    have dis : A ∩ ((u ∪ interior D) ∩ (v \ closure D)) = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr ?_
      rintro x ⟨hx, hxu | hxi, hxv, hxc⟩
      · exact eq_empty_iff_forall_notMem.mp hdis x
          ⟨Or.inl ⟨hx, fun h ↦ hxc (subset_closure h)⟩, hxu, hxv⟩
      · exact hxc (subset_closure (interior_subset hxi))
    obtain ⟨x, hx, hxm⟩ := hmeet
    have hax : x ∈ u ∪ interior D :=
      hxm.elim (fun h ↦ inside x hx (subset_closure h)) fun h ↦ Or.inl (hBu h)
    have huA := (isPreconnected_iff_subset_of_disjoint.mp hA _ _
      (hu.union isOpen_interior) (hv.sdiff isClosed_closure) cov dis).resolve_right
        fun hav ↦ eq_empty_iff_forall_notMem.mp dis x ⟨hx, hax, hav hx⟩
    exact union_subset (fun _ h ↦ (huA h.1).resolve_right (fun hi ↦ h.2 (interior_subset hi))) hBu
  rw [isPreconnected_iff_subset_of_disjoint]
  intro u v hu hv hcover hdis
  have hd : B ∩ (u ∩ v) = ∅ :=
    eq_empty_of_subset_empty ((inter_subset_inter_left _ subset_union_right).trans hdis.le)
  rcases isPreconnected_iff_subset_of_disjoint.mp hB u v hu hv
      (subset_union_right.trans hcover) hd with h | h
  · exact Or.inl (oneSide u v hu hv hcover hdis h)
  · exact Or.inr (oneSide v u hv hu (hcover.trans (union_comm ..).le)
      (by rwa [inter_comm v u]) h)

/-- A preconnected subset of a closed set containing its frontier suffices to
connect the entire set, in a preconnected ambient space. -/
theorem isPreconnected_of_frontier_subset [PreconnectedSpace X]
    (hB : IsPreconnected B) (hf : frontier S ⊆ B) (hBS : B ⊆ S) :
    IsPreconnected S := by
  by_cases hS : S = univ
  · rw [hS]
    exact isPreconnected_univ
  obtain ⟨x, hx⟩ := (Set.ne_univ_iff_exists_notMem S).mp hS
  have h := isPreconnected_sdiff_union_of_frontier_subset (D := Sᶜ)
    isPreconnected_univ hB (by rwa [univ_inter, frontier_compl]) ⟨x, mem_univ _, Or.inl hx⟩
  rwa [← compl_eq_univ_sdiff, compl_compl, union_eq_self_of_subset_right hBS] at h

/-- Local connectedness of a subspace in terms of ambient neighbourhoods. -/
theorem locallyConnectedSpace_iff_ambient_nhds (S : Set X) :
    LocallyConnectedSpace S ↔ ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x,
      ∃ T ⊆ S ∩ U, V ∩ S ⊆ T ∧ IsPreconnected T := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  constructor
  · intro h x hx U hU
    obtain ⟨W, hw, hwc, hwu⟩ := h ⟨x, hx⟩ (Subtype.val ⁻¹' U)
      (continuous_subtypeVal.continuousAt.preimage_mem_nhds hU)
    rw [nhds_subtype, Filter.mem_comap] at hw
    obtain ⟨V, hV, hvw⟩ := hw
    refine ⟨V, hV, Subtype.val '' W, image_subset_iff.mpr (fun y hy ↦ ⟨y.property, hwu hy⟩),
      fun y hy ↦ ⟨⟨y, hy.2⟩, hvw hy.1, rfl⟩, hwc.image _ continuous_subtypeVal.continuousOn⟩
  · intro h x W hW
    rw [nhds_subtype, Filter.mem_comap] at hW
    obtain ⟨U, hU, huw⟩ := hW
    obtain ⟨V, hV, T, ht, hvt, htc⟩ := h x x.property _ hU
    refine ⟨Subtype.val ⁻¹' T, ?_, IsInducing.subtypeVal.isPreconnected_image.mp ?_,
      (preimage_mono (ht.trans inter_subset_right)).trans huw⟩
    · rw [nhds_subtype, Filter.mem_comap]
      exact ⟨V, hV, fun y hy ↦ hvt ⟨hy, y.property⟩⟩
    · rwa [image_preimage_eq_of_subset (by
          rw [Subtype.range_val]
          exact ht.trans inter_subset_left)]

/-- Local connectedness passes from a subset containing the frontier to the whole
closed set. The ambient space need only be locally connected. -/
theorem locallyConnectedSpace_of_frontier_subset [LocallyConnectedSpace X]
    [LocallyConnectedSpace B] (hf : frontier S ⊆ B) (hBS : B ⊆ S) :
    LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_ambient_nhds]
  intro x hx U hU
  by_cases h : x ∈ B
  · obtain ⟨V, hV, T, ht, hvt, htc⟩ :=
      (locallyConnectedSpace_iff_ambient_nhds B).mp inferInstance x h U hU
    obtain ⟨A, ha, hac, has⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp inferInstance x _ (Filter.inter_mem hU hV)
    refine ⟨A, ha, (A \ Sᶜ) ∪ T, ?_, ?_,
      isPreconnected_sdiff_union_of_frontier_subset hac htc ?_ ?_⟩
    · exact union_subset (fun _ hy ↦ ⟨not_not.mp hy.2, (has hy.1).1⟩)
        (ht.trans (inter_subset_inter hBS Subset.rfl))
    · exact fun y hy ↦ Or.inl ⟨hy.1, not_not.mpr hy.2⟩
    · rw [frontier_compl]
      exact fun y hy ↦ hvt ⟨(has hy.1).2, hf hy.2⟩
    · exact ⟨x, mem_of_mem_nhds ha, Or.inr (hvt ⟨mem_of_mem_nhds hV, h⟩)⟩
  · have hs : S ∈ 𝓝 x :=
      mem_interior_iff_mem_nhds.mp <|
        (mem_interior_iff_notMem_frontier hx).mpr fun hf' ↦ h (hf hf')
    obtain ⟨A, ha, hac, has⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp inferInstance x _ (Filter.inter_mem hs hU)
    exact ⟨A, ha, A, has, inter_subset_left, hac⟩

/-- A closed subset of a locally connected space is locally connected if its
frontier is locally connected. -/
theorem locallyConnectedSpace_of_frontier [LocallyConnectedSpace X]
    (hs : IsClosed S) [LocallyConnectedSpace (frontier S)] : LocallyConnectedSpace S :=
  locallyConnectedSpace_of_frontier_subset Subset.rfl hs.frontier_subset

end Topology

open Metric Bornology

/-- Around a compact part of a locally connected metric subspace, all sufficiently
small balls in the subspace admit connected enlargements of prescribed diameter.
No compactness of the whole subspace is required. -/
theorem exists_small_connected_enlargements {X : Type*} [PseudoMetricSpace X]
    {F S : Set X} [LocallyConnectedSpace S] (hc : IsCompact F) (hs : F ⊆ S)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x ∈ F, ∃ T ⊆ S, IsConnected T ∧ ball x δ ∩ S ⊆ T ∧
      IsBounded T ∧ diam T ≤ ε := by
  have hpre : IsCompact ((Subtype.val : S → X) ⁻¹' F) :=
    IsInducing.subtypeVal.isCompact_preimage' hc (by rwa [Subtype.range_val])
  let N (y : S) := connectedComponentIn (ball y (ε / 2)) y
  obtain ⟨δ, hδ, hcover⟩ := lebesgue_number_lemma_of_metric (c := N) hpre
    (fun _ ↦ isOpen_ball.connectedComponentIn)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_connectedComponentIn (mem_ball_self (half_pos hε))⟩)
  refine ⟨δ, hδ, fun x hx ↦ ?_⟩
  obtain ⟨y, hy⟩ := hcover ⟨x, hs hx⟩ hx
  have hsubset : Subtype.val '' N y ⊆ ball (y : X) (ε / 2) :=
    image_subset_iff.mpr (connectedComponentIn_subset _ _)
  refine ⟨Subtype.val '' N y, Subtype.coe_image_subset _ _,
    (isConnected_connectedComponentIn_iff.mpr (mem_ball_self (half_pos hε))).image _
      continuous_subtypeVal.continuousOn,
    fun z hz ↦ ⟨⟨z, hz.2⟩, hy hz.1, rfl⟩, isBounded_ball.subset hsubset,
    (diam_mono hsubset isBounded_ball).trans ?_⟩
  exact (diam_ball (half_pos hε).le).trans (mul_div_cancel₀ ε (two_ne_zero' ℝ)).le

end TopologyByExample
