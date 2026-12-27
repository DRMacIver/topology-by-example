/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinClopen
public import Mathlib.Topology.Bases

/-!
# Nested bases give locally constant separators

With a base of pairwise nested or disjoint open sets, the union
of the basic neighbourhoods of one point missing another point
is clopen and depends locally constantly on the ordered pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Filter Topology TopologicalSpace

variable {X : Type*} {B : Set (Set X)}

/-- Any two basic sets which meet are comparable by inclusion. -/
def Nested (B : Set (Set X)) : Prop :=
  ∀ U ∈ B, ∀ V ∈ B, (U ∩ V).Nonempty → U ⊆ V ∨ V ⊆ U

/-- The part of the first point, built from a nested base. -/
def side (B : Set (Set X)) (x y : X) : Set X :=
  {z | ∃ U ∈ B, x ∈ U ∧ y ∉ U ∧ z ∈ U}

theorem Nested.subset (hn : Nested B) {U V : Set X} {x y a b : X}
    (hu : U ∈ B) (hv : V ∈ B) (hd : Disjoint U V)
    (hx : x ∈ U) (hy : y ∈ V) (ha : a ∈ U) (hb : b ∈ V) :
    side B x y ⊆ side B a b := by
  rintro z ⟨W, hw, h, h', hz⟩
  rcases hn W hw U hu ⟨x, h, hx⟩ with hs | hs
  · exact ⟨U, hu, ha, fun hh ↦ disjoint_left.mp hd hh hb, hs hz⟩
  refine ⟨W, hw, hs ha, fun hh ↦ ?_, hz⟩
  rcases hn W hw V hv ⟨b, hh, hb⟩ with ht | ht
  · exact disjoint_left.mp hd hx (ht h)
  exact h' (ht hy)

variable [TopologicalSpace X] [T2Space X]

theorem Nested.clopen (hn : Nested B) (hB : IsTopologicalBasis B) {x y : X}
    (h : x ≠ y) : IsClopen (side B x y) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), isOpen_iff_mem_nhds.mpr ?_⟩
  · intro z hz
    obtain ⟨V, hv, hx, hs⟩ := hB.exists_subset_of_mem_open
      (show x ∈ ({y} : Set X)ᶜ from h) isClosed_singleton.isOpen_compl
    have he : z ≠ x := fun e ↦ hz ⟨V, hv, hx, fun h ↦ hs h rfl, e.symm ▸ hx⟩
    obtain ⟨W, hw, hz', ht⟩ := hB.exists_subset_of_mem_open
      (show z ∈ ({x} : Set X)ᶜ from he) isClosed_singleton.isOpen_compl
    apply mem_of_superset ((hB.isOpen hw).mem_nhds hz')
    rintro t ht' ⟨U, hu, hx', hy', hh⟩
    rcases hn W hw U hu ⟨t, ht', hh⟩ with hs | hs
    · exact hz ⟨U, hu, hx', hy', hs hz'⟩
    exact ht (hs hx') rfl
  rintro z ⟨U, hu, hx, hy, hz⟩
  exact mem_of_superset ((hB.isOpen hu).mem_nhds hz) fun _ h ↦ ⟨U, hu, hx, hy, h⟩

theorem Nested.strong (hn : Nested B) (hB : IsTopologicalBasis B) : Strong X := by
  refine strong_of_clopen (fun p ↦ side B p.val.1 p.val.2)
    (fun p ↦ hn.clopen hB p.property) ?_ ?_
  · intro p
    obtain ⟨V, hv, hx, hs⟩ := hB.exists_subset_of_mem_open
      (show p.val.1 ∈ ({p.val.2} : Set X)ᶜ from p.property) isClosed_singleton.isOpen_compl
    refine ⟨⟨V, hv, hx, fun h ↦ hs h rfl, hx⟩, ?_⟩
    rintro ⟨_, _, _, h, hy⟩
    exact h hy
  intro p
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation p.property
  obtain ⟨W, hw, hx, hs⟩ := hB.exists_subset_of_mem_open hx hu
  obtain ⟨Z, hz, hy, ht⟩ := hB.exists_subset_of_mem_open hy hv
  have hd' := hd.mono hs ht
  have ho := ((hB.isOpen hw).prod (hB.isOpen hz)).mem_nhds (show p.val ∈ _ from ⟨hx, hy⟩)
  filter_upwards [(continuous_subtypeVal.continuousAt (x := p)).preimage_mem_nhds ho] with q hq
  exact Subset.antisymm (hn.subset hw hz hd' hq.1 hq.2 hx hy)
    (hn.subset hw hz hd' hx hy hq.1 hq.2)

end TopologyByExample.UrysohnSeparators
