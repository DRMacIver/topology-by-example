/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Separation.Hausdorff

/-!
# Linking ultrafilter spaces along the interval

Take a copy of a single-ultrafilter space for each continuous map to
the unit interval. For each point of such a copy add an isolated point
that specialises both to that point and to a root labelled by its value.
The root set is discrete as a subspace. The links constrain the real
functions on it, while the separate copies determine closures locally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.IntervalTracks

/-- The natural numbers with one free ultrafilter point. -/
abbrev Branch := SingleUltrafilter (hyperfilter ℕ)

/-- A continuous map from a branch to the unit interval. -/
abbrev Track := C(Branch, I)

/-- The points of the space of linked tracks. -/
inductive Space
  /-- One root for each value. -/
  | root (x : I)
  /-- A private copy of the branch for each track. -/
  | vertex (t : Track) (b : Branch)
  /-- The isolated point over a vertex and its corresponding root. -/
  | link (t : Track) (b : Branch)

open Space

instance : Nonempty Space := ⟨root 0⟩

instance : Nontrivial Space :=
  ⟨root 0, root 1, fun h ↦ zero_ne_one (root.inj h)⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ t, IsOpen (vertex t ⁻¹' U)) ∧
    ∀ t b, vertex t b ∈ U ∨ root (t b) ∈ U → link t b ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun t ↦ (hu.1 t).inter (hv.1 t), fun t b h ↦
      ⟨hu.2 t b (h.imp And.left And.left), hv.2 t b (h.imp And.right And.right)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun t ↦ ?_, fun t b h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 t
    · rcases h with ⟨U, hu, hv⟩ | ⟨U, hu, hr⟩
      · exact ⟨U, hu, (hS U hu).2 t b (.inl hv)⟩
      · exact ⟨U, hu, (hS U hu).2 t b (.inr hr)⟩

/-- Points in a copy with their links. -/
def patch (t : Track) (s : Set Branch) : Set Space := vertex t '' s ∪ link t '' s

/-- The least neighbourhood of a root. -/
def star (x : I) : Set Space :=
  {root x} ∪ {z | ∃ (t : Track) (b : Branch), t b = x ∧ z = link t b}

theorem isOpen_patch (t : Track) {s : Set Branch} (hs : IsOpen s) :
    IsOpen (patch t s) := by
  refine ⟨fun u ↦ ?_, ?_⟩
  · by_cases h : t = u
    · subst u
      simpa [patch, preimage, mem_image] using hs
    · simp [patch, preimage, mem_image, h]
  · intro u b h
    have e : vertex u b ∈ vertex t '' s := by simpa [patch] using h
    obtain ⟨a, ha, e⟩ := e
    obtain ⟨rfl, rfl⟩ := vertex.inj e
    exact .inr (mem_image_of_mem _ ha)

theorem isOpen_star (x : I) : IsOpen (star x) := by
  refine ⟨fun t ↦ ?_, fun t b h ↦ ?_⟩
  · simp [star, preimage]
  · exact .inr ⟨t, b, by simpa [star] using h, rfl⟩

theorem star_subset {x : I} {U : Set Space} (ho : IsOpen U) (hx : root x ∈ U) :
    star x ⊆ U := by
  rintro z (rfl | ⟨t, b, rfl, rfl⟩)
  · exact hx
  · exact ho.2 t b (.inr hx)

theorem isOpen_link (t : Track) (b : Branch) : IsOpen ({link t b} : Set Space) :=
  ⟨fun u ↦ by simp [preimage], fun u c h ↦ by simp at h⟩

theorem vertex_continuous (t : Track) : Continuous (vertex t) :=
  continuous_def.mpr fun _ hU ↦ hU.1 t

theorem link_vertex (t : Track) (b : Branch) : link t b ⤳ vertex t b :=
  specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 t b (.inl hb)

theorem link_root (t : Track) (b : Branch) : link t b ⤳ root (t b) :=
  specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 t b (.inr hb)

/-- The map recording the value on every track and root. -/
def value : Space → I
  | root x => x
  | vertex t b | link t b => t b

theorem continuous_value : Continuous value :=
  continuous_def.mpr fun _ ho ↦ ⟨fun t ↦ ho.preimage t.continuous,
    fun _ _ h ↦ h.elim id id⟩

end TopologyByExample.IntervalTracks
