/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import TopologyByExample.Theorems.CompactConnections

/-!
# Boundary bumping inside a compact set

Suppose a preconnected set `D` leaves an open set `U`. If a compact set `K` contains
`D ∩ U`, each component of `K` meeting `D` leaves `U` too. Otherwise a relatively
clopen neighbourhood of the component inside `U` would separate `D`.

Only `K` needs to be compact. In particular, one can work in a compact neighbourhood
without compactifying the ambient space.

The clopen separation argument comes from the universal hereditarily indecomposable continuum
construction. The statement of `IsPreconnected.exists_compact_connected_sdiff` is adapted from a
lemma in `OpenProblems.Resolved.ContinuumTools`, written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster; the proof here is new. This file was written by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

variable {X : Type*} [TopologicalSpace X] [T2Space X] {D K U : Set X} {x : X}

/-- Two closed sets in a compact Hausdorff space can be separated by a clopen set
if no component meets both of them. -/
theorem TopologyByExample.exists_isClopen_of_disjoint_connectedComponents [CompactSpace X]
    {F G : Set X} (hf : IsClosed F) (hg : IsClosed G)
    (hd : ∀ x ∈ F, ∀ y ∈ G, y ∉ connectedComponent x) :
    ∃ V, IsClopen V ∧ F ⊆ V ∧ Disjoint V G := by
  let q : X → ConnectedComponents X := ConnectedComponents.mk
  have hq : Continuous q := ConnectedComponents.continuous_coe
  have hs : q '' F ⊆ (q '' G)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hd x hx y hy (ConnectedComponents.coe_eq_coe'.mp he)
  obtain ⟨C, hc, hf', hg'⟩ := exists_clopen_of_closed_subset_open (hf.isCompact.image hq).isClosed
    (hg.isCompact.image hq).isClosed.isOpen_compl hs
  exact ⟨q ⁻¹' C, hc.preimage hq, image_subset_iff.mp hf',
    disjoint_left.mpr fun _ hx hy ↦ hg' hx (mem_image_of_mem q hy)⟩

open TopologyByExample

/-- A component of a compact set can be separated from the complement of any open
neighbourhood by a partition of the compact set into two closed sets. -/
theorem IsCompact.exists_closed_partition_of_connectedComponentIn_subset
    (hK : IsCompact K) (hU : IsOpen U) (hx : x ∈ K) (hsub : connectedComponentIn K x ⊆ U) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      A ∪ B = K ∧ connectedComponentIn K x ⊆ A ∧ A ⊆ U := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  rw [connectedComponentIn_eq_image hx] at hsub ⊢
  obtain ⟨V, hV, hxV, hd⟩ := exists_isClopen_of_disjoint_connectedComponents
    (isClosed_singleton (x := (⟨x, hx⟩ : K))) (hU.isClosed_compl.preimage continuous_subtypeVal)
    (by rintro _ rfl y hy hy'; exact hy (hsub (mem_image_of_mem _ hy')))
  refine ⟨Subtype.val '' V, Subtype.val '' Vᶜ,
    (hV.isClosed.isCompact.image continuous_subtypeVal).isClosed,
    (hV.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed,
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right, ?_,
    image_mono (hV.connectedComponent_subset (hxV rfl)), ?_⟩
  · rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  · rintro _ ⟨y, hy, rfl⟩
    exact of_not_not (disjoint_left.mp hd hy)

/-- **Boundary bumping**. If a preconnected set leaves an open set, any compact set
covering their intersection has no component contained in the open set that meets the
preconnected set. -/
theorem IsPreconnected.connectedComponentIn_sdiff_nonempty (hD : IsPreconnected D)
    (hK : IsCompact K) (hU : IsOpen U) (hsub : D ∩ U ⊆ K) (hne : ¬ D ⊆ U) (hx : x ∈ D ∩ K) :
    (_root_.connectedComponentIn K x \ U).Nonempty := by
  rw [sdiff_nonempty]
  intro h
  obtain ⟨A, B, hA, hB, hd, he, hC, hAU⟩ :=
    hK.exists_closed_partition_of_connectedComponentIn_subset hU hx.2 h
  obtain ⟨y, hy, hyU⟩ := not_subset.mp hne
  have hcover : D ⊆ A ∪ (B ∪ Uᶜ) := by
    intro z hz
    by_cases hzu : z ∈ U
    · exact (show z ∈ A ∪ B from he.symm ▸ hsub ⟨hz, hzu⟩).imp_right Or.inl
    · exact Or.inr (Or.inr hzu)
  obtain ⟨z, -, hzA, hzB | hzU⟩ := isPreconnected_closed_iff.mp hD _ _ hA
    (hB.union hU.isClosed_compl) hcover ⟨x, hx.1, hC (mem_connectedComponentIn hx.2)⟩
    ⟨y, hy, Or.inr hyU⟩
  · exact disjoint_left.mp hd hzA hzB
  · exact hzU (hAU hzA)

/-- A point of a continuum in a proper relatively open part lies in a subcontinuum
of the closed neighbourhood meeting its boundary. -/
theorem IsPreconnected.exists_compact_connected_sdiff (hD : IsPreconnected D)
    (hK : IsCompact D) (hU : IsOpen U) (hne : ¬ D ⊆ U) (hx : x ∈ D ∩ U) :
    ∃ C ⊆ closure U ∩ D, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ (C \ U).Nonempty := by
  have hc := hK.inter_left (isClosed_closure (s := U))
  have hx' : x ∈ closure U ∩ D := ⟨subset_closure hx.2, hx.1⟩
  exact ⟨_, connectedComponentIn_subset _ _, isCompact_connectedComponentIn hc x,
    isConnected_connectedComponentIn_iff.mpr hx', mem_connectedComponentIn hx',
    hD.connectedComponentIn_sdiff_nonempty hc hU (fun _ h ↦ ⟨subset_closure h.2, h.1⟩)
      hne ⟨hx.1, hx'⟩⟩
