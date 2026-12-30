/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.GapPaths

/-!
# Injective paths between the circles

An endpoint on the second circle either lies on the first as well,
is a junction, or can reach the next gate without meeting the first
circle. The two possible directions on the first circle handle the
opposite orientations at a junction and a gate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

theorem same_circle {Y : Type*} [TopologicalSpace Y] {f : Loop → Y} (hf : IsOpenEmbedding f)
    {x y : Y} (hx : x ∈ range f) (hy : y ∈ range f) (hne : x ≠ y) :
    Passage x y univ := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  obtain ⟨s, hs, rfl⟩ := represent u
  obtain ⟨t, ht, rfl⟩ := represent v
  rcases lt_or_gt_of_ne (ne_of_apply_ne (lift f) hne) with h | h
  · have hm : Icc s t ⊆ Ico (-1 : ℝ) 1 := fun _ hv ↦ ⟨hs.1.trans hv.1, hv.2.trans_lt ht.2⟩
    exact (interval h (lift_continuous hf).continuousOn ((lift_base hf).mono hm)).joined
  have hm : Icc t s ⊆ Ico (-1 : ℝ) 1 := fun _ hv ↦ ⟨ht.1.trans hv.1, hv.2.trans_lt hs.2⟩
  exact (interval h (lift_continuous hf).continuousOn ((lift_base hf).mono hm)).flip.joined

variable {X : Type} (T : Layout X) [Countable T.leaf] [Infinite T.leaf]

theorem between_circles {x y : Space T} (hx : x ∈ range (blocks T))
    (hy : y ∈ range (bridges T)) (hne : x ≠ y) : Passage x y univ := by
  by_cases ha : y ∈ range (blocks T)
  · exact same_circle (open_blocks T) hx ha hne
  obtain ⟨u, rfl⟩ := hx
  by_cases hj : y ∈ range (knot T)
  · obtain ⟨ij, rfl⟩ := hj
    exact (spin_back (v := u) (open_blocks T) (to_knot T ij false) ha).joined
  have he : y ∉ range (embed T) := (complement T).ge (.inr hy)
  have ho : y ∉ core T := fun h ↦ (h.resolve_right hj).elim ha he
  refine (across_gap T ho fun ij ↦ ?_).flip
  have hg : gate T ij ∉ range (blocks T) := fun h ↦ gate_out T ij (.inl (.inl h))
  exact (spin (open_blocks T) (from_gate T ij) hg).mono
    (insert_subset_insert ((subset_union_left).trans subset_union_left))

end Paths

end TopologyByExample.HalfLineBridges
