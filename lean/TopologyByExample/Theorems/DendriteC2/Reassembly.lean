/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Pasting

/-!
# Reassembling a dendrite from the closure of its branch set and its edges

Orient each closed edge according to its prescribed attachments.
The resulting maps agree on every overlap. The incidence condition
guarantees that interior points cannot map to the closure of the branch set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem on_subspace {S : Set X} {T : Set Y} (a : S ≃ₜ T)
    (ha : ∀ x : S, f x.val = (a x).val) : ContinuousOn f S ∧ BijOn f S T := by
  have he : S.domRestrict f = fun x ↦ (a x).val := funext ha
  refine ⟨continuousOn_iff_continuous_domRestrict.mpr (he.symm ▸
    (continuous_subtypeVal.comp a.continuous)), BijOn.mk ?_ ?_ ?_⟩
  · intro x hx
    rw [show f x = _ from ha ⟨x, hx⟩]
    exact (a ⟨x, hx⟩).property
  · intro x hx y hy h
    have hh : a ⟨x, hx⟩ = a ⟨y, hy⟩ :=
      Subtype.ext ((ha ⟨x, hx⟩).symm.trans (h.trans (ha ⟨y, hy⟩)))
    exact congrArg Subtype.val (a.injective hh)
  · intro y hy
    obtain ⟨x, hx⟩ := a.surjective ⟨y, hy⟩
    exact ⟨x.val, x.property, (ha x).trans (congrArg Subtype.val hx)⟩

variable [Tree X] [Tree Y]

omit [Tree X] in
private theorem bijective_paste (σ : Edge X ≃ Edge Y)
    (ha : BijOn f (closure (branches X)) (closure (branches Y)))
    (he : ∀ e : Edge X, BijOn f (closure e.val) (closure (σ e).val))
    (hm : ∀ x ∈ closure (branches X), ∀ e : Edge X,
      f x ∈ closure (σ e).val → x ∈ closure e.val) : Bijective f := by
  have hs (x) (hx : f x ∈ closure (branches Y)) : x ∈ closure (branches X) := by
    by_contra hn
    let e := edgeAt (show x ∈ regular X from hn)
    have hxe : x ∈ closure e.val := subset_closure (mem_edgeAt hn)
    obtain ⟨y, hy, hy'⟩ := ha.surjOn hx
    have hye := hm y hy e (hy'.symm ▸ (he e).mapsTo hxe)
    exact hn ((he e).injOn hye hxe hy' ▸ hy)
  constructor
  · intro x y h
    by_cases hx : f x ∈ closure (branches Y)
    · exact ha.injOn (hs x hx) (hs y (h ▸ hx)) h
    have hy : f y ∈ regular Y := h ▸ hx
    have hr : x ∈ regular X := fun h ↦ hx (ha.mapsTo h)
    have hr' : y ∈ regular X := fun h ↦ hy (ha.mapsTo h)
    let d := edgeAt hr
    let e := edgeAt hr'
    have hxd : x ∈ closure d.val := subset_closure (mem_edgeAt hr)
    have hye : y ∈ closure e.val := subset_closure (mem_edgeAt hr')
    have heq : d = e := σ.injective
      (Edge.eq (Edge.of_regular ((he d).mapsTo hxd) hx)
        (h.symm ▸ Edge.of_regular ((he e).mapsTo hye) hy))
    exact (he e).injOn (heq ▸ hxd) hye h
  · intro y
    by_cases h : y ∈ closure (branches Y)
    · exact ha.subset_range h
    obtain ⟨e, he'⟩ := σ.surjective (edgeAt (show y ∈ regular Y from h))
    exact (he e).subset_range (by rw [he']; exact subset_closure (mem_edgeAt h))

/-- Extend compatible maps of the closures of the two branch sets and of the edge indices
to a homeomorphism of the entire dendrites. -/
theorem reassemble (h : (branches X).Nonempty)
    (a : Skeleton X ≃ₜ Skeleton Y) (σ : Edge X ≃ Edge Y)
    (hm : ∀ (x : Skeleton X) (d : Edge X),
      x.val ∈ closure d.val ↔ (a x).val ∈ closure (σ d).val) :
    Nonempty (X ≃ₜ Y) := by
  classical
  choose x hx hx' using fun e : Edge X ↦ e.meets_skeleton h
  choose g hg using fun e : Edge X ↦
    extend_edge a e (σ e) (fun z ↦ hm z e) ⟨x e, hx e⟩ (hx' e)
  let f (z : X) := if h : z ∈ closure (branches X) then (a ⟨z, h⟩).val
    else (g (edgeAt h) ⟨z, subset_closure (mem_edgeAt h)⟩).val
  have ha (z : Skeleton X) : f z.val = (a z).val := dite_eq_left z.property
  have he (e : Edge X) (z : Segment e) : f z.val = (g e z).val := by
    obtain ⟨z, hz⟩ := z
    change f z = _
    by_cases h : z ∈ closure (branches X)
    · exact (ha ⟨z, h⟩).trans (hg e ⟨z, h⟩ hz).symm
    · have heq : e = edgeAt h := Edge.eq (Edge.of_regular hz h) (mem_edgeAt h)
      subst e
      exact dite_eq_right h
  obtain ⟨hac, hab⟩ := on_subspace a ha
  have hE := fun e ↦ on_subspace (g e) (he e)
  have hc := continuous_paste h σ hac (fun e ↦ (hE e).1) (fun e ↦ (hE e).2.mapsTo)
  have hb := bijective_paste σ hab (fun e ↦ (hE e).2) fun z hz e hze ↦
    (hm ⟨z, hz⟩ e).mpr ((ha ⟨z, hz⟩) ▸ hze)
  exact ⟨(Equiv.ofBijective f hb).toHomeomorphOfContinuousClosed hc hc.isClosedMap⟩

end TopologyByExample.DendriteC2
