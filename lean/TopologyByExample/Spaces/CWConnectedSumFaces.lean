/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumModel

/-!
# Where the cylinder meets the two lower skeleta

The cylinder is injectively parametrised away from its ends. Choose one
direction on its sphere that maps to the two south poles at the product
end. Its other endpoint determines a vertex on the projective line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum.Projective

open CWComplexes CWManifolds ComplexPlane

/-- The ends of a ruling on the cylinder. -/
def endA (u : Boundary 4) : A := ⟨ray a u 1, (ray_mem_iff a u 1).mpr rfl⟩

/-- The point in the two coordinate spheres where the ruling starts. -/
def endB (u : Boundary 4) : axes 1 3 := ⟨ray b u 1, (ray_mem_iff b u 1).mpr rfl⟩

/-- Time one gives the attaching map to the projective line. -/
theorem tube_one (u : Boundary 4) : tube (u, 1) = putA (endA u) := by
  apply Subtype.ext
  exact Prod.ext rfl ((ray_eq_center_iff b u _).mpr unitInterval.symm_one)

/-- Time zero gives the attaching map to the lower skeleton of the sphere product. -/
theorem tube_zero (u : Boundary 4) : tube (u, 0) = putB (endB u) := by
  apply Subtype.ext
  exact Prod.ext ((ray_eq_center_iff a u _).mpr rfl)
    (congrArg (ray b u) unitInterval.symm_zero)

/-- The open cylinder is parametrised without identifications. -/
theorem tube_inj {z w : Boundary 4 × I} (h₀ : z.2 ≠ 0) (h₁ : z.2 ≠ 1)
    (he : tube z = tube w) : z = w := by
  have h := ray_injective a (u := z.1) (v := w.1) (t := w.2) h₀ h₁
    (congrArg (fun x : M ↦ x.val.1) he)
  exact Prod.ext h.1 h.2

/-- The two lower skeleta and the open cylinder exhaust the space. -/
theorem pieces (x : M) :
    (∃ y, putA y = x) ∨ (∃ y, putB y = x) ∨ ∃ u t, t ≠ 0 ∧ t ≠ 1 ∧ tube (u, t) = x := by
  rcases x with ⟨⟨x, y⟩, (h | h) | ⟨⟨u, t⟩, he⟩⟩
  · exact Or.inl ⟨⟨x, h.1⟩, Subtype.ext (Prod.ext rfl (Eq.symm h.2))⟩
  · exact Or.inr (Or.inl ⟨⟨y, h.2⟩, Subtype.ext (Prod.ext (Eq.symm h.1) rfl)⟩)
  · by_cases h₀ : t = 0
    · subst t
      exact Or.inr (Or.inl ⟨endB u, (tube_zero u).symm.trans (Subtype.ext he)⟩)
    by_cases h₁ : t = 1
    · subst t
      exact Or.inl ⟨endA u, (tube_one u).symm.trans (Subtype.ext he)⟩
    exact Or.inr (Or.inr ⟨u, t, h₀, h₁, Subtype.ext he⟩)

/-- A corner of the product of the one-disk and three-disk. -/
def corner : Boundary 4 :=
  ⟨(splitDisk 1 3).symm (fun _ ↦ 1, fun _ ↦ 1), by
    rw [mem_sphere, split_dist 1 3, IsometryEquiv.apply_symm_apply]
    simp⟩

/-- Vertex of the projective line. -/
def p : A := endA corner

/-- The two south poles form the vertex of the product. -/
def q : axes 1 3 := ⟨(euclSphereSouthPole 1, euclSphereSouthPole 3), Or.inl rfl⟩

/-- The chosen direction gives the product vertex at time zero. -/
theorem corner_zero : tube (corner, 0) = putB q := by
  rw [tube_zero]
  apply congrArg putB
  apply Subtype.ext
  change productMap 1 3 ((1 : ℝ) • corner.val) = (euclSphereSouthPole 1, euclSphereSouthPole 3)
  rw [one_smul, productMap]
  have hc : splitDisk 1 3 corner.val = (fun _ ↦ 1, fun _ ↦ 1) :=
    (splitDisk 1 3).apply_symm_apply _
  rw [hc]
  exact Prod.ext (euclSphereCellMap_eq_southPole_of_mem_sphere (by simp))
    (euclSphereCellMap_eq_southPole_of_mem_sphere (by simp))

/-- The circle has the product vertex at its south pole. -/
theorem circle_south : circle (euclSphereSouthPole 1) = putB q := rfl

/-- The three-sphere has the same vertex at its south pole. -/
theorem three_south : three (euclSphereSouthPole 3) = putB q := rfl

end TopologyByExample.CWConnectedSum.Projective
