/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Rising

/-!
# Descending along the first circle

Once a junction has been reached, we can leave it on the other
side and travel down to any prescribed lower angle, provided that
the route so far has stayed out of this portion of the circle.
We also allow a different limit at the terminal angle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- A possible terminal point while travelling in decreasing order
of angle on the first circle. The gate at the edge of an overlap
is the main case outside that circle. -/
structure Terminal (a : ℝ) (y : Space T) : Prop where
  inside : a ∈ Ico (-1 : ℝ) 1
  location : y = lift (blocks T) a ∨ y ∉ core T
  limit : Tendsto (lift (blocks T)) (𝓝[>] a) (𝓝 y)

theorem terminal_gate (ij : T.leaf × T.leaf) :
    Terminal T (angle (ij.1, true) (lower ij.2)) (gate T ij) :=
  ⟨Ioo_subset_Ico_self (angle_inside _ _), .inr (gate_out T ij), from_gate T ij⟩

theorem terminal_circle (v : Loop) : ∃ a, Terminal T a (blocks T v) := by
  obtain ⟨a, ha, rfl⟩ := represent v
  exact ⟨_, ha, .inl rfl, ((lift_continuous (open_blocks T)).tendsto a).mono_left
    nhdsWithin_le_nhds⟩

/-- Angle at which a junction is approached from this side. -/
def exitAngle (ij : T.leaf × T.leaf) (b : Bool) :=
  angle (side ij b) (cut (other ij b))

variable {T} {x y : Space T} {a : ℝ} {ij : T.leaf × T.leaf} {b : Bool}

theorem from_terminal (hy : Terminal T a y) (h : a < exitAngle T ij b) :
    Passage y (knot T ij)
      (insert y (insert (knot T ij) (lift (blocks T) '' Ioo a (exitAngle T ij b)))) := by
  have ht : exitAngle T ij b < 1 := (angle_inside _ _).2
  have hu : Ioo a (exitAngle T ij b) ⊆ Ico (-1 : ℝ) 1 :=
    fun _ hs ↦ ⟨hy.inside.1.trans hs.1.le, hs.2.trans ht⟩
  have hf := open_blocks T
  refine ends h (lift_continuous hf) ((lift_base hf).mono hu) hy.limit
    (to_knot T ij b) ?_ (fun _ _ he ↦ knot_out T ij ⟨_, he⟩) ?_
  · intro t hs he
    rcases hy.location with hl | hl
    · exact hs.1.ne (lift_base hf hy.inside (hu hs) (hl.symm.trans he.symm))
    exact hl (.inl (.inl ⟨_, he⟩))
  intro he
  rcases hy.location with hl | hl
  · exact knot_out T ij ⟨_, hl.symm.trans he⟩
  exact hl (.inr ⟨_, he.symm⟩)

theorem descend {S : Set (Space T)} (hy : Terminal T a y) (h : a < exitAngle T ij b)
    (p : Passage x (knot T ij) S) (hs : S ⊆ core T)
    (ha : ∀ t ∈ Ico a (exitAngle T ij b), lift (blocks T) t ∉ S) :
    Passage x y (insert y (core T)) := by
  refine (p.append (from_terminal hy h).flip ?_).mono
    (union_subset (hs.trans (subset_insert _ _)) (insert_subset_insert
      (insert_subset (.inr (mem_range_self ij)) ?_)))
  · rintro z hz (rfl | he | ⟨t, ht, rfl⟩)
    · rcases hy.location with hl | hl
      · exact (ha a ⟨le_rfl, h⟩ (hl ▸ hz)).elim
      exact (hl (hs hz)).elim
    · exact he
    exact (ha t (Ioo_subset_Ico_self ht) hz).elim
  rintro _ ⟨t, -, rfl⟩
  exact .inl (.inl (mem_range_self (t : Loop)))

end Paths

end TopologyByExample.HalfLineBridges
