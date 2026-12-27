/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinChoices
public import TopologyByExample.Spaces.IncidentTwinCoincidence

/-!
# Rectangles over common endpoints

Take products of incident tails at the two labels of one anchor
code. A new vertex can occur only in rectangles over one of the
two ends of its edge.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TwinPatches Space

variable (G : Graph) (n : G.base.extra → ℕ)

/-- Opposite label pairs whose incident tails have the same centre. -/
def rectangles : Set (G.Space × G.Space) :=
  {p | ∃ a i j, i ≠ j ∧ p.1 ∈ G.tail a i (n a) ∧ p.2 ∈ G.tail a j (n a)}

theorem rectangle_swap {x y : G.Space} :
    (x, y) ∈ G.rectangles n ↔ (y, x) ∈ G.rectangles n := by
  constructor <;> rintro ⟨a, i, j, h, h₁, h₂⟩ <;> exact ⟨a, j, i, h.symm, h₂, h₁⟩

theorem rectangle_open : IsOpen (G.rectangles n) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨a, i, j, h, hx, hy⟩
  exact mem_of_superset (((G.tail_open a i (n a)).prod
    (G.tail_open a j (n a))).mem_nhds (show p ∈ _ from ⟨hx, hy⟩))
    fun _ e ↦ ⟨a, i, j, h, e.1, e.2⟩

theorem rectangle_miss (x : G.Space) : (x, x) ∉ G.rectangles n := by
  rintro ⟨a, i, j, h, hi, hj⟩
  cases x with
  | old x => exact h (G.anchor_injective ((G.old_tail.mp hi).symm.trans (G.old_tail.mp hj))).2
  | node e k => exact h ((G.node_tail.mp hi).2.2.symm.trans (G.node_tail.mp hj).2.2)

theorem rectangles_of_eq {x y : G.Space} (he : G.key x = G.key y) (hne : x ≠ y) :
    (x, y) ∈ G.rectangles n := by
  obtain ⟨a, i, j, rfl, rfl, h⟩ := G.anchors_of_eq he hne
  exact ⟨a, i, j, h, G.old_tail.mpr rfl, G.old_tail.mpr rfl⟩

theorem node_section (e : G.Edge) (i : Bool) :
    IsClosed {y : G.Space | (node e i, y) ∈ G.rectangles n} := by
  let S := {a : G.base.extra | G.Incident e a ∧ n a ≤ G.level e}
  have hs : S.Finite := ((finite_singleton e.val.2).insert e.val.1).subset fun _ h ↦ h.1
  have he : {y : G.Space | (node e i, y) ∈ G.rectangles n} =
      ⋃ a ∈ S, G.tail a (!i) (n a) := by
    ext y
    constructor
    · rintro ⟨a, j, k, h, hx, hy⟩
      obtain ⟨ha, hl, rfl⟩ := G.node_tail.mp hx
      obtain rfl : k = !i := by cases i <;> cases k <;> simp_all
      exact mem_iUnion₂.mpr ⟨a, ⟨ha, hl⟩, hy⟩
    intro h
    obtain ⟨a, ha, hy⟩ := mem_iUnion₂.mp h
    exact ⟨a, i, !i, by cases i <;> decide, G.node_tail.mpr ⟨ha.1, ha.2, rfl⟩, hy⟩
  rw [he]
  exact hs.isClosed_biUnion fun _ _ ↦ G.tail_closed _ _ _

end TopologyByExample.IncidentTwins.Graph
