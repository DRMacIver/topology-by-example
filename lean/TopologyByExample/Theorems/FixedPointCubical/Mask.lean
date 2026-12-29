/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Differences
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Option

/-!
# Local signs in the eight octants

Zeros allow both signs. A surface passes through a direction precisely
when the compatible octants include both occupied and empty ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

/-- A choice between the two signs on each axis. -/
abbrev Bits := Axis → Bool

/-- Direction relative to a point, with no sign on a zero coordinate. -/
abbrev Dir := Axis → Option Bool

/-- A set of open octants. -/
abbrev Mask := Bits → Prop

/-- A direction is in the closure of one with more signs specified. -/
def Part (d e : Dir) : Prop := ∀ ⦃i t⦄, d i = some t → e i = some t

/-- All three signs fixed. -/
def full (b : Bits) : Dir := fun i ↦ some (b i)

/-- Fill unspecified signs with a given choice. -/
def fill (d : Dir) (p : Bits) : Bits := fun i ↦ (d i).getD (p i)

/-- The origin as a direction. -/
def center : Dir := fun _ ↦ none

/-- Opposite signs. -/
def neg (p : Bits) : Bits := fun i ↦ !(p i)

variable {d e u : Dir} {p b : Bits} {i j : Axis} {t : Bool}

@[refl] theorem Part.refl (d : Dir) : Part d d := fun _ _ he ↦ he

theorem Part.trans (h : Part d e) (h' : Part e u) : Part d u :=
  fun _ _ he ↦ h' (h he)

theorem Part.ext (h : Part d e) (h' : Part e d) : d = e := by
  ext i t
  exact ⟨fun ht ↦ h ht, fun ht ↦ h' ht⟩

theorem Part.at_full (h : Part d (full b)) (hi : d i = some t) : b i = t :=
  Option.some.inj (h hi)

theorem center_part (d : Dir) : Part center d := fun _ _ h ↦ by cases h

theorem part_fill (d : Dir) (p : Bits) : Part d (full (fill d p)) := by
  intro i t ht
  simp only [full, fill, ht, Option.getD_some]

theorem fill_none (p : Bits) (hi : d i = none) : fill d p i = p i := by
  simp only [fill, hi, Option.getD_none]

theorem fill_some (p : Bits) (hi : d i = some t) : fill d p i = t :=
  (part_fill d p).at_full hi

theorem fill_center (p : Bits) : fill center p = p := rfl

theorem fill_part (h : Part d (full p)) : fill d p = p := by
  ext i
  cases hi : d i with
  | none => exact fill_none _ hi
  | some t => exact (fill_some _ hi).trans (h.at_full hi).symm

theorem Part.replace (h : Part d (full p)) (hi : d i = none) (t : Bool) :
    Part d (full (update p i t)) := by
  intro j a hj
  have hn : j ≠ i := by rintro rfl; rw [hi] at hj; contradiction
  simp only [full, update_of_ne hn, h.at_full hj]

theorem Part.add (h : Part d (full p)) (i : Axis) :
    Part (update d i (some (p i))) (full p) := by
  intro j a hj
  by_cases hj' : j = i
  · subst j
    rwa [update_self] at hj
  rw [update_of_ne hj'] at hj
  exact h hj

@[simp] theorem neg_apply (p : Bits) (i : Axis) : neg p i = !(p i) := rfl

@[simp] theorem neg_neg (p : Bits) : neg (neg p) = p :=
  funext fun i ↦ Bool.not_not (p i)

theorem either_sign (t u : Bool) : t = u ∨ t = !u := by cases t <;> cases u <;> decide

end TopologyByExample.FixedPointIndex.Cubical
