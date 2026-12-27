/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Rounding

/-!
# Connected fibres and inheritance of anchors

Each child is joined to the central child through corners of a single retained subcube.
Every anchor of the parent is already an anchor of one of its children.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

variable {n : ℕ}

/-- The children of a dual box. -/
def siblings (v : Vertex n) : Set (Vertex (n + 1)) := {w | parent w = v}

/-- Every box has at least one child. -/
theorem siblings_nonempty (v : Vertex n) : (siblings v).Nonempty :=
  ⟨central v, parent_central v⟩

private theorem mixed_siblings {v : Vertex n} {x y : Vertex (n + 1)}
    (hx : x ∈ siblings v) (hy : y ∈ siblings v) (z : Vertex (n + 1))
    (hz : Mixed x.val y.val z.val) : z ∈ siblings v := by
  change parent z = v
  apply Subtype.ext
  funext i
  change (z.val i + 1) / 3 = v.val i
  rcases hz i with hi | hi
  · rw [hi]
    exact congrFun (congrArg Subtype.val (show parent x = v from hx)) i
  · rw [hi]
    exact congrFun (congrArg Subtype.val (show parent y = v from hy)) i

/-- The graph of children of any one vertex is connected. -/
theorem siblings_linked (v : Vertex n) : (net (n + 1)).Linked (siblings v) := by
  intro P hp x hx y hy hpx
  obtain ⟨u, hu, hu₁, hu₂⟩ := shared_corner x
  obtain ⟨w, hw, hw₁, hw₂⟩ := shared_corner y
  rw [show parent x = v from hx] at hu₂
  rw [show parent y = v from hy] at hw₂
  have hv : central v ∈ siblings v := parent_central v
  have hpc := linked_corners hu hu₁ hu₂ (mixed_siblings hx hv) P hp hpx
  exact linked_corners hw hw₂ hw₁ (mixed_siblings hv hy) P hp hpc

private def nextVertex (u v : Grid) (c : Bool) : Grid :=
  fun i ↦ if c then if u i = v i then 3 * u i + 1 else 3 * u i + 2 else 3 * v i

private theorem next_incident {u v : Grid} (h : Incident n u v) (c : Bool) :
    Incident (n + 1) (child u (cornerDigit u v)) (nextVertex u v c) := by
  refine ⟨h.1.child _, ?_⟩
  cases c with
  | false => exact triple_corner h.2
  | true =>
    intro i
    rw [corner_value]
    by_cases he : u i = v i <;> simp [nextVertex, he]

private theorem scale_inward {u v : Grid} (h : Incident n u v) (c : Bool) :
    anchor (next_incident h c) c = anchor h c := by
  ext i
  rw [anchor_coord, anchor_coord, corner_value, pow_succ]
  rcases h.2 i with he | he
  · cases c <;> simp [nextVertex, inward, inset, he] <;> ring
  · cases c
    · have hs : 3 * u i + 2 ≠ 3 * (u i + 1) := by omega
      simp [nextVertex, inward, inset, he, hs]
      ring
    · simp [nextVertex, inward, inset, he]
      ring

/-- An anchor at one level is an anchor at the next level in a child of that box. -/
theorem inherit_anchor {v : Vertex n} {u : Grid} (h : Incident n u v.val) (c : Bool) :
    ∃ w ∈ siblings v, ∃ (a : Grid) (ha : Incident (n + 1) a w.val),
      anchor ha c = anchor h c := by
  let w : Vertex (n + 1) := ⟨_, _, next_incident h c⟩
  refine ⟨w, ?_, _, next_incident h c, scale_inward h c⟩
  have hm : anchor h c ∈ cell n (parent w) :=
    cell_parent w (by rw [← scale_inward h c]; exact anchor_box _ _)
  exact Subtype.ext (spoke_unique h c 0 (inset_range c).2 hm)

end TopologyByExample.MengerCells
