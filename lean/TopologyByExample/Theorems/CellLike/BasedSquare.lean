/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.HomotopyGroup

/-!
# The class of a square with constant boundary

Use the two-element type to index the coordinates in the
second homotopy group. A total class function lets us assign
values to arbitrary triples, using only the based ones in
calculations.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X : Type*} [TopologicalSpace X] {p : X} {u v : I → I → X}

/-- A square whose four sides are fixed at a point. -/
structure BasedSquare (p : X) (u : I → I → X) : Prop where
  cont : Continuous (fun x : I × I ↦ u x.1 x.2)
  left : ∀ t, u 0 t = p
  right : ∀ t, u 1 t = p
  bottom : ∀ s, u s 0 = p
  top : ∀ s, u s 1 = p

/-- The additive second homotopy group. -/
abbrev SquareClass (p : X) := Additive (HomotopyGroup Bool X p)

namespace BasedSquare

theorem boundary (h : BasedSquare p u) {s t : I}
    (e : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) : u s t = p := by
  rcases e with rfl | rfl | rfl | rfl
  · exact h.left _
  · exact h.right _
  · exact h.bottom _
  · exact h.top _

theorem boundary_cube (h : BasedSquare p u) (x : Bool → I) (hx : x ∈ Cube.boundary Bool) :
    u (x false) (x true) = p := by
  rcases hx with ⟨b, hb⟩
  apply h.boundary
  cases b <;> aesop

theorem apply_continuous (h : BasedSquare p u) {Y : Type*} [TopologicalSpace Y]
    {s t : Y → I} (hs : Continuous s) (ht : Continuous t) :
    Continuous (fun x ↦ u (s x) (t x)) := h.cont.comp (hs.prodMk ht)

/-- Convert to a generalized loop with two coordinates. -/
def loop (h : BasedSquare p u) : GenLoop Bool X p :=
  ⟨⟨fun x ↦ u (x false) (x true), h.apply_continuous (continuous_apply _) (continuous_apply _)⟩,
    h.boundary_cube⟩

theorem const (p : X) : BasedSquare p (fun _ _ ↦ p) :=
  ⟨continuous_const, fun _ ↦ rfl, fun _ ↦ rfl, fun _ ↦ rfl, fun _ ↦ rfl⟩

end BasedSquare

open Classical in
/-- The class of a based square, with default zero for inputs
that fail the continuity or boundary requirements. -/
def squareClass (p : X) (u : I → I → X) : SquareClass p :=
  if h : BasedSquare p u then Additive.ofMul (⟦h.loop⟧ : HomotopyGroup Bool X p) else 0

namespace BasedSquare

theorem class_eq (h : BasedSquare p u) :
    squareClass p u = Additive.ofMul (⟦h.loop⟧ : HomotopyGroup Bool X p) := by
  unfold squareClass
  split
  · rfl
  · contradiction

theorem class_const (p : X) : squareClass p (fun _ _ ↦ p) = 0 := by
  rw [(const p).class_eq]
  rfl

theorem eq_iff (h : BasedSquare p u) (k : BasedSquare p v) :
    squareClass p u = squareClass p v ↔ GenLoop.Homotopic h.loop k.loop := by
  rw [h.class_eq, k.class_eq]
  exact ⟨fun e ↦ Quotient.exact (congrArg Additive.toMul e),
    fun e ↦ congrArg Additive.ofMul (Quotient.sound e)⟩

end BasedSquare

end TopologyByExample.CellLike
