/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormedBoundedTurning
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.Linarith

/-!
# Filling in a boundary of bounded turning

If a segment leaves a closed set, each of its ends in the set
can be joined to the boundary inside the segment. The boundary
then supplies a controlled connection between these two pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X] {S T : Set X}

/-- Every component of the trace of a closed set on a continuum
that leaves it meets the frontier. -/
theorem exists_mem_frontier_connectedComponentIn (hs : IsClosed S)
    (ht : IsCompact T) (hc : IsPreconnected T) (h : ¬T ⊆ S) {x} (hx : x ∈ T ∩ S) :
    ∃ z ∈ connectedComponentIn (T ∩ S) x, z ∈ frontier S := by
  have hk := ht.inter_right hs
  have hb : (connectedComponentIn (T ∩ S) x ∩ closure Sᶜ).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp h
    have he : T ∩ S = T \ Sᶜ := (sdiff_compl ..).symm
    rw [he] at hx hk ⊢
    exact MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      hc hk ⟨y, hy, hy'⟩ hx
  obtain ⟨z, hz, hz'⟩ := hb
  exact ⟨z, hz, by rw [frontier_eq_closure_inter_closure]
                   exact ⟨subset_closure (connectedComponentIn_subset _ _ hz).2, hz'⟩⟩

/-- A closed subset of a normed space has bounded turning whenever
its frontier does. -/
theorem isBoundedTurning_of_frontier {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {A : Set E} (ha : IsClosed A) (hf : IsBoundedTurning (frontier A)) :
    IsBoundedTurning A := by
  obtain ⟨C, hc, ht⟩ := hf
  apply isBoundedTurning_of_pointed (C := 2 * C + 1) (by linarith)
  intro x hx y hy
  let L := segment ℝ x y
  have hx' : x ∈ L := left_mem_segment ..
  have hy' : y ∈ L := right_mem_segment ..
  have hl : IsPreconnected L := (convex_segment ..).isPreconnected
  have hk : IsCompact L := by
    unfold L
    rw [segment_eq_image]
    exact isCompact_Icc.image (by fun_prop)
  have hd : L ⊆ closedBall x (dist y x) :=
    (convex_closedBall x _).segment_subset (mem_closedBall_self dist_nonneg)
      (mem_closedBall.mpr le_rfl)
  have hm (z) (hz : z ∈ L) : dist z x ≤ (2 * C + 1) * dist y x :=
    (mem_closedBall.mp (hd hz)).trans (le_mul_of_one_le_left dist_nonneg (by linarith))
  by_cases hs : L ⊆ A
  · exact ⟨L, hs, hl, hx', hy', hm⟩
  let B (z : E) := connectedComponentIn (L ∩ A) z
  have hb (z) : B z ⊆ L ∩ A := connectedComponentIn_subset _ _
  obtain ⟨a, ha', haf⟩ := exists_mem_frontier_connectedComponentIn ha hk hl hs ⟨hx', hx⟩
  obtain ⟨b, hb', hbf⟩ := exists_mem_frontier_connectedComponentIn ha hk hl hs ⟨hy', hy⟩
  obtain ⟨U, hu, hp, hau, hbu, hD⟩ := ht a haf b hbf
  have hu' : U ⊆ A := hu.trans ha.frontier_subset
  have hbx : IsPreconnected (B x ∪ U) :=
    isPreconnected_connectedComponentIn.union a ha' hau hp.isPreconnected
  refine ⟨(B x ∪ U) ∪ B y, union_subset
    (union_subset ((hb x).trans inter_subset_right) hu') ((hb y).trans inter_subset_right),
    hbx.union b (.inr hbu) hb' isPreconnected_connectedComponentIn,
    .inl (.inl (mem_connectedComponentIn ⟨hx', hx⟩)),
    .inr (mem_connectedComponentIn ⟨hy', hy⟩), ?_⟩
  rintro z ((hz | hz) | hz)
  · exact hm z (hb x hz).1
  · have hax := mem_closedBall.mp (hd (hb x ha').1)
    have hbx' := mem_closedBall.mp (hd (hb y hb').1)
    have hba : dist b a ≤ 2 * dist y x := by linarith [dist_triangle_right b a x]
    linarith [mul_le_mul_of_nonneg_left hba (zero_le_one.trans hc), hD z hz a hau,
      dist_triangle z a x]
  · exact hm z (hb y hz).1

end TopologyByExample
