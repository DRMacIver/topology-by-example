/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.HalfInterval
public import TopologyByExample.Theorems.CellLike.BasedSquare

/-!
# Pasting squares

Concatenate along either coordinate, with each square allotted
half of the parameter interval.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open HalfInterval

variable {X : Type*} [TopologicalSpace X] {p : X} {u v : I → I → X}

/-- Continuity of a parametrized square. -/
abbrev SquareCont (u : I → I → X) : Prop := Continuous (fun x : I × I ↦ u x.1 x.2)

/-- Concatenate in the first coordinate. -/
def pasteS {X : Type*} (u v : I → I → X) (s t : I) : X :=
  if (s : ℝ) ≤ 1 / 2 then u (early s) t else v (late s) t

/-- Concatenate in the second coordinate. -/
def pasteT {X : Type*} (u v : I → I → X) (s t : I) : X :=
  if (t : ℝ) ≤ 1 / 2 then u s (early t) else v s (late t)

section
omit [TopologicalSpace X]

theorem pasteS_left (t : I) : pasteS u v 0 t = u 0 t := by
  simp [pasteS]

theorem pasteS_right (t : I) : pasteS u v 1 t = v 1 t := by
  norm_num [pasteS]

theorem pasteT_bottom (s : I) : pasteT u v s 0 = u s 0 := pasteS_left (u := fun t _ ↦ u s t)
  (v := fun t _ ↦ v s t) 0

theorem pasteT_top (s : I) : pasteT u v s 1 = v s 1 := pasteS_right (u := fun t _ ↦ u s t)
  (v := fun t _ ↦ v s t) 0

end

theorem SquareCont.apply {Y : Type*} [TopologicalSpace Y] {s t : Y → I}
    (hu : SquareCont u) (hs : Continuous s) (ht : Continuous t) :
    Continuous (fun y ↦ u (s y) (t y)) := hu.comp (hs.prodMk ht)

theorem continuous_pasteS (hu : SquareCont u) (hv : SquareCont v)
    (h : ∀ t, u 1 t = v 0 t) : SquareCont (pasteS u v) := by
  refine Continuous.if_le
    (SquareCont.apply hu (continuous_early.comp continuous_fst) continuous_snd)
    (SquareCont.apply hv (continuous_late.comp continuous_fst) continuous_snd)
    (continuous_subtypeVal.comp continuous_fst) continuous_const ?_
  rintro ⟨s, t⟩ he
  change (s : ℝ) = 1 / 2 at he
  change u (early s) t = v (late s) t
  rw [early_right he.ge, late_left he.le, h]

theorem continuous_pasteT (hu : SquareCont u) (hv : SquareCont v)
    (h : ∀ s, u s 1 = v s 0) : SquareCont (pasteT u v) := by
  exact Continuous.comp (continuous_pasteS (u := fun t s ↦ u s t) (v := fun t s ↦ v s t)
    (hu.comp continuous_swap) (hv.comp continuous_swap) h) continuous_swap

namespace BasedSquare

theorem paste_first (hu : BasedSquare p u) (hv : BasedSquare p v) :
    BasedSquare p (pasteS u v) := by
  refine ⟨continuous_pasteS hu.cont hv.cont (fun t ↦ (hu.right t).trans (hv.left t).symm),
    fun t ↦ (pasteS_left _).trans (hu.left t), fun t ↦ (pasteS_right _).trans (hv.right t),
    ?_, ?_⟩
  · intro s
    simp [pasteS, hu.bottom, hv.bottom]
  · intro s
    simp [pasteS, hu.top, hv.top]

theorem swap (hu : BasedSquare p u) : BasedSquare p (fun s t ↦ u t s) :=
  ⟨hu.cont.comp continuous_swap, hu.bottom, hu.top, hu.left, hu.right⟩

theorem paste_second (hu : BasedSquare p u) (hv : BasedSquare p v) :
    BasedSquare p (pasteT u v) := (hu.swap.paste_first hv.swap).swap

theorem reverse_first (hu : BasedSquare p u) : BasedSquare p (fun s t ↦ u (σ s) t) :=
  ⟨hu.apply_continuous (by fun_prop) continuous_snd, fun t ↦ by simp [hu.right],
    fun t ↦ by simp [hu.left], fun _ ↦ hu.bottom _, fun _ ↦ hu.top _⟩

end BasedSquare

end TopologyByExample.CellLike
