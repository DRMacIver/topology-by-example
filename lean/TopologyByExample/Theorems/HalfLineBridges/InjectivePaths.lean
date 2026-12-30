/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.CirclePaths
public import TopologyByExample.Theorems.HalfLineBridges.JunctionPaths
public import TopologyByExample.Theorems.HalfLineBridges.LeafTurns
import TopologyByExample.Theorems.HalfLineBridges.OrderedCover

/-!
# Injective path connectedness of the two-circle construction

Every two distinct points are joined by an injective path when
the space of centres is infinite and Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} [TopologicalSpace X] (T : Layout X) [Countable T.leaf]

section OneCentre

variable [T1Space X] [Infinite T.leaf]

theorem to_circle (h : Realizes T) (x : X) {y : Space T} (hy : y ∈ range (blocks T)) :
    Passage (embed T x) y univ := by
  obtain ⟨v, rfl⟩ := hy
  by_cases hx : x ∈ T.leaf
  · exact (spin (v := v) (open_blocks T) (from_leaf T ⟨x, hx⟩ false) (leaf_out T x)).joined
  obtain ⟨a, ha⟩ := terminal_circle T v
  exact (nonleaf T h hx ha).joined

theorem to_gate (h : Realizes T) (x : X) (ij : T.leaf × T.leaf) :
    Passage (embed T x) (gate T ij) (insert (gate T ij) (core T)) := by
  by_cases hx : x ∈ T.leaf
  · exact leaf_gate T ⟨x, hx⟩ ij
  exact nonleaf T h hx (terminal_gate T ij)

theorem to_bridge (h : Realizes T) (x : X) {y : Space T} (hy : y ∈ range (bridges T)) :
    Passage (embed T x) y univ := by
  by_cases ha : y ∈ range (blocks T)
  · exact to_circle T h x ha
  by_cases hj : y ∈ range (knot T)
  · obtain ⟨ij, rfl⟩ := hj
    exact to_junction T h x ij
  have he : y ∉ range (embed T) := (complement T).ge (.inr hy)
  have ho : y ∉ core T := fun h ↦ (h.resolve_right hj).elim ha he
  exact (across_gap T ho fun ij ↦ (to_gate T h x ij).flip).flip

end OneCentre

theorem all_pairs [T2Space X] [Infinite X] (h : Realizes T) {x y : Space T} (hne : x ≠ y) :
    Passage x y univ := by
  have := leaves_infinite T h
  rcases cases_cover T x with ⟨x, rfl⟩ | ha | hb <;>
    rcases cases_cover T y with ⟨y, rfl⟩ | hc | hd
  · exact centres T h (ne_of_apply_ne (embed T) hne)
  · exact to_circle T h x hc
  · exact to_bridge T h x hd
  · exact (to_circle T h y ha).flip
  · exact same_circle (open_blocks T) ha hc hne
  · exact between_circles T ha hd hne
  · exact (to_bridge T h y hb).flip
  · exact (between_circles T hc hb hne.symm).flip
  exact same_circle (open_bridges T) hb hd hne

theorem injective_paths [T2Space X] [Infinite X] (h : Realizes T) :
    InjectivelyPathConnectedSpace (Space T) := by
  refine ⟨fun x y hne ↦ ?_⟩
  obtain ⟨p, hp, -⟩ := all_pairs T h hne
  exact ⟨p, hp⟩

end Paths

end TopologyByExample.HalfLineBridges
