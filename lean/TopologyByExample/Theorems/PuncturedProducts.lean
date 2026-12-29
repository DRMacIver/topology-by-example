/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic

/-!
# Connectedness after deleting a point from a product

In a rectangle with preconnected sides, any nonempty family of rows together
with any nonempty family of columns has preconnected union. In particular a
point cannot disconnect the rectangle if both sides have at least two points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S A : Set X} {T B : Set Y}

/-- Any chosen row meets every chosen column. -/
theorem isPreconnected_prod_cross (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hA : A ⊆ S) (hB : B ⊆ T) (ha : A.Nonempty) (hb : B.Nonempty) :
    IsPreconnected (S ×ˢ B ∪ A ×ˢ T) := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := hb
  apply isPreconnected_of_forall (a, b)
  rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
  · refine ⟨S ×ˢ {y} ∪ {a} ×ˢ T,
      union_subset_union (prod_mono_right (singleton_subset_iff.mpr hy))
        (prod_mono_left (singleton_subset_iff.mpr ha)),
      Or.inr ⟨rfl, hB hb⟩, Or.inl ⟨hx, rfl⟩, ?_⟩
    exact (hS.prod isPreconnected_singleton).union (a, y) ⟨hA ha, rfl⟩ ⟨rfl, hB hy⟩
      (isPreconnected_singleton.prod hT)
  · refine ⟨S ×ˢ {b} ∪ {x} ×ˢ T,
      union_subset_union (prod_mono_right (singleton_subset_iff.mpr hb))
        (prod_mono_left (singleton_subset_iff.mpr hx)),
      Or.inl ⟨hA ha, rfl⟩, Or.inr ⟨rfl, hy⟩, ?_⟩
    exact (hS.prod isPreconnected_singleton).union (x, b) ⟨hA hx, rfl⟩ ⟨rfl, hB hb⟩
      (isPreconnected_singleton.prod hT)

/-- Delete a point from a product of two nontrivial preconnected sets. -/
theorem isPreconnected_prod_sdiff_singleton (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hS' : S.Nontrivial) (hT' : T.Nontrivial) (p : X × Y) :
    IsPreconnected (S ×ˢ T \ {p}) := by
  obtain ⟨a, ha, hax⟩ := hS'.exists_ne p.1
  obtain ⟨b, hb, hby⟩ := hT'.exists_ne p.2
  obtain ⟨x, y⟩ := p
  rw [← singleton_prod_singleton, prod_sdiff_prod]
  exact isPreconnected_prod_cross hS hT sdiff_subset sdiff_subset
    ⟨a, ha, hax⟩ ⟨b, hb, hby⟩

/-- A product of two nontrivial preconnected spaces has no cut point. -/
theorem isPreconnected_compl_singleton_prod [PreconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] (p : X × Y) : IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  simpa only [univ_prod_univ, sdiff_eq, univ_inter] using
    isPreconnected_prod_sdiff_singleton isPreconnected_univ isPreconnected_univ
      nontrivial_univ nontrivial_univ p

end TopologyByExample
