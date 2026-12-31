/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Topology
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Forced fibres and hereditary separability

A subset meeting the fibres over a dense set of sites accumulates
on the entire fibre at every interior site of its projection. Taking
one lift per site from a countable dense set suffices to obtain
hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Forcing a whole fibre only needs one arbitrary point at every
other site of S. -/
theorem Over.forced {p : Space E} {x : E} (hp : Over p x)
    {S : Set E} (hx : x ∈ interiorSites S) {K : Set (Space E)}
    (hk : ∀ y ∈ S, y ≠ x → y ∈ sites K) : p ∈ closure K := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨ε, he, hs⟩ := hp.box hu
  obtain ⟨y, hy, hne, ht, hz⟩ := oscillates hx _ (abs_z x p) he
  obtain ⟨q, hq, hqy⟩ := hk y hy hne
  exact ⟨q, hs q (hqy.1.symm ▸ ht) (hqy.2.symm ▸ he)
    (by rw [hqy.wave_eq hne]; exact hz), hq⟩

/-- A closed set contains full fibres over the interior sites of its projection. -/
theorem Over.mem_of_closed {p : Space E} {x : E} (hp : Over p x)
    {K : Set (Space E)} (hc : IsClosed K) (hx : x ∈ interiorSites (sites K)) :
    p ∈ K :=
  hc.closure_subset (hp.forced hx fun _ hy _ ↦ hy)

private theorem interiorSites_mono {S T : Set E} (h : S ⊆ closure T) :
    interiorSites S ⊆ interiorSites T := by
  refine preimage_mono (interior_mono (closure_minimal ?_ isClosed_closure))
  rintro _ ⟨x, hx, rfl⟩
  exact mem_closure_image continuous_subtypeVal.continuousAt (h hx)

/-- One lift from each site in a countable dense subset captures
all but countably many exceptional fibres. -/
theorem Thin.hereditarilySeparable (h : Thin E) :
    HereditarilySeparableSpace (Space E) := by
  constructor
  intro K
  obtain ⟨D, hd, hds, hdc⟩ := exists_countable_dense_subset (sites K)
  choose f hf hxf using fun x : D ↦ hds x.property
  let A := range f
  have : Countable D := hd.to_subtype
  have ha : A.Countable := countable_range f
  have hak : A ⊆ K := by rintro _ ⟨x, rfl⟩; exact hf x
  have has : D ⊆ sites A := fun x hx ↦
    ⟨f ⟨x, hx⟩, mem_range_self _, hxf _⟩
  have hr : (sites (K \ closure A)).Countable := by
    refine (h (sites K)).mono ?_
    rintro x ⟨p, ⟨hp, hn⟩, hpx⟩
    refine ⟨⟨p, hp, hpx⟩, fun hi ↦ hn (hpx.forced (interiorSites_mono hdc hi) ?_)⟩
    exact fun _ hy _ ↦ has hy
  have : SecondCountableTopology (K \ closure A : Set (Space E)) :=
    secondCountable_of_sites hr
  obtain ⟨B, hb, hbs, hbc⟩ := exists_countable_dense_subset (K \ closure A)
  have hsub : A ∪ B ⊆ range (Subtype.val : K → Space E) := by
    rw [Subtype.range_val]
    exact union_subset hak (hbs.trans sdiff_subset)
  refine ⟨Subtype.val ⁻¹' (A ∪ B), (ha.union hb).preimage Subtype.val_injective, fun p ↦ ?_⟩
  rw [closure_subtype, image_preimage_eq_of_subset hsub, closure_union]
  exact or_iff_not_imp_left.mpr fun hn ↦ hbc ⟨p.property, hn⟩

end TopologyByExample.LuzinResolution
