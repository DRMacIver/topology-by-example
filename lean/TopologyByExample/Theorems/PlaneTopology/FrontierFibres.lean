/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierSeparator
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Components after deleting a boundary fibre

Consider a closed continuous parametrisation of a planar domain by a
bijection on the interior. If the parametrising boundary is compact
and locally connected, its components after removing a boundary fibre
correspond to components of the omitted set after removing the image
point. In particular, when the source boundary is a circle, distinct
fibres are unlinked. Two members of one fibre never separate two members
of another fibre on the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Set Topology

namespace TopologyByExample

/-- A closed separation of a locally connected subspace can distinguish
any two distinct components. -/
theorem mem_connectedComponentIn_of_inter_nonempty
    {X : Type*} [TopologicalSpace X] {S : Set X} [LocallyConnectedSpace S]
    {x y : X} (hx : x ∈ S) (hy : y ∈ S)
    (h : ∀ A B, IsClosed A → IsClosed B → S ⊆ A ∪ B →
      x ∈ A → y ∈ B → (S ∩ (A ∩ B)).Nonempty) :
    y ∈ connectedComponentIn S x := by
  have hc : IsClopen (connectedComponent (⟨x, hx⟩ : S)) := isClopen_connectedComponent
  obtain ⟨A, ha, hea⟩ := isClosed_induced_iff.mp hc.isClosed
  obtain ⟨B, hb, heb⟩ := isClosed_induced_iff.mp hc.compl.isClosed
  have hA (z : X) (hz : z ∈ S) :
      z ∈ A ↔ (⟨z, hz⟩ : S) ∈ connectedComponent ⟨x, hx⟩ := by
    rw [← hea]
    rfl
  have hB (z : X) (hz : z ∈ S) : z ∈ B ↔ z ∉ A := by
    rw [hA z hz, ← mem_compl_iff, ← heb]
    rfl
  have hsub : S ⊆ A ∪ B :=
    fun z hz ↦ or_iff_not_imp_left.mpr (hB z hz).mpr
  have hya : y ∈ A := by
    by_contra hn
    obtain ⟨z, hz, hza, hzb⟩ := h A B ha hb hsub
      ((hA x hx).mpr mem_connectedComponent) ((hB y hy).mpr hn)
    exact (hB z hz).mp hzb hza
  rw [connectedComponentIn_eq_image hx]
  exact ⟨⟨y, hy⟩, (hA y hy).mp hya, rfl⟩

variable {X : Type*} [MetricSpace X] [ProperSpace X] {D : Set X}
  [LocallyConnectedSpace (frontier D)] {F : X → ℂ} {K : Set ℂ}

/-- A closed subset admitting circle lifts at infinity can be deleted
together with its whole preimage on the parametrising frontier. Components
on the remaining frontier correspond to components of the remaining
omitted set which meet the boundary image. -/
theorem mem_connectedComponentIn_frontier_sdiff_preimage_iff_of_lifts
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    {H : Set ℂ} (hHK : H ⊆ K) (hH : IsClosed H) (hlift : HasCircleLiftsAtInfinity H)
    {x y : X}
    (hx : x ∈ frontier D \ F ⁻¹' H) (hy : y ∈ frontier D \ F ⁻¹' H) :
    y ∈ connectedComponentIn (frontier D \ F ⁻¹' H) x ↔
      F y ∈ connectedComponentIn (K \ H) (F x) := by
  let S := frontier D \ F ⁻¹' H
  have hsub : S ⊆ frontier D := sdiff_subset
  have hc := hf.mono (frontier_subset_closure (s := D))
  constructor
  · intro h
    have hmaps : MapsTo F S (K \ H) := fun _ hz ↦ ⟨hm hz.1, hz.2⟩
    exact connectedComponentIn_mono _ hmaps.image_subset
      ((hc.mono hsub).image_connectedComponentIn_subset hx (mem_image_of_mem F h))
  · intro h
    have ho : IsOpen ((Subtype.val : frontier D → X) ⁻¹' S) := by
      have he : (Subtype.val : frontier D → X) ⁻¹' S =
          (frontier D).domRestrict F ⁻¹' Hᶜ :=
        Set.ext fun z ↦ ⟨fun hz ↦ hz.2, fun hz ↦ ⟨z.property, hz⟩⟩
      rw [he]
      exact hH.isOpen_compl.preimage hc.domRestrict
    have : LocallyConnectedSpace S := (IsOpenEmbedding.inclusion hsub ho).locallyConnectedSpace
    exact mem_connectedComponentIn_of_inter_nonempty hx hy fun _ _ ha he hsub hxa hye ↦
      inter_nonempty_of_mem_connectedComponentIn_boundary_image_of_lifts hd hb hf hproper
        hk hbij hm hHK hlift ha he hsub hx hxa hy hye h

/-- For a locally connected parametrising boundary, two points outside
the deleted fibre lie in a common remaining component precisely when
their images lie in a common component of the punctured omitted set. -/
theorem mem_connectedComponentIn_frontier_sdiff_preimage_iff
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    {p : ℂ} (hp : p ∈ K) {x y : X}
    (hx : x ∈ frontier D \ F ⁻¹' {p}) (hy : y ∈ frontier D \ F ⁻¹' {p}) :
    y ∈ connectedComponentIn (frontier D \ F ⁻¹' {p}) x ↔
      F y ∈ connectedComponentIn (K \ {p}) (F x) :=
  mem_connectedComponentIn_frontier_sdiff_preimage_iff_of_lifts hd hb hf hproper hk hbij hm
    (singleton_subset_iff.mpr hp) isClosed_singleton (hasCircleLiftsAtInfinity_singleton p) hx hy

/-- Deleting a fibre partitions the source frontier by pulling back the
components of the punctured omitted set. -/
theorem connectedComponentIn_frontier_sdiff_preimage
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    {p : ℂ} (hp : p ∈ K) {x : X} (hx : x ∈ frontier D \ F ⁻¹' {p}) :
    connectedComponentIn (frontier D \ F ⁻¹' {p}) x =
      frontier D ∩ F ⁻¹' connectedComponentIn (K \ {p}) (F x) := by
  have h {y : X} (hy : y ∈ frontier D \ F ⁻¹' {p}) :=
    mem_connectedComponentIn_frontier_sdiff_preimage_iff hd hb hf hproper hk hbij hm hp hx hy
  ext y
  constructor
  · intro hy
    have hy' := connectedComponentIn_subset _ _ hy
    exact ⟨hy'.1, (h hy').mp hy⟩
  · rintro ⟨hy, hy'⟩
    have hfy : F y ∈ K \ {p} := connectedComponentIn_subset _ (F x) hy'
    exact (h ⟨hy, hfy.2⟩).mpr hy'

/-- Distinct fibres are unlinked. Two points of one fibre do not separate
any two points of a different fibre on the parametrising boundary. -/
theorem mem_connectedComponentIn_frontier_sdiff_pair_of_eq
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    {a b x y : X} (ha : a ∈ frontier D) (hab : F a = F b)
    (hx : x ∈ frontier D) (hy : y ∈ frontier D) (hxy : F x = F y) (hne : F x ≠ F a) :
    y ∈ connectedComponentIn (frontier D \ {a, b}) x := by
  have hx' : x ∈ frontier D \ F ⁻¹' {F a} := ⟨hx, hne⟩
  have hy' : y ∈ frontier D \ F ⁻¹' {F a} := ⟨hy, fun he ↦ hne (hxy.trans he)⟩
  have h : F y ∈ connectedComponentIn (K \ {F a}) (F x) := by
    rw [← hxy]
    exact mem_connectedComponentIn ⟨hm hx, hne⟩
  have hsub : {a, b} ⊆ F ⁻¹' {F a} := by
    rintro z (rfl | hz)
    · rfl
    · exact (congrArg F (show z = b from hz)).trans hab.symm
  exact connectedComponentIn_mono _ (sdiff_subset_sdiff_right hsub)
    ((mem_connectedComponentIn_frontier_sdiff_preimage_iff hd hb hf hproper hk hbij hm
      (hm ha) hx' hy').mpr h)

end TopologyByExample
