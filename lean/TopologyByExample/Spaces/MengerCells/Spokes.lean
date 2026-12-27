/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Frames

/-!
# Axis segments through dual-box anchors

Move a single coordinate inwards from an incident face to a halfway plane, keeping the
other two at their colour's anchor positions. Each segment stays inside its assigned box,
and only its halfway endpoint can lie on the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- The range of inward displacements along an axis. -/
abbrev Radius := Icc (0 : ℝ) (1 / 2)

/-- The endpoint on the incident primal face. -/
def low : Radius := ⟨0, by norm_num⟩

/-- The endpoint in the halfway plane. -/
def high : Radius := ⟨1 / 2, by norm_num⟩

/-- The radius of the anchor. -/
def offset (c : Bool) : Radius := ⟨inset c, (inset_range c).1, (inset_range c).2.le⟩

/-- The segment in the primal frame. -/
def spokeAt (u v : Grid) (c : Bool) (i : Fin 3) (r : Radius) : Ambient :=
  fun j ↦ inward (u j) (v j) (if j = i then r.val else inset c)

/-- The primal-frame segment lies in the Menger curve. -/
theorem spokeAt_mem (u v : Grid) (c : Bool) (i : Fin 3) (r : Radius) :
    spokeAt u v c i r ∈ carrier := by
  refine line_mem _ i ?_ ?_
  · have hr := r.property
    simp only [spokeAt, ite_true, inward, mem_Icc]
    split <;> constructor <;> linarith [hr.1, hr.2]
  · intro j hj
    simp only [spokeAt, ite_eq_right hj]
    exact inward_cantor _ _ _

variable {n : ℕ} {u v w : Grid}

/-- A spoke in a retained cube of the Menger curve. -/
def spoke (h : Incident n u v) (c : Bool) (i : Fin 3) (r : Radius) : MengerCurve :=
  ⟨_, h.1.place_mem (spokeAt_mem u v c i r)⟩

/-- The anchor in the given incident cube and colour. -/
def anchor (h : Incident n u v) (c : Bool) : MengerCurve := spoke h c 0 (offset c)

/-- The coordinates of each anchor. -/
theorem anchor_coord (h : Incident n u v) (c : Bool) (j : Fin 3) :
    (anchor h c).val j = (u j + inward (u j) (v j) (inset c)) / 3 ^ n := by
  simp [anchor, spoke, place, spokeAt, offset]

/-- Every spoke passes through the corresponding anchor. -/
theorem spoke_offset (h : Incident n u v) (c : Bool) (i : Fin 3) :
    spoke h c i (offset c) = anchor h c := by
  ext j
  rw [anchor_coord]
  simp [spoke, place, spokeAt, offset]

/-- Spokes depend continuously on the displacement. -/
theorem continuous_spoke (h : Incident n u v) (c : Bool) (i : Fin 3) :
    Continuous (spoke h c i) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro j
  change Continuous fun r : Radius ↦
    ((u j : ℝ) + inward (u j) (v j) (if j = i then r.val else inset c)) / 3 ^ n
  unfold inward
  by_cases h₁ : u j = v j <;> simp only [h₁, ↓reduceIte] <;>
    by_cases h₂ : j = i <;> simp only [h₂, ↓reduceIte] <;> fun_prop

/-- A spoke lies in its assigned frame. -/
theorem spoke_frame (h : Incident n u v) (c : Bool) (i : Fin 3) (r : Radius) :
    spoke h c i r ∈ frame c := by
  refine ⟨i, fun j hj ↦ ?_⟩
  simp only [spoke, place, spokeAt, ite_eq_right hj]
  exact inward_tint _ _ _ _

/-- The distance in each coordinate from the corresponding grid coordinate. -/
theorem spoke_dist (h : Incident n u v) (c : Bool) (i : Fin 3) (r : Radius) (j : Fin 3) :
    |(spoke h c i r).val j * 3 ^ n - v j| = if j = i then r.val else inset c := by
  change |place n u (spokeAt u v c i r) j * 3 ^ n - v j| = _
  rw [scale_place]
  apply inward_dist (h.2 j)
  split
  · exact r.property.1
  · exact (inset_range c).1

/-- Every spoke stays in its assigned dual box. -/
theorem spoke_box (h : Incident n u v) (c : Bool) (i : Fin 3) (r : Radius) :
    spoke h c i r ∈ box n v := by
  intro j
  rw [spoke_dist]
  split
  · exact r.property.2
  · exact (inset_range c).2.le

/-- The anchor belongs to the dual box. -/
theorem anchor_box (h : Incident n u v) (c : Bool) : anchor h c ∈ box n v :=
  spoke_box h c _ _

/-- Before its endpoint, the spoke misses all other boxes. -/
theorem spoke_unique (h : Incident n u v) (c : Bool) (i : Fin 3) {r : Radius}
    (hr : r.val < 1 / 2) (hw : spoke h c i r ∈ box n w) : w = v := by
  apply strict_unique hw
  intro j
  rw [spoke_dist]
  split
  · exact hr
  · exact (inset_range c).2

private theorem inward_zero {a b : ℕ} (h : b = a ∨ b = a + 1) :
    (a : ℝ) + inward a b 0 = b := by
  rcases h with rfl | rfl <;> simp [inward]

/-- Incident cubes agreeing off the moving axis give the same initial point at their
common face. -/
theorem spoke_face (h : Incident n u v) (h' : Incident n w v) (c : Bool)
    {i : Fin 3} (ha : Along i u w) : spoke h c i low = spoke h' c i low := by
  ext j
  by_cases hj : j = i
  · subst j
    simp only [spoke, place, spokeAt, low, ite_true, inward_zero (h.2 i), inward_zero (h'.2 i)]
  · simp only [spoke, place, spokeAt, ha j hj]

/-- Opposite ends of a primal edge give the same spoke endpoint in its halfway plane. -/
theorem spoke_midpoint (h : Incident n u v) (h' : Incident n u w) (c : Bool)
    {i : Fin 3} (ha : Along i v w) : spoke h c i high = spoke h' c i high := by
  ext j
  by_cases hj : j = i
  · subst j
    have half (a b : ℕ) : inward a b (1 / 2) = 1 / 2 := by
      unfold inward
      split <;> norm_num
    simp only [spoke, place, spokeAt, high, ite_true, half]
  · simp only [spoke, place, spokeAt, ha j hj]

/-- Corners differing on one axis of a retained cube give touching dual boxes. -/
theorem corner_contact (h : Incident n u v) (h' : Incident n u w) {i : Fin 3}
    (ha : Along i v w) (c : Bool) : spoke h c i high ∈ box n v ∩ box n w :=
  ⟨spoke_box h _ _ _, by rw [spoke_midpoint h h' c ha]; exact spoke_box h' _ _ _⟩

end TopologyByExample.MengerCells
