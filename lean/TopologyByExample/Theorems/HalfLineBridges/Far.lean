/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Terminal
public import TopologyByExample.Theorems.HalfLineBridges.Depart
import Mathlib.Tactic.NormNum

/-!
# Reaching the first circle from a nonisolated centre

Reserve a half block above the target angle. Shrink the initial
tile until all its blocks lie even higher. A connector from that
tile can then turn into the reserved block, from which we descend
along the circle without revisiting any point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem fresh [Infinite T.leaf] {a : ℝ} (ha : a < 1) (b : Bool) (N : ℕ) :
    ∃ j : T.leaf, a < angle (j, b) (-2) ∧ N ≤ number j := by
  obtain ⟨M, hm⟩ := late_angles (D := T.leaf × Bool) ha
  have hs := (few (D := T.leaf × Bool) M).image Prod.fst
  obtain ⟨j, hj⟩ := (hs.union (few N)).exists_notMem
  exact ⟨j, hm _ (le_of_not_gt fun h ↦ hj (.inl ⟨(j, b), h, rfl⟩)),
    le_of_not_gt fun h ↦ hj (.inr h)⟩

variable [TopologicalSpace X] [T1Space X]

theorem avoid_initial (h : Realizes T) {x : X} (hx : x ∉ T.leaf) {c : ℝ} (hc : c < 1) :
    ∃ k, ∀ t ∈ Ico (-1 : ℝ) c, lift (blocks T) t ∉ region T (T.K x k) := by
  obtain ⟨N, hn⟩ := late_angles (D := T.leaf × Bool) hc
  let E := (fun e : T.leaf × Bool ↦ e.1.val) '' {e | number e < N}
  have he : E.Finite := (few N).image _
  have hv : x ∈ Eᶜ := by
    rintro ⟨e, -, rfl⟩
    exact hx e.1.property
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp (he.isClosed.isOpen_compl.mem_nhds hv)
  refine ⟨k, ?_⟩
  rintro t ht ⟨z, hz, hz'⟩
  change lift (blocks T) t ∈ cell T.leaf z at hz'
  rcases hz' with heq | ⟨i, rfl, b, ⟨s, hs, heq⟩ | ⟨-, j, heq⟩⟩
  · cases heq
  · have hlo := hn (i, b) (le_of_not_gt fun h' ↦ hk hz ⟨(i, b), h', rfl⟩)
    have ht' : t ∈ Ico (-1 : ℝ) 1 := ⟨ht.1, ht.2.trans hc⟩
    have heq' : angle (i, b) s = t :=
      lift_base (open_blocks T) (Ioo_subset_Ico_self (angle_inside (i, b) s)) ht' heq
    exact ht.2.not_ge ((hlo.trans ((angle_mono (i, b))
      ((by norm_num : (-2 : ℝ) < 0).trans hs.1))).trans_eq heq').le
  exact knot_out T (i, j) ⟨(t : Loop), heq⟩

theorem nonleaf [Infinite T.leaf] (h : Realizes T) {x : X} (hx : x ∉ T.leaf)
    {y : Space T} {a : ℝ} (hy : Terminal T a y) :
    Passage (embed T x) y (insert y (core T)) := by
  obtain ⟨j, hj, -⟩ := fresh T hy.inside.2 false 0
  obtain ⟨k, hk⟩ := avoid_initial T h hx (angle_inside (j, false) 4).2
  let i := endAt T x k
  have hcut : -2 < cut i := (by norm_num : (-2 : ℝ) < 1).trans (cut_gt i)
  have hh : a < exitAngle T (i, j) true := hj.trans ((angle_mono (j, false)) hcut)
  refine descend hy hh (depart_right T x k j) (region_core T _) fun t ht ↦ hk t ?_
  have hu : cut i < 4 := (cut_le i).trans_lt (by norm_num)
  exact ⟨hy.inside.1.trans ht.1, ht.2.trans ((angle_mono (j, false)) hu)⟩

end Paths

end TopologyByExample.HalfLineBridges
