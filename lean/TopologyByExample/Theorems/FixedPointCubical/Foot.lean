/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Solid
public import TopologyByExample.Theorems.FixedPointCubical.Expansion
public import TopologyByExample.Theorems.FixedPointCubical.Quadrants

/-!
# Cubes incident to a grid vertex

The local octant of a cube at a vertex records which coordinates
of its lower corner agree with the vertex. Every octant occurs
whenever the vertex has room in the mesh.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

open Function

variable {α : Type*} {m : Mesh α} {x y z v w : α} {u : Site}
  {s : Steps α} {i j : Axis} {p b : Bits} {k : α → Prop} {q : α → Mask}

/-- Lower corner of the cube in a given octant. -/
def foot (v : Site) (b : Bits) : Site := fun i ↦ v i - if b i then 0 else 1

/-- The octant of the cube with lower corner u seen from vertex v. -/
def facing (u v : Site) : Bits := fun i ↦ decide (u i = v i)

@[simp] theorem facing_foot (u : Site) (b : Bits) : facing (foot u b) u = b := by
  ext i
  cases hi : b i <;> simp [facing, foot, hi]

@[simp] theorem facing_self (u : Site) : facing u u = plus := by
  ext i
  simp [facing, plus]

theorem corner.foot_eq (h : m.corner x v) :
    foot (m.pos v) (facing (m.pos x) (m.pos v)) = m.pos x := by
  ext i
  have := h.coord i
  simp only [foot, facing, decide_eq_true_eq]
  split <;> omega

theorem Room.foot (h : m.Room v) (b : Bits) :
    ∃ x, m.corner x v ∧ facing (m.pos x) (m.pos v) = b := by
  have ht : Near (m.pos v) (Mesh.foot (m.pos v) b) := by
    intro i
    simp only [Mesh.foot]
    split <;> omega
  obtain ⟨x, hx, he⟩ := h _ ht
  refine ⟨x, ⟨m.symm hx, fun i ↦ ?_⟩, by rw [he, facing_foot]⟩
  change m.pos x i ≤ m.pos v i
  rw [he, Mesh.foot]
  split <;> omega

theorem corner.update_rev (h : m.corner x v) (k : m.corner y v) (e : m.corner z v)
    (he : facing (m.pos z) (m.pos v) =
      update (facing (m.pos x) (m.pos v)) i (facing (m.pos y) (m.pos v) i)) :
    m.rev.pos z = update (m.rev.pos x) i (m.rev.pos y i) := by
  ext j
  have hz := e.foot_eq
  rw [he] at hz
  by_cases hj : j = i
  · subst j
    rw [update_self, rev_pos, rev_pos, ← hz, ← k.foot_eq]
    simp [Mesh.foot, facing_foot]
  rw [update_of_ne hj, rev_pos, rev_pos, ← hz, ← h.foot_eq]
  simp [Mesh.foot, hj]

theorem link.facing (h : m.link i x v) :
    Mesh.facing (m.pos x) (m.pos v) = update plus i false := by
  ext j
  rw [h.2, Mesh.facing, Pi.add_apply]
  by_cases hj : j = i
  · subst j
    simp
  simp [basis_other hj, hj, plus]

end TopologyByExample.FixedPointIndex.Cubical.Mesh
