/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Identification

/-!
# Two circles glued along open strips

Each circle has an injective map to the new set. Wherever both circles reach
the same point they prescribe exactly the same neighbourhood filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

/-- Keep all centres, all points of the first circle, and the points of the
second circle outside the open strips. -/
abbrev Carrier (X D : Type) [Countable D] :=
  X ⊕ Loop ⊕ {v : Loop // v ∉ range (entry (D := D))}

variable {X D : Type} [Countable D]

/-- Centre inclusion. -/
def hub (x : X) : Carrier X D := .inl x

/-- First circle. -/
def north (v : Loop) : Carrier X D := .inr (.inl v)

open Classical in
/-- The second circle shares the open strips with the first circle. -/
def south (v : Loop) : Carrier X D :=
  if h : v ∈ range (entry (D := D)) then north (landing h.choose)
  else .inr (.inr ⟨v, h⟩)

theorem north_injective : Injective (north (X := X) (D := D)) :=
  fun _ _ he ↦ Sum.inl.inj (Sum.inr.inj he)

theorem south_entry (g : Glue D) :
    south (entry g) = (north (landing g) : Carrier X D) := by
  have h : entry g ∈ range (entry (D := D)) := ⟨g, rfl⟩
  rw [south, dite_eq_left h, entry_injective h.choose_spec]

theorem south_free {v : Loop} (hv : v ∉ range (entry (D := D))) :
    south v = (.inr (.inr ⟨v, hv⟩) : Carrier X D) := by rw [south, dite_eq_right hv]

theorem south_injective : Injective (south (X := X) (D := D)) := by
  intro u v he
  by_cases hu : u ∈ range (entry (D := D))
  · obtain ⟨g, rfl⟩ := hu
    rw [south_entry] at he
    by_cases hv : v ∈ range (entry (D := D))
    · obtain ⟨f, rfl⟩ := hv
      rw [south_entry] at he
      exact congrArg _ (landing_injective (north_injective he))
    rw [south_free hv] at he
    cases he
  rw [south_free hu] at he
  by_cases hv : v ∈ range (entry (D := D))
  · obtain ⟨f, rfl⟩ := hv
    rw [south_entry] at he
    cases he
  rw [south_free hv] at he
  exact congrArg Subtype.val (Sum.inr.inj (Sum.inr.inj he))

theorem overlap (q : D × D) (b : Bool) {s : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 0) :
    south (block q (orient b s)) =
      (north (block (side q b) (switch (other q b) s)) : Carrier X D) :=
  south_entry (q, b, ⟨s, hs⟩)

theorem overlap_filter (g : Glue D) :
    map (south (X := X) (D := D)) (𝓝 (entry g)) =
      map north (𝓝 (landing g)) := by
  rcases g with ⟨q, b, s⟩
  have hl : IsOpenEmbedding (block q ∘ orient b) :=
    (block_embedding q).comp (orient b).isOpenEmbedding
  have hr : IsOpenEmbedding (block (side q b) ∘ switch (other q b)) :=
    (block_embedding _).comp (switch _).toHomeomorph.isOpenEmbedding
  have h : (south (X := X) (D := D) ∘ (block q ∘ orient b)) =ᶠ[𝓝 s.val]
      north ∘ (block (side q b) ∘ switch (other q b)) :=
    mem_of_superset (isOpen_Ioo.mem_nhds s.property) fun _ hs ↦ overlap q b hs
  have he := map_congr h
  rw [← map_map, hl.map_nhds_eq, ← map_map, hr.map_nhds_eq] at he
  exact he

/-- Prescribe the filters on both circles, leaving the choice at the centres open. -/
def atlas (G : X → Filter (Carrier X D)) : Carrier X D → Filter (Carrier X D)
  | .inl x => G x
  | .inr (.inl v) => map north (𝓝 v)
  | .inr (.inr u) => map south (𝓝 u.val)

theorem north_chart (G : X → Filter (Carrier X D)) (v : Loop) :
    map north (𝓝 v) = atlas G (north v) := rfl

theorem south_chart (G : X → Filter (Carrier X D)) (v : Loop) :
    map south (𝓝 v) = atlas G (south v) := by
  by_cases hv : v ∈ range (entry (D := D))
  · obtain ⟨g, rfl⟩ := hv
    rw [south_entry, overlap_filter, north_chart G]
  rw [south_free hv]
  rfl

theorem all_charts (G : X → Filter (Carrier X D)) (h : ∀ x, ChartAt (atlas G) (hub x)) :
    ∀ y, ChartAt (atlas G) y := by
  rintro (x | (v | u))
  · exact h x
  · exact (charts v).push north_injective (north_chart G)
  have hu := (charts u.val).push south_injective (south_chart G)
  rw [south_free u.property] at hu
  exact hu

end Circles

end TopologyByExample.HalfLineBridges
