/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Maps.Basic

/-!
# Michael modifications along two subsets

On the union of two subsets of a topological space keep the ordinary
relative neighbourhoods at the first subset and isolate all remaining
points. For a countable dense first subset, concentration and strong
selection properties can survive this refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} (D L : Set X)

/-- The union with the Michael topology retaining the old neighbourhoods on D. -/
def Space := ↥(D ∪ L)

variable {D L}

/-- The inclusion into the ambient space. -/
def out (p : Space D L) : X := p.val

/-- Regard a point of the union as a point of the modification. -/
def point (x : X) (h : x ∈ D ∪ L) : Space D L := ⟨x, h⟩

/-- Points of the retained subset. -/
def keep (L : Set X) (d : D) : Space D L := point d.val (.inl d.property)

/-- Points of the second subset. -/
def add (D : Set X) (a : L) : Space D L := point a.val (.inr a.property)

/-- Every point belongs to the union. -/
theorem mem (p : Space D L) : out p ∈ D ∪ L := p.property

/-- The inclusion is injective. -/
theorem injective_out : Injective (out : Space D L → X) := Subtype.val_injective

/-- The inclusion has image exactly the given union. -/
theorem range_out : range (out : Space D L → X) = D ∪ L := by
  ext x
  exact ⟨fun ⟨p, h⟩ ↦ h ▸ mem p, fun h ↦ ⟨point x h, rfl⟩⟩

variable [TopologicalSpace X]

/-- An open set must contain an ordinary relative neighbourhood at retained points only. -/
def IsOpenSet (U : Set (Space D L)) : Prop :=
  ∀ p ∈ U, out p ∈ D → ∃ V : Set X, IsOpen V ∧ out p ∈ V ∧ out ⁻¹' V ⊆ U

instance : TopologicalSpace (Space D L) where
  IsOpen := IsOpenSet
  isOpen_univ := fun p _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter U V hu hv := by
    rintro p ⟨hp, hq⟩ hd
    obtain ⟨A, ha, hpa, h₁⟩ := hu p hp hd
    obtain ⟨B, hb, hpb, h₂⟩ := hv p hq hd
    exact ⟨A ∩ B, ha.inter hb, ⟨hpa, hpb⟩, inter_subset_inter h₁ h₂⟩
  isOpen_sUnion F hf p hp hd := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hp
    obtain ⟨A, ha, hp, hs⟩ := hf U hu p hx hd
    exact ⟨A, ha, hp, hs.trans (subset_sUnion_of_mem hu)⟩

/-- The open-set criterion. -/
theorem isOpen_iff {U : Set (Space D L)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- All ordinary relatively open sets are open in the modification. -/
theorem continuous_out : Continuous (out : Space D L → X) :=
  continuous_def.mpr fun V hv ↦ isOpen_iff.mpr fun _ hx _ ↦ ⟨V, hv, hx, Subset.rfl⟩

/-- Outside the retained subset every singleton is open. -/
theorem open_singleton {p : Space D L} (hp : out p ∉ D) : IsOpen {p} :=
  isOpen_iff.mpr fun _ hx hd ↦ (hp ((mem_singleton_iff.mp hx) ▸ hd)).elim

/-- The largest ambient open set whose trace is contained in a given set. -/
def ordinary (U : Set (Space D L)) : Set X :=
  interior {x | ∀ p : Space D L, out p = x → p ∈ U}

/-- The ordinary part captures all retained points of an open set. -/
theorem ordinary_mem {U : Set (Space D L)} (hu : IsOpen U) {p : Space D L}
    (hp : p ∈ U) (hd : out p ∈ D) : out p ∈ ordinary U := by
  obtain ⟨V, hv, hx, hs⟩ := isOpen_iff.mp hu p hp hd
  exact mem_interior.mpr ⟨V, fun _ hy q he ↦ hs (show out q ∈ V from he ▸ hy), hv, hx⟩

/-- All points above the ordinary part belong to the given set. -/
theorem mem_of_ordinary {U : Set (Space D L)} {p : Space D L}
    (h : out p ∈ ordinary U) : p ∈ U :=
  interior_subset h p rfl

end TopologyByExample.MichaelModification
