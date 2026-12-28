/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle008
import Mathlib.Order.Zorn
import TopologyByExample.Spaces.UniversalHI.Components
import TopologyByExample.Theorems.IrreducibleBetween
import TopologyByExample.Theorems.Consolidated.DoubleMidset

/-!
# Confluence of maps into hereditarily indecomposable compacta

Boundary bumping and the nesting of intersecting subcontinua force each component over
a subcontinuum to project onto it. We use this to restrict two maps with nested ranges
to a smaller continuum on which their ranges agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X C : Type*} [TopologicalSpace X] [T2Space X]
  [TopologicalSpace C] [T2Space C] [CompactSpace C] [ConnectedSpace C]

/-- Each component of the preimage of a subcontinuum of the range maps onto it. -/
theorem image_component (hn : HasNestedSubcontinua X) {g : C → X} (hg : Continuous g)
    {H : Set X} (hc : IsCompact H) (hp : IsPreconnected H) (hs : H ⊆ range g)
    (a : g ⁻¹' H) : (g ∘ Subtype.val) '' connectedComponent a = H := by
  have : CompactSpace (g ⁻¹' H) := isCompact_iff_compactSpace.mp (hc.isClosed.preimage hg).isCompact
  let v : (g ⁻¹' H) → C := Subtype.val
  have hv : Continuous v := continuous_subtypeVal
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨b, _, rfl⟩
    exact b.property
  intro y hy
  by_contra hmiss
  obtain ⟨U, hu, hau, hd⟩ := UniversalHI.clopen_separation (isClosed_singleton (x := a))
    (isClosed_singleton.preimage (hg.comp hv) (t := {y})) (by
      rintro _ rfl b hb hb'
      exact hmiss ⟨b, hb', hb⟩)
  let D := v '' U
  let B := v '' Uᶜ
  have hd' : D ⊆ Bᶜ := by
    rintro _ ⟨b, hb, rfl⟩ ⟨c, hc', he⟩
    exact hc' ((Subtype.ext he : c = b).symm ▸ hb)
  obtain ⟨V, hv', hDv, hVB⟩ := normal_exists_closure_subset
    (hu.isClosed.isCompact.image hv).isClosed
    (hu.compl.isClosed.isCompact.image hv).isClosed.isOpen_compl hd'
  have havoid (b : C) (hby : g b = y) : b ∉ closure V := by
    let b' : g ⁻¹' H := ⟨b, show g b ∈ H from hby.symm ▸ hy⟩
    exact fun hb ↦ hVB hb ⟨b', fun h ↦ disjoint_left.mp hd h hby, rfl⟩
  obtain ⟨b, hb⟩ := hs hy
  have hne : V ≠ univ := fun h ↦ havoid b hb (subset_closure (h.symm ▸ mem_univ b))
  have hav : v a ∈ closure V := subset_closure (hDv (mem_image_of_mem _ (hau rfl)))
  obtain ⟨c, hcc, hcv, hc'⟩ := DoubleMidset.boundary_bumping hv' hne hav
  have hch : g c ∉ H := by
    intro h
    let d : g ⁻¹' H := ⟨c, h⟩
    by_cases hd' : d ∈ U
    · exact hc' (hDv ⟨d, hd', rfl⟩)
    · exact hVB hcv ⟨d, hd', rfl⟩
  let K := closure (connectedComponentIn (closure V) (v a))
  have hk : K ⊆ closure V := closure_minimal (connectedComponentIn_subset _ _) isClosed_closure
  rcases hn (g '' K) H (isClosed_closure.isCompact.image hg)
      (isPreconnected_connectedComponentIn.closure.image _ hg.continuousOn) hc hp
      ⟨g (v a), mem_image_of_mem _ (subset_closure (mem_connectedComponentIn hav)), a.property⟩
    with hk' | hk'
  · exact hch (hk' (mem_image_of_mem _ (subset_closure hcc)))
  · obtain ⟨z, hz, he⟩ := hk' hy
    exact havoid z he (hk hz)

/-- If two maps into a hereditarily indecomposable compactum have nested ranges,
they have equal ranges after restriction to some subcontinuum of their domain. -/
theorem exists_equal_images (hn : HasNestedSubcontinua X) {f g : C → X}
    (hf : Continuous f) (hg : Continuous g) (hs : range f ⊆ range g) :
    ∃ K : Set C, IsCompact K ∧ IsConnected K ∧ f '' K = g '' K := by
  let S : Set (Set C) := {K | IsClosed K ∧ IsConnected K ∧ f '' K ⊆ g '' K}
  have hu : univ ∈ S := ⟨isClosed_univ, isConnected_univ, by simpa only [image_univ] using hs⟩
  obtain ⟨K, -, ⟨hK, hc, hi⟩, hmin⟩ := zorn_superset_nonempty S (fun c hsub hchain hne ↦ by
    have : Nonempty c := hne.to_subtype
    let t : c → Set C := Subtype.val
    have ht (i : c) : IsClosed (t i) := (hsub i.property).1
    have hd : Directed (· ⊇ ·) t := by
      intro i j
      rcases hchain.total i.property j.property with h | h
      · exact ⟨i, Subset.rfl, h⟩
      · exact ⟨j, h, Subset.rfl⟩
    have hpre (i : c) : IsConnected (t i) := (hsub i.property).2.1
    have hp := isPreconnected_iInter_of_directed ht (fun i ↦ (hpre i).isPreconnected) hd
    have hn' := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t hd
      (fun i ↦ (hpre i).nonempty) (fun i ↦ (ht i).isCompact) ht
    refine ⟨⋂ i, t i, ⟨isClosed_iInter ht, ⟨hn', hp⟩, ?_⟩, fun A h ↦ iInter_subset t ⟨A, h⟩⟩
    rintro _ ⟨x, hx, rfl⟩
    by_contra h
    have hdisj : Disjoint (g ⁻¹' {f x}) (⋂ i, t i) :=
      disjoint_left.mpr fun y hy hy' ↦ h ⟨y, hy', hy⟩
    obtain ⟨i, hd'⟩ := (isClosed_singleton.preimage hg).isCompact.elim_directed_family_closed
      t ht hdisj hd
    obtain ⟨y, hy, he⟩ := (hsub i.property).2.2 (mem_image_of_mem _ (mem_iInter.mp hx i))
    exact disjoint_left.mp hd' he hy) univ hu
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  let p : K → X := g ∘ Subtype.val
  have hp : Continuous p := hg.comp continuous_subtypeVal
  let H := f '' K
  have hH : IsCompact H := hK.isCompact.image hf
  have hs' : H ⊆ range p := by
    intro y hy
    obtain ⟨z, hz, he⟩ := hi hy
    exact ⟨⟨z, hz⟩, he⟩
  obtain ⟨y, hy⟩ := hc.nonempty.image f
  obtain ⟨z, hz⟩ := hs' hy
  let a : p ⁻¹' H := ⟨z, show p z ∈ H from hz.symm ▸ hy⟩
  let v : (p ⁻¹' H) → C := Subtype.val ∘ Subtype.val
  have hv : Continuous v := continuous_subtypeVal.comp continuous_subtypeVal
  have : CompactSpace (p ⁻¹' H) :=
    isCompact_iff_compactSpace.mp (hH.isClosed.preimage hp).isCompact
  let L := v '' connectedComponent a
  have hl : L ⊆ K := by
    rintro _ ⟨b, _, rfl⟩
    exact b.val.property
  have he : g '' L = H := by
    rw [show L = _ from rfl, image_image]
    exact image_component hn hp hH (hc.isPreconnected.image _ hf.continuousOn) hs' a
  have hl' : L ∈ S := ⟨(isClosed_connectedComponent.isCompact.image hv).isClosed,
    isConnected_connectedComponent.image _ hv.continuousOn, (image_mono hl).trans he.ge⟩
  exact ⟨K, hK.isCompact, hc, hi.antisymm ((image_mono (hmin hl' hl)).trans he.le)⟩

end TopologyByExample.HISpanZero
