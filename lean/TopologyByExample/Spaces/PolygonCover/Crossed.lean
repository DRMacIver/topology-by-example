/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Encoding

/-!
# Sign characters and crossed integers

The group acts on the integers by a sign. The parity of a crossed
homomorphism for this action is an ordinary binary character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The sign attached to an element of the field with two elements. -/
def sign (s : F) : ℤ := 1 - 2 * (s.val : ℤ)

theorem sign_zero : sign 0 = 1 := by decide

theorem sign_neg : sign 1 = -1 := by decide

theorem sign_add (s t : F) : sign (s + t) = sign s * sign t := by
  revert s t
  decide +kernel

theorem sign_sq (s : F) : sign s * sign s = 1 := by rw [← sign_add, add_same, sign_zero]

theorem sign_cast (s : F) : (sign s : F) = 1 := by
  revert s
  decide +kernel

variable {H : Type*} [Group H]

/-- A binary character. -/
def Character (s : H → F) : Prop := ∀ g h, s (g * h) = s g + s h

/-- A crossed homomorphism into the integers with sign action. -/
structure Crossed (s : H → F) where
  /-- Its integral value. -/
  val : H → ℤ
  /-- Twisted additivity under multiplication. -/
  mul : ∀ g h, val (g * h) = val g + sign (s g) * val h

namespace Character

variable {s t : H → F}

theorem one (h : Character s) : s 1 = 0 := by
  have he := h 1 1
  rw [one_mul, add_same] at he
  exact he

theorem add (h : Character s) (k : Character t) : Character (s + t) := by
  intro g g'
  simp only [Pi.add_apply, h g g', k g g', add_add_add_comm]

theorem comp (hs : Character s) (f : H →* H) : Character (s ∘ f) :=
  fun x y ↦ by rw [Function.comp_apply, map_mul, hs]; rfl

end Character

namespace Crossed

variable {s : H → F} (t : Crossed s)

/-- Reduction of a crossed integer modulo two. -/
def parity : H → F := fun g ↦ t.val g

theorem character : Character t.parity := by
  intro g h
  simp only [parity, t.mul, Int.cast_add, Int.cast_mul, sign_cast, one_mul]

/-- Pullback by a group endomorphism. -/
def comp (f : H →* H) : Crossed (s ∘ f) where
  val g := t.val (f g)
  mul g h := by rw [map_mul, t.mul]; rfl

theorem comp_parity (f : H →* H) : (t.comp f).parity = t.parity ∘ f := rfl

theorem one (hs : Character s) : t.val 1 = 0 := by
  have h := t.mul 1 1
  rw [one_mul, hs.one, sign_zero, one_mul] at h
  omega

end Crossed

end TopologyByExample.PolygonCover
