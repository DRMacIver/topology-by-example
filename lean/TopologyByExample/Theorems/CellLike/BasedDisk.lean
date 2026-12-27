/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleBoundary
public import TopologyByExample.Theorems.CellLike.SquareTranspose

/-!
# Classes of disks parametrized by triangles

Cone coordinates from vertex zero give the disk its positive
orientation. Coning from the last vertex and using its mass
as the first parameter gives the opposite orientation.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Geo

variable {X : Type*} [TopologicalSpace X] {p : X} {u : Geo 3 → X}

/-- A continuous map on a triangle with constant boundary. -/
structure BasedDisk (p : X) (u : Geo 3 → X) : Prop where
  cont : Continuous u
  boundary : ∀ x, Boundary x → u x = p

/-- The second homotopy class of the disk in cone coordinates. -/
def diskClass (p : X) (u : Geo 3 → X) : SquareClass p :=
  squareClass p (fun s t ↦ u (tri s t))

namespace BasedDisk

theorem face (h : BasedDisk p u) (i : Fin 3) (x : Geo 2) : u (Geo.face i x) = p :=
  h.boundary _ ⟨i, face_zero i x⟩

theorem triangle (h : BasedDisk p u) : BasedSquare p (fun s t ↦ u (tri s t)) :=
  ⟨h.cont.comp (by fun_prop), fun t ↦ by rw [tri_zero, h.face],
    fun t ↦ by rw [tri_one, h.face], fun s ↦ by rw [tri_bottom, h.face],
    fun s ↦ by rw [tri_top, h.face]⟩

theorem interpolation (h : BasedDisk p u) :
    Nonempty (SquareSweep p (fun s t ↦ u (alt s t)) (fun s t ↦ u (tri t s))) := by
  let H := fun r s t ↦ u (blend r (alt s t) (tri t s))
  have hc : Continuous (fun z : I × I × I ↦ H z.1 z.2.1 z.2.2) := by
    unfold H
    exact h.cont.comp (by fun_prop)
  have hb (r s t : I) (he : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) : H r s t = p :=
    h.boundary _ (blend_tri_alt _ _ _ he)
  refine ⟨⟨H, hc, fun s t ↦ by simp [H], fun s t ↦ by simp [H], ?_⟩⟩
  intro r
  exact ⟨hc.comp (continuous_const.prodMk continuous_id), fun t ↦ hb r 0 t (.inl rfl),
    fun t ↦ hb r 1 t (.inr (.inl rfl)), fun s ↦ hb r s 0 (.inr (.inr (.inl rfl))),
    fun s ↦ hb r s 1 (.inr (.inr (.inr rfl)))⟩

theorem alternate (h : BasedDisk p u) : BasedSquare p (fun s t ↦ u (alt s t)) :=
  h.interpolation.some.first

theorem alt_class (h : BasedDisk p u) :
    squareClass p (fun s t ↦ u (alt s t)) = -diskClass p u :=
  h.interpolation.some.eq.trans h.triangle.transpose

end BasedDisk

end TopologyByExample.CellLike
