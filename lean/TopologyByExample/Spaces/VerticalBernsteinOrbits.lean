/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinExtensions

/-!
# Orbit saturation

The separation condition passes from pairs to the invariant sets they generate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- The orbit of a point under the old subgroup. -/
def orbit (G : Subgroup Motion) (x : V) : Set V := range fun g : G ↦ g.val x

/-- Saturate a set by all motions in the given subgroup. -/
def saturate (G : Subgroup Motion) (S : Set V) : Set V :=
  ⋃ g : G, g.val '' S

variable {G : Subgroup Motion} {P Q : Set V} {x y : V}

theorem orbit_iff : y ∈ orbit G x ↔ ∃ g ∈ G, g x = y := by
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨g.val, g.property, rfl⟩
  · rintro ⟨g, hg, rfl⟩
    exact ⟨⟨g, hg⟩, rfl⟩

theorem subset_saturate (G : Subgroup Motion) (P : Set V) : P ⊆ saturate G P :=
  fun x hx ↦ mem_iUnion.mpr ⟨1, x, hx, rfl⟩

theorem saturate_stable (G : Subgroup Motion) (P : Set V) : Stable G (saturate G P) := by
  intro g hg x hx
  obtain ⟨f, y, hy, rfl⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨⟨g, hg⟩ * f, y, hy, rfl⟩

theorem countable_saturate (G : Subgroup Motion) [Countable G] (hp : P.Countable) :
    (saturate G P).Countable :=
  countable_iUnion fun _ ↦ hp.image _

theorem Separate.disjoint (h : Separate G P Q) :
    Disjoint (saturate G P) (saturate G Q) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨f, p, hp, rfl⟩ := mem_iUnion.mp hx
  obtain ⟨g, q, hq, he⟩ := mem_iUnion.mp hy
  apply h _ (G.mul_mem (G.inv_mem g.property) f.property) p hp
  rwa [Motion.mul_apply, ← he, Motion.inv_apply]

theorem Stable.maps_iff (h : Stable G P) {g : Motion} (hg : g ∈ G) (x : V) :
    g x ∈ P ↔ x ∈ P :=
  ⟨fun hx ↦ by simpa using h _ (G.inv_mem hg) hx, fun hx ↦ h _ hg hx⟩

theorem Stable.separate (h : Stable G Q) (hd : Disjoint P Q) : Separate G P Q :=
  fun _ hg _ hx ↦ h.outside hg (disjoint_left.mp hd hx)

end TopologyByExample.VerticalBernstein
