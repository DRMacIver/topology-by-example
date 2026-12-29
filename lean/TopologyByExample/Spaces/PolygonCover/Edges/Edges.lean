/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Geometry
public import TopologyByExample.Spaces.PolygonCover.Crossed

/-!
# The coloured edges and the three four-edge circuits

Choose the four pivot directions as a frame. Transporting an edge to
the basepoint using that frame gives a group element. Only reversal,
the squares and triviality of the frame edges are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Elements attached to edges in the coloured cube system. -/
structure Edges (H : Type*) [Group H] where
  /-- The edge starting in the given corner and running in the given direction. -/
  step : Corner → V → H
  /-- Pivot edges disappear in the frame. -/
  frame : ∀ x i, i ∈ pivots → step x i = 1
  /-- Reverse an edge. -/
  reverse : ∀ x i, step x i * step (x + label i) i = 1
  /-- Two adjacent directions commute after shifting their starting corners. -/
  swap : ∀ x i j, graph i j →
    step x i * step (x + label i) j = step x j * step (x + label j) i

namespace Edges

variable {H : Type*} [Group H] (E : Edges H)

theorem shift {i j : V} (hi : graph i j) (hj : j ∈ pivots) (x : Corner) :
    E.step (x + label j) i = E.step x i := by
  have e := E.swap x i j hi
  rw [E.frame _ _ hj, E.frame _ _ hj, mul_one, one_mul] at e
  exact e.symm

/-- A circuit crossing a pivot direction between opposite edges. -/
def loop (x : Corner) (i j : V) : H := E.step x i * (E.step (x + label j) i)⁻¹

/-- The circuits used in the homology calculation. -/
def circuits : Fin 3 → H := ![E.loop 0 2 0, E.loop 0 7 5, E.loop 0 10 5]

theorem transport {i j k : V} (hi : graph i k) (hj : graph k j) (hp : j ∈ pivots)
    (x : Corner) :
    E.step x k * E.loop (x + label k) i j = E.loop x i j * E.step x k := by
  have h := E.swap (x + label j) i k hi
  rw [add_right_comm x (label j) (label i), E.shift hj hp, E.shift hj hp,
    add_right_comm x (label j) (label k)] at h
  rw [loop, loop, ← mul_assoc, ← E.swap x i k hi, mul_assoc, mul_assoc]
  apply congrArg (E.step x i * ·)
  rw [← mul_inv_eq_iff_eq_mul, mul_assoc] at h
  exact (inv_mul_eq_iff_eq_mul.mpr h.symm).symm

theorem across {i j k l : V} (hi : graph i k) (hj : graph k j) (hp : j ∈ pivots)
    (hl : graph i l) (hq : l ∈ pivots) (x : Corner) :
    Commute (E.loop x i j) (E.loop x k l) := by
  have h := E.transport hi hj hp (x + label l)
  have hm (z : Corner) : E.loop (z + label l) i j = E.loop z i j := by
    rw [loop, add_right_comm, E.shift hl hq, E.shift hl hq]
    rfl
  rw [add_right_comm x (label l) (label k), hm, hm] at h
  change E.loop x i j * (E.step x k * (E.step (x + label l) k)⁻¹) =
    E.step x k * (E.step (x + label l) k)⁻¹ * E.loop x i j
  rw [← mul_assoc, ← E.transport hi hj hp, mul_assoc, mul_assoc]
  apply congrArg (E.step x k * ·)
  symm
  rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, h, mul_assoc, mul_inv_cancel, mul_one]

theorem commute_one : Commute (E.circuits 0) (E.circuits 1) :=
  E.across (i := 2) (j := 0) (k := 7) (l := 5)
    (by decide) (by decide) (by decide) (by decide) (by decide) 0

theorem commute_two : Commute (E.circuits 0) (E.circuits 2) :=
  E.across (i := 2) (j := 0) (k := 10) (l := 5)
    (by decide) (by decide) (by decide) (by decide) (by decide) 0

/-- Record the character on the eight nonpivot edges at zero. -/
def row (s : H → F) : Row := fun i ↦ s (E.step 0 (direction i))

end Edges

end TopologyByExample.PolygonCover
