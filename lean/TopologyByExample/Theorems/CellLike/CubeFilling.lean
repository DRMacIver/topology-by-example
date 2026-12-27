/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BandQuotient
public import TopologyByExample.Theorems.CellLike.SquareSweep
public import TopologyByExample.Theorems.CellLike.SquareGroup

/-!
# Four squares bounding a cube

The first and last faces perpendicular to the first axis
are constant. On the other four sides use based squares.
A filling gives a deformation between the two ways around
the boundary, by traversing the band between them.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X : Type*} [TopologicalSpace X] {p : X} {a b c d : I → I → X}

/-- A continuous filling of four specified based squares, the
two faces perpendicular to the first axis being constant. -/
structure CubeFilling (p : X) (a b c d : I → I → X) where
  /-- The value at coordinates s,x,y. -/
  val : I → I → I → X
  cont : Continuous (fun z : I × I × I ↦ val z.1 z.2.1 z.2.2)
  front : ∀ x y, val 0 x y = p
  back : ∀ x y, val 1 x y = p
  right : ∀ s y, val s 1 y = a s y
  left : ∀ s y, val s 0 y = b s y
  top : ∀ s x, val s x 1 = c s x
  bottom : ∀ s x, val s x 0 = d s x

namespace CubeFilling

open SquareBand HalfInterval

variable (w : CubeFilling p a b c d)

/-- Interpolation from the bottom and right to the left and top. -/
def along (r s t : I) := w.val s (band r t).1 (band r t).2

theorem along_start (s t : I) : w.along 0 s t = pasteT d a s t := by
  simp only [along, band, mix_zero, pasteT]
  split
  · rename_i h
    rw [late_left h, w.bottom]
  · rename_i h
    rw [early_right (le_of_not_ge h), w.right]

theorem along_finish (s t : I) : w.along 1 s t = pasteT b c s t := by
  simp only [along, band, mix_one, pasteT]
  split
  · rename_i h
    rw [late_left h, w.left]
  · rename_i h
    rw [early_right (le_of_not_ge h), w.top]

theorem along_cont : Continuous (fun z : I × I × I ↦ w.along z.1 z.2.1 z.2.2) :=
  w.cont.comp (show Continuous (fun z : I × I × I ↦ (z.2.1, band z.1 z.2.2)) by fun_prop)

theorem along_based (hb : BasedSquare p b) (ha : BasedSquare p a) (r : I) :
    BasedSquare p (w.along r) := by
  refine ⟨w.along_cont.comp (continuous_const.prodMk continuous_id),
    fun _ ↦ w.front _ _, fun _ ↦ w.back _ _, ?_, ?_⟩
  · intro s
    simp [along, band, w.left, hb.bottom]
  · intro s
    simp [along, band, w.right, ha.top]

include w in
theorem equation (ha : BasedSquare p a) (hb : BasedSquare p b)
    (hc : BasedSquare p c) (hd : BasedSquare p d) :
    squareClass p d + squareClass p a = squareClass p b + squareClass p c := by
  rw [← hd.add_second ha, ← hb.add_second hc]
  exact (show SquareSweep p (pasteT d a) (pasteT b c) from
    ⟨w.along, w.along_cont, w.along_start, w.along_finish, w.along_based hb ha⟩).eq

end CubeFilling

end TopologyByExample.CellLike
