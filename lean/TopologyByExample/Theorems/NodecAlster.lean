/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterRothberger
public import TopologyByExample.Theorems.NodecPart

/-!
# The Alster property on nodec spaces

An arbitrary cover by Gδ sets has a countable subcover on every compact
subset of a nodec space. Thus the Alster property suffices to obtain the
Lindelöf property of the Gδ modification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

open GDeltaCover

variable {X : Type*} [TopologicalSpace X] {G : Set (Set X)}

private theorem covered_of_open (ho : ∀ U ∈ G, IsGδ U) (hc : ⋃₀ G = univ)
    (A : Set X) (x : X) (h : ∀ V : Set X, IsOpen V → x ∈ V → CountablyCovered G (A \ V)) :
    CountablyCovered G A := by
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ G)
  obtain ⟨V, hv, he⟩ := (ho U hu).eq_iInter_nat
  rw [he] at hx
  have hm := CountablyCovered.iUnion fun i ↦ h (V i) (hv i) (mem_iInter.mp hx i)
  refine ((CountablyCovered.of_mem hu).union hm).mono fun y hy ↦ ?_
  by_cases hu' : y ∈ U
  · exact .inl hu'
  rw [he, mem_iInter] at hu'
  obtain ⟨i, hi⟩ := not_forall.mp hu'
  exact .inr (mem_iUnion.mpr ⟨i, hy, hi⟩)

private theorem covered_on_piece (h : NodecSpace X) (ho : ∀ U ∈ G, IsGδ U)
    (hc : ⋃₀ G = univ) {K : Set X} (hk : IsCompact K)
    {P : Set X} {x : X} (hx : x ∈ P) (hp : IsPreirreducible P) :
    CountablyCovered G (K ∩ P) := by
  refine covered_of_open ho hc _ x fun V hv hxv ↦ ?_
  have hn : IsNowhereDense (frontier V) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hv.isClosed_compl)
  have hd : IsNowhereDense ((K ∩ P) \ V) := by
    apply hn.mono
    rw [hv.frontier_eq]
    intro y hy
    have hm := subset_closure_inter_of_isPreirreducible_of_isOpen hp hv ⟨x, hx, hxv⟩ hy.1.2
    exact ⟨closure_mono inter_subset_right hm, hy.2⟩
  have hf := (hk.of_isClosed_subset (h _ hd) (sdiff_subset.trans inter_subset_left)).finite
    (iff_discrete.mp h _ hd)
  let A := (K ∩ P) \ V
  have : Finite A := hf.to_subtype
  choose U hu he using fun y : A ↦ mem_sUnion.mp (hc.symm ▸ mem_univ y.val : y.val ∈ ⋃₀ G)
  exact (CountablyCovered.iUnion fun y ↦ CountablyCovered.of_mem (hu y)).mono
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, he _⟩

private theorem covered_on_part (h : NodecSpace X) (ho : ∀ U ∈ G, IsGδ U)
    (hc : ⋃₀ G = univ) {K : Set X} (hk : IsCompact K) (hs : K ⊆ hyperconnectedPart X) :
    CountablyCovered G K := by
  choose P hp hx hi using fun x : K ↦ hs x.property
  have hm : K ⊆ ⋃ x, P x := fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hx _⟩
  obtain ⟨D, hd⟩ := hk.elim_finite_subcover P hp hm
  refine (CountablyCovered.iUnion (fun x : D ↦
    h.covered_on_piece ho hc hk (hx x) (hi x))).mono fun y hy ↦ ?_
  obtain ⟨x, hxd, hyx⟩ := mem_iUnion₂.mp (hd hy)
  exact mem_iUnion.mpr ⟨⟨x, hxd⟩, hy, hyx⟩

/-- Every cover by Gδ sets of a nodec space has a countable subfamily
covering any given compact subset. -/
theorem covered_on_compact (h : NodecSpace X) (ho : ∀ U ∈ G, IsGδ U)
    (hc : ⋃₀ G = univ) {K : Set X} (hk : IsCompact K) : CountablyCovered G K := by
  suffices ∀ D : Set X, D.Finite → ∀ A : Set X, IsCompact A →
      A \ hyperconnectedPart X ⊆ D → CountablyCovered G A from
    this _ (h.finite_outside_part hk) K hk Subset.rfl
  intro D hd
  induction D, hd using Set.Finite.induction_on with
  | empty =>
    exact fun _ ha hs ↦ h.covered_on_part ho hc ha
      (fun _ hy ↦ by_contra fun hn ↦ hs ⟨hy, hn⟩)
  | @insert x D _ _ ih =>
    intro A ha hs
    refine covered_of_open ho hc A x fun V hv hx ↦ ih _ (ha.diff hv) fun y hy ↦ ?_
    exact (hs ⟨hy.1.1, hy.2⟩).resolve_left fun he ↦ hy.1.2 (he.symm ▸ hx)

/-- Alster nodec spaces have Lindelöf Gδ modification. -/
theorem lindelofGDelta (h : NodecSpace X) (ha : Alster X) :
    LindelofGDeltaModification X :=
  LindelofGDeltaModification.iff_countablyCovered.mpr fun _ ho hc ↦
    ha.countablyCovered ho fun _ hk ↦ h.covered_on_compact ho hc hk

end TopologyByExample.NodecSpace
