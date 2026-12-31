/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Depart
import Mathlib.Tactic.NormNum

/-!
# Injective paths to the junctions

First visit the leaf owning the target junction. Arrive by
its left half block and leave on the right half block. Choosing
the initial tile small enough prevents premature intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The points in a half block and its associated junctions,
together with the centre. -/
def half (i : T.leaf) (b : Bool) : Set (Space T) :=
  insert (embed T i.val) (segment (i, b) (Ioo 0 4))

theorem half_core (i : T.leaf) (b : Bool) : half T i b ⊆ region T {i.val} := by
  rintro y (rfl | h)
  · exact ⟨_, rfl, .inl rfl⟩
  exact ⟨_, rfl, .inr ⟨i, rfl, b, h⟩⟩

theorem apart (i : T.leaf) {y : Space T} (hl : y ∈ half T i false)
    (hr : y ∈ half T i true) : y = embed T i.val := by
  rcases hl with h | h
  · exact h
  rcases hr with h' | h'
  · exact h'
  cases segment_eq h h'

theorem span_half (i j : T.leaf) (b : Bool) :
    span T (i, b) 0 (cut j) ⊆ half T i b := by
  rintro y ⟨t, ht, rfl⟩
  exact .inr (.inl ⟨t, ⟨ht.1, (ht.2.trans_le (cut_le j)).trans (by norm_num)⟩, rfl⟩)

theorem right_half (i j : T.leaf) : Passage (embed T i.val) (knot T (i, j))
    (half T i true) := by
  refine (at_leaf T (i, j) false).mono (insert_subset (.inl rfl) (insert_subset ?_
    (span_half T i j true)))
  exact .inr (.inr ⟨rfl, j, rfl⟩)

theorem left_half (i j : T.leaf) : Passage (embed T i.val) (knot T (j, i))
    (insert (knot T (j, i)) (half T i false)) :=
  (at_leaf T (j, i) true).mono (insert_subset (.inr (.inl rfl))
    (insert_subset_insert (span_half T i j false)))

theorem to_junction [TopologicalSpace X] [T1Space X] (h : Realizes T)
    (x : X) (ij : T.leaf × T.leaf) : Passage (embed T x) (knot T ij) univ := by
  obtain ⟨i, j⟩ := ij
  by_cases hx : x = i.val
  · subst x
    exact (right_half T i j).joined
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hx)
  have hd : Disjoint (T.K x k) {i.val} := disjoint_singleton_right.mpr (fun hi ↦ hk hi rfl)
  have hg := disjoint_left.mp (region_disjoint T hd)
  let u := endAt T x k
  have hu : u.val ∈ T.K x k := ((supply T).tiles x k).target_mem
  have hp := (depart_right T x k i).append (left_half T i u).flip
    (fun _ hy hy' ↦ hy'.resolve_right fun hw ↦ hg hy (half_core T i false hw))
  refine (hp.append (right_half T i j) ?_).joined
  rintro y (hy | rfl | hy) hr
  · exact (hg hy (half_core T i true hr)).elim
  · exact (hg (knot_region T (u, i) hu) (half_core T i true hr)).elim
  exact apart T i hy hr

end Paths

end TopologyByExample.HalfLineBridges
