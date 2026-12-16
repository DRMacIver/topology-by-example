/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BernsteinGraph
public import TopologyByExample.Theorems.PathlessNetwork

/-!
# Adding a set with countable compact subsets to a pathless union

A nontrivial path image is a perfect compact metric space, locally path connected.
Every closed totally path disconnected piece meets it in a nowhere dense set.
The remaining dense Gδ must contain an uncountable compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BernsteinGraph

/-- In a perfect locally path connected space, the inverse image of a totally
path disconnected subspace under a continuous injection has dense complement. -/
theorem dense_compl_preimage {P A : Type} [TopologicalSpace P] [TopologicalSpace A]
    [LocallyPathConnectedSpace P] [PerfectSpace P] {f : P → A} (hc : Continuous f)
    (hi : Function.Injective f) {D : Set A} (hd : TotallyPathDisconnectedSpace D) :
    Dense (f ⁻¹' D)ᶜ := by
  rw [← interior_eq_empty_iff_dense_compl, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨U, ⟨ho, hu, hp⟩, hU⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp
    (mem_interior_iff_mem_nhds.mp hx)
  let g (w : U) : D := ⟨f w.val, hU w.property⟩
  have hg : Continuous g := (hc.comp continuous_subtypeVal).subtype_mk _
  have he : U = {x} := by
    apply Subset.antisymm _ (singleton_subset_iff.mpr hu)
    intro w hw
    have hj := (hp.joinedIn w hw x hu).joined_subtype
    exact hi (congrArg Subtype.val (hd.eq_of_joined _ _ (hj.map hg)))
  exact not_isOpen_singleton x (he ▸ ho)

/-- Adding a subset all of whose compact subsets are countable cannot create
nonconstant paths through a countable union of closed totally path disconnected sets. -/
theorem pathless_of_countable_compact {A : Type} [MetricSpace A]
    (D : ℕ → Set A) (hc : ∀ n, IsClosed (D n))
    (hd : ∀ n, TotallyPathDisconnectedSpace (D n))
    {H : Set A} (hh : ∀ C ⊆ H, IsCompact C → C.Countable) :
    TotallyPathDisconnectedSpace ↥((⋃ n, D n) ∪ H) := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  have : ConnectedSpace (range p) := isConnected_iff_connectedSpace.mp
    (isConnected_range p.continuous)
  have := Path.compactSpace_range p
  have := Path.locallyPathConnectedSpace_range p
  have : PerfectSpace (range p) := by
    apply perfectSpace_iff_forall_not_isolated.mpr
    intro z
    constructor
    intro h
    have : HasIsolatedPoint (range p) := ⟨z, (isOpen_singleton_iff_punctured_nhds _).mpr h⟩
    have : Subsingleton (range p) := PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
    exact hxy (congrArg Subtype.val
      (Subsingleton.elim (⟨x, 0, p.source⟩ : range p) ⟨y, 1, p.target⟩))
  let f (q : range p) : A := q.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Function.Injective f := Subtype.val_injective.comp Subtype.val_injective
  let S (n : ℕ) := (f ⁻¹' D n)ᶜ
  have ho : ∀ n, IsOpen (S n) := fun n ↦ ((hc n).preimage hf).isOpen_compl
  have hden : Dense (⋂ n, S n) :=
    dense_iInter_of_isOpen ho fun n ↦ dense_compl_preimage hf hi (hd n)
  have hm (C : Set (range p)) (hC : IsClosed C) (hu : ¬ C.Countable) :
      (C ∩ (f ⁻¹' H)ᶜ).Nonempty := by
    by_contra hn
    have hsub : f '' C ⊆ H := image_subset_iff.mpr fun z hz ↦
      by_contra fun h ↦ hn ⟨z, hz, h⟩
    exact hu ((mapsTo_image f C).countable_of_injOn hi.injOn
      (hh _ hsub (hC.isCompact.image hf)))
  obtain ⟨q, hq, hq'⟩ :=
    (VanMill.dense_inter_of_meets_closed hm (IsGδ.iInter_of_isOpen ho) hden).nonempty
  obtain ⟨n, hn⟩ := mem_iUnion.mp (q.val.property.resolve_right hq')
  exact mem_iInter.mp hq n hn

/-- Any part of the Bernstein graph may be added to the compact network
without creating a nonconstant path. -/
theorem pathless {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TotallyPathDisconnectedSpace K] {Y : Type} [MetricSpace Y]
    [SecondCountableTopology Y] [Nonempty Y] (F : LocalPathless.Family K (ℝ × Y))
    {H : Set (ℝ × Y)} (h : H ⊆ graph Y) :
    TotallyPathDisconnectedSpace ↥(F.carrier ∪ H) := by
  apply pathless_of_countable_compact (fun n ↦ range (F.f n))
    (fun n ↦ (isCompact_range (F.hf n).continuous).isClosed)
  · intro n
    let e := (F.hf n).toHomeomorph.symm
    exact TotallyPathDisconnectedSpace.of_injective e.injective e.continuous
  · exact fun _ hs hc ↦ compact_countable hc (hs.trans h)

end TopologyByExample.BernsteinGraph

