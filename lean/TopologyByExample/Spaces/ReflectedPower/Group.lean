/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Labels
public import TopologyByExample.Theorems.TriangleGroups.FixedLabels

/-!
# The fibre product with a reversible second label

Retain the first triangle group's quotient and use the reversible
one on the second side. This keeps both perfectness and the
obstruction to a simultaneous rotation about vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Reflected

open Signature Letters

/-- The new base group. -/
abbrev Deck := fibre first_realizes.hom σ

instance perfect : Group.IsPerfect Deck :=
  Letters.perfect range_first range_label (first.rot 0) first_realizes.left (first.rot_pow 0)

/-- First projection of the new fibre product. -/
abbrev left := fibre.left first_realizes.hom σ

/-- Second projection of the new fibre product. -/
abbrev right := fibre.right first_realizes.hom σ

theorem both : first_realizes.hom.range = σ.range := range_first.trans range_label.symm

theorem left_onto : Surjective left := fibre.left_surj both.le

theorem right_onto : Surjective right := fibre.right_surj both.ge

theorem agreement (g : Deck) : first_realizes.hom (left g) = σ (right g) :=
  fibre.agree g

/-- First component as a word in the reflection group. -/
def fstWord : Deck →* first.W := first.D.subtype.comp left

/-- Second component as a word in the reflection group. -/
def sndWord : Deck →* second.W := second.D.subtype.comp right

theorem fst_even (g) : first.parity (fstWord g) = 1 := (left g).property

theorem snd_even (g) : second.parity (sndWord g) = 1 := (right g).property

theorem no_vertex {g : Deck} {i j} (h : first.AtVertex (fstWord g) i)
    (k : second.AtVertex (sndWord g) j) : g = 1 := by
  have hl : first.AtVertex (left g).val i := h
  have hr : second.AtVertex (right g).val j := k
  have h₁ : first_realizes.hom (left g) = 1 := by
    apply eq_one_of_orders _ _ (Signature.disjoint i j)
    · rw [← map_pow, hl.pow, map_one]
    · rw [agreement, ← map_pow, hr.pow, map_one]
  exact fibre.ext (first_realizes.detect hl h₁)
    (realizes.detect hr ((agreement g).symm.trans h₁))

end TopologyByExample.TriangleGroups.Reflected
