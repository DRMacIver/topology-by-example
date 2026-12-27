/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Spaces.LeftDeletionWindows
public import Mathlib.Topology.MetricSpace.ProperSpace.Real

/-!
# Simultaneous approximation from above

On a fixed compact interval choose finitely many possible values at
each stage. The compact sets in our tests consist of these convergent
sequences in opposite pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open TopologyByExample.LeftDeletion.Dyadic

/-- Parameter interval for the compact tests. -/
def segment : Set ℝ := Icc (-1) 1

/-- Upper approximants taking only finitely many values on the segment. -/
structure Mesh where
  /-- The available values at step n. -/
  grid : ℕ → Finset ℝ
  /-- Chosen approximant for a real point. -/
  step : ℕ → ℝ → ℝ
  above : ∀ n t, t < step n t
  bound : ∀ n t, step n t < t + radius (n + 2)
  mem : ∀ n t, t ∈ segment → step n t ∈ grid n

theorem mesh_exists : Nonempty Mesh := by
  have hg (n : ℕ) : ∃ D : Finset ℝ, ∀ t : ℝ, ∃ d : ℝ, t < d ∧
      d < t + radius (n + 2) ∧ (t ∈ segment → d ∈ D) := by
    let U (d : ℝ) := Ioo (d - radius (n + 2)) d
    have hl (t : ℝ) : ∃ d, t ∈ U d := by
      obtain ⟨d, h, h'⟩ := exists_between (lt_add_of_pos_right t (radius_pos (n + 2)))
      exact ⟨d, sub_lt_iff_lt_add.mpr h', h⟩
    obtain ⟨D, hd⟩ := (show IsCompact segment from isCompact_Icc).elim_finite_subcover
      U (fun _ ↦ isOpen_Ioo) (fun t _ ↦ mem_iUnion.mpr (hl t))
    refine ⟨D, fun t ↦ ?_⟩
    by_cases h : t ∈ segment
    · obtain ⟨d, hd', ht⟩ := mem_iUnion₂.mp (hd h)
      exact ⟨d, ht.2, sub_lt_iff_lt_add.mp ht.1, fun _ ↦ hd'⟩
    obtain ⟨d, ht⟩ := hl t
    exact ⟨d, ht.2, sub_lt_iff_lt_add.mp ht.1, fun he ↦ (h he).elim⟩
  choose D hd using hg
  choose s ha hb hm using hd
  exact ⟨⟨D, s, ha, hb, hm⟩⟩

namespace Mesh

variable (M : Mesh) (I : Rule)

/-- A point together with its upper approximants. -/
def right (t : ℝ) : Set (Line I) :=
  insert ⟨t⟩ (range (fun n ↦ ⟨M.step n t⟩))

/-- A symmetric pair of right-hand sequences. -/
def pair (t : ℝ) : Set (Line I) := M.right I t ∪ M.right I (-t)

theorem compact_right (t : ℝ) : IsCompact (M.right I t) := by
  have ht : Tendsto (fun n ↦ (⟨M.step n t⟩ : Line I)) atTop (𝓝 (⟨t⟩ : Line I)) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨b, hb, hs⟩ := Line.right hu
    obtain ⟨N, hn⟩ := eventually_atTop.mp
      (radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr (show t < b from hb))))
    refine mem_of_superset (Ici_mem_atTop N) fun n h ↦ ?_
    exact hs ⟨(M.above n t).le, (M.bound n t).trans
      (by linarith [hn (n + 2) (le_trans (show N ≤ n from h) (Nat.le_add_right n 2))])⟩
  exact ht.isCompact_insert_range

theorem compact_pair (t : ℝ) : IsCompact (M.pair I t) :=
  (M.compact_right I t).union (M.compact_right I (-t))

end Mesh

end TopologyByExample.LeftDeletion
