/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BasedSquare

/-!
# Recognizing equal square classes

An equality in the second homotopy group is equivalent to a
continuous interpolation between based squares which keeps
all four sides fixed.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X : Type*} [TopologicalSpace X] {p : X} {u v : I → I → X}

/-- Interpolation through based squares. -/
structure SquareSweep (p : X) (u v : I → I → X) where
  /-- Time first, then the coordinates of the square. -/
  val : I → I → I → X
  cont : Continuous (fun z : I × I × I ↦ val z.1 z.2.1 z.2.2)
  start : ∀ s t, val 0 s t = u s t
  finish : ∀ s t, val 1 s t = v s t
  based : ∀ r, BasedSquare p (val r)

namespace SquareSweep

variable (w : SquareSweep p u v)

include w in
theorem first : BasedSquare p u := by
  have h : w.val 0 = u := funext fun s ↦ funext (w.start s)
  exact h ▸ w.based 0

include w in
theorem last : BasedSquare p v := by
  have h : w.val 1 = v := funext fun s ↦ funext (w.finish s)
  exact h ▸ w.based 1

include w in
theorem eq : squareClass p u = squareClass p v := by
  apply (w.first.eq_iff w.last).mpr
  refine ⟨⟨⟨⟨fun z ↦ w.val z.1 (z.2 false) (z.2 true), ?_⟩,
    fun _ ↦ w.start _ _, fun _ ↦ w.finish _ _⟩, ?_⟩⟩
  · exact w.cont.comp (show Continuous (fun z : I × (Bool → I) ↦
      (z.1, z.2 false, z.2 true)) by fun_prop)
  · intro r x hx
    exact ((w.based r).boundary_cube x hx).trans (w.first.boundary_cube x hx).symm

/-- The two coordinates of the indexing cube. -/
def coords (s t : I) : Bool → I
  | false => s
  | true => t

theorem coords_cont : Continuous (fun z : I × I ↦ coords z.1 z.2) := by
  apply continuous_pi
  rintro (_ | _)
  · exact continuous_fst
  · exact continuous_snd

theorem exists_of_eq (h : BasedSquare p u) (k : BasedSquare p v)
    (e : squareClass p u = squareClass p v) : Nonempty (SquareSweep p u v) := by
  obtain ⟨F⟩ := (h.eq_iff k).mp e
  refine ⟨⟨fun r s t ↦ F (r, coords s t), F.continuous.comp
    (continuous_fst.prodMk (coords_cont.comp continuous_snd)), fun _ _ ↦ F.apply_zero _,
    fun _ _ ↦ F.apply_one _, ?_⟩⟩
  intro r
  have he (s t : I) (he : coords s t ∈ Cube.boundary Bool) : F (r, coords s t) = p :=
    (F.eq_fst r he).trans (h.boundary_cube _ he)
  exact ⟨F.continuous.comp (continuous_const.prodMk coords_cont),
    fun t ↦ he 0 t ⟨false, Or.inl rfl⟩, fun t ↦ he 1 t ⟨false, Or.inr rfl⟩,
    fun s ↦ he s 0 ⟨true, Or.inl rfl⟩, fun s ↦ he s 1 ⟨true, Or.inr rfl⟩⟩

end SquareSweep

end TopologyByExample.CellLike
