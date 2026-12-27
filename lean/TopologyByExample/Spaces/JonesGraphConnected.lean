/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBasic

/-!
# A Jones graph is connected above any open interval

Intersect the two projected sides of a separation. Above every
point of this open overlap the vertical line would have a point
outside both sides, giving a closed obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable (A : Example) {J : Set ℝ}

/-- The graph over the specified set of first coordinates. -/
def strip (J : Set ℝ) : Set Plane := A.graph ∩ Prod.fst ⁻¹' J

theorem vertical {U V : Set Plane} (hu : IsOpen U) (hv : IsOpen V)
    (hj : IsOpen J) (hd : ¬(A.strip J ∩ (U ∩ V)).Nonempty) {x : ℝ}
    (hx : x ∈ J ∩ (Prod.fst '' U ∩ Prod.fst '' V)) :
    ∃ p : Plane, p.1 = x ∧ p ∉ U ∪ V := by
  by_contra! hn
  let f (t : ℝ) := (x, t)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have hs : univ ⊆ f ⁻¹' U ∪ f ⁻¹' V := fun t _ ↦ hn (f t) rfl
  obtain ⟨p, hp, he⟩ := hx.2.1
  obtain ⟨q, hq, he'⟩ := hx.2.2
  have hp' : f p.2 = p := Prod.ext he.symm rfl
  have hq' : f q.2 = q := Prod.ext he'.symm rfl
  obtain ⟨t, -, ht⟩ := isPreconnected_univ _ _ (hu.preimage hf) (hv.preimage hf) hs
    ⟨p.2, mem_univ _, show f p.2 ∈ U by rwa [hp']⟩
    ⟨q.2, mem_univ _, show f q.2 ∈ V by rwa [hq']⟩
  obtain ⟨z, hz, hz'⟩ := A.dense.inter_open_nonempty _
    ((hj.preimage continuous_fst).inter (hu.inter hv)) ⟨f t, hx.1, ht⟩
  exact hd ⟨z, ⟨hz', hz.1⟩, hz.2⟩

theorem preconnected_strip (hj : IsOpen J) (hc : IsPreconnected J) :
    IsPreconnected (A.strip J) := by
  intro U V hu hv hs hn hn'
  by_contra hd
  have ho : J ⊆ Prod.fst '' U ∪ Prod.fst '' V := by
    intro x hx
    obtain ⟨p, hp, rfl⟩ := A.total x
    rcases hs (show p ∈ A.strip J from ⟨hp, hx⟩) with he | he
    · exact Or.inl (mem_image_of_mem _ he)
    exact Or.inr (mem_image_of_mem _ he)
  obtain ⟨p, hp, hu'⟩ := hn
  obtain ⟨q, hq, hv'⟩ := hn'
  have hu₁ := isOpenMap_fst _ hu
  have hv₁ := isOpenMap_fst _ hv
  have h := hc _ _ hu₁ hv₁ ho ⟨p.1, hp.2, mem_image_of_mem _ hu'⟩
    ⟨q.1, hq.2, mem_image_of_mem _ hv'⟩
  obtain ⟨a, b, hab, he⟩ := closed_interval (hj.inter (hu₁.inter hv₁)) h
  let C : Set Plane := Prod.fst ⁻¹' Icc a b ∩ (U ∪ V)ᶜ
  have hcl : IsClosed C :=
    (isClosed_Icc.preimage continuous_fst).inter (hu.union hv).isClosed_compl
  have hm : Icc a b ⊆ Prod.fst '' C := by
    intro x hx
    obtain ⟨z, rfl, hz⟩ := A.vertical hu hv hj hd (he hx)
    exact ⟨z, ⟨hx, hz⟩, rfl⟩
  obtain ⟨z, hz, hz'⟩ := A.hits C hcl fun ht ↦ interval_uncountable hab (ht.mono hm)
  exact hz'.2 (hs ⟨hz, (he hz'.1).1⟩)

theorem interval (hj : IsOpen J) (hc : IsPreconnected J) :
    IsPreconnected (A.axis ⁻¹' J) := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' (A.axis ⁻¹' J) = A.strip J := by
    ext p
    exact ⟨by rintro ⟨q, h, rfl⟩; exact ⟨q.property, h⟩,
      fun h ↦ ⟨⟨p, h.1⟩, h.2, rfl⟩⟩
  rw [he]
  exact A.preconnected_strip hj hc

instance : ConnectedSpace A.graph where
  toNonempty := inferInstance
  isPreconnected_univ := by simpa using A.interval isOpen_univ isPreconnected_univ

end Example

end TopologyByExample.JonesGraph
