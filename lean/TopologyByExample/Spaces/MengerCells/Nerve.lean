/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Spokes
public import TopologyByExample.Theorems.GraphInvolutions.Projections

/-!
# The nerve of a dual grid cover

Two different dual boxes meet exactly along the midpoint plane of an edge in some retained
cube. Spoke endpoints from the two disjoint frames give distinct points in each contact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve
open GraphInvolutions

/-- The graph of closed dual boxes at level `n`. -/
def net (n : ℕ) : Graph where
  V := Vertex n
  finite := inferInstance
  edge v w := (box n v.val ∩ box n w.val).Nonempty
  loop v := by
    obtain ⟨u, h⟩ := v.property
    exact ⟨_, anchor_box h false, anchor_box h false⟩
  flip := by
    rintro _ _ ⟨x, hx, hy⟩
    exact ⟨x, hy, hx⟩

variable {n : ℕ}

/-- The box at a vertex of the nerve. -/
def cell (n : ℕ) (v : Vertex n) := box n v.val

/-- The union of a cluster of boxes. -/
def cluster (n : ℕ) (s : Set (Vertex n)) := ⋃ v ∈ s, cell n v

/-- The cluster contains the cells it indexes. -/
theorem mem_cluster {s : Set (Vertex n)} {x : MengerCurve} :
    x ∈ cluster n s ↔ ∃ v ∈ s, x ∈ cell n v := by
  simp only [cluster, mem_iUnion, exists_prop]

/-- At most two vertices can carry any point of the curve. -/
theorem cell_order {v w z : Vertex n} {x : MengerCurve}
    (hv : x ∈ cell n v) (hw : x ∈ cell n w) (hz : x ∈ cell n z) (hne : v ≠ w) :
    z = v ∨ z = w :=
  (order_two hv hw hz (fun he ↦ hne (Subtype.ext he))).imp Subtype.ext Subtype.ext

/-- Touching boxes of different vertices have a common incident cube in which the
vertices differ in exactly one coordinate. -/
theorem edge_cube {v w : Vertex n} (he : (net n).edge v w) (hne : v ≠ w) :
    ∃ (u : Grid) (i : Fin 3), Incident n u v.val ∧ Incident n u w.val ∧ Along i v.val w.val := by
  obtain ⟨x, hx, hy⟩ := he
  have h : v.val ≠ w.val := fun h ↦ hne (Subtype.ext h)
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  obtain ⟨u, y, hu, hy', he'⟩ := cover n x.property
  exact ⟨u, i, ⟨hu, corner_of_mem hy' he' hx⟩, ⟨hu, corner_of_mem hy' he' hy⟩,
    adjacent_along hx hy hi hy⟩

/-- Any nonempty contact contains a point of each colour. -/
theorem contact_points {v w : Vertex n} (he : (net n).edge v w) (hne : v ≠ w) :
    (cell n v ∩ cell n w).Nontrivial := by
  obtain ⟨u, i, hv, hw, ha⟩ := edge_cube he hne
  refine ⟨_, corner_contact hv hw ha false, _, corner_contact hv hw ha true, fun heq ↦ ?_⟩
  exact disjoint_left.mp disjoint_frames (spoke_frame hv false i high)
    (heq.symm ▸ spoke_frame hv true i high)

/-- Connectedness of the fibre over a vertex is a combinatorial condition on the
fine grid. Within a retained primal cube one may change corners one axis at a time. -/
theorem linked_corners {s : Set (Vertex n)} {v w : Vertex n} {u : Grid}
    (hu : Valid n u) (hv : Corner u v.val) (hw : Corner u w.val)
    (hm : ∀ z : Vertex n, Mixed v.val w.val z.val → z ∈ s)
    (P : Vertex n → Prop)
    (step : ∀ a ∈ s, ∀ b ∈ s, (net n).edge a b → P a → P b) (hp : P v) : P w := by
  have hc (z : Grid) (hz : Mixed v.val w.val z) : Corner u z := by
    intro i
    rcases hz i with h | h
    · rw [h]; exact hv _
    · rw [h]; exact hw _
  let Q (a : Grid) := ∀ z : Vertex n, z.val = a → P z
  have hq : Q v.val := fun z he ↦ (show z = v from Subtype.ext he).symm ▸ hp
  suffices Q w.val from this w rfl
  refine mixed_propagation Q hq ?_
  intro a b ha hb i hi hpa z hzb
  subst b
  let y : Vertex n := ⟨a, u, hu, hc _ ha⟩
  apply step y (hm _ ha) z (hm _ hb) _ (hpa y rfl)
  exact ⟨_, corner_contact ⟨hu, hc _ ha⟩ ⟨hu, hc _ hb⟩ hi false⟩

end TopologyByExample.MengerCells
