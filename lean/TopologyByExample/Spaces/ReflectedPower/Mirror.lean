/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Labels
import Mathlib.Tactic.FinCases

/-!
# Extending the label action to reflections

Give each wall an involution fixing just one letter. On products
of successive walls this action gives the chosen new labels.
Consequently an odd word can have trivial label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Equiv.Perm

namespace TopologyByExample.TriangleGroups.Reflected

open Signature

/-- Reflection reversing both new labels. -/
def mirror : Perm (Fin 17) where
  toFun := ![4, 2, 1, 8, 0, 7, 6, 5, 3, 15, 14, 13, 16, 11, 10, 9, 12]
  invFun := ![4, 2, 1, 8, 0, 7, 6, 5, 3, 15, 14, 13, 16, 11, 10, 9, 12]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem mirror_even : mirror ∈ Letters.G := by
  have h : mirror = swap 0 4 * swap 1 2 * swap 3 8 * swap 5 7 *
      swap 9 15 * swap 10 14 * swap 11 13 * swap 12 16 := by
    apply Equiv.ext
    decide +kernel
  rw [mem_alternatingGroup, h]
  simp (disch := decide) only [map_mul, sign_swap]
  decide

/-- The three wall permutations of the second tiling. -/
def wall : Fin 3 → Perm (Fin 17) := ![mirror * secondLabel, firstLabel * mirror, mirror]

theorem wall_involutive (i) : wall i * wall i = 1 := by
  apply Equiv.ext
  revert i
  decide +kernel

theorem wall_unique (i j k) (h : wall i j = j) (g : wall i k = k) : j = k := by
  have fix : ∀ i j, wall i j = j → j = ![6, 14, 6] i := by decide +kernel
  exact (fix _ _ h).trans (fix _ _ g).symm

theorem walls_lift : second.matrix.IsLiftable wall := by
  apply liftable _ wall_involutive
  intro i
  fin_cases i <;> apply Equiv.ext <;> decide +kernel

/-- The extension of the new labels to the full reflection group. -/
def full := second.matrix.toCoxeterSystem.lift ⟨wall, walls_lift⟩

theorem full_wall (i) : full (second.s i) = wall i :=
  second.matrix.toCoxeterSystem.lift_apply_simple walls_lift i

theorem full_even (g : second.D) : full g.val = σ g := by
  suffices full.comp second.D.subtype = σ from DFunLike.congr_fun this g
  apply second.hom_ext
  · change full (second.s 1 * second.s 2) = _
    rw [map_mul, full_wall, full_wall, first_label]
    apply Equiv.ext
    decide +kernel
  · change full (second.s 2 * second.s 0) = _
    rw [map_mul, full_wall, full_wall, second_label]
    apply Equiv.ext
    decide +kernel

theorem odd_word : ∃ u : second.W, full u = 1 ∧ second.parity u = -1 := by
  obtain ⟨g, hg⟩ := show mirror ∈ σ.range by rw [range_label]; exact mirror_even
  refine ⟨g.val * second.s 2, ?_, ?_⟩
  · rw [map_mul, full_even, hg, full_wall]
    exact wall_involutive 2
  rw [map_mul, show second.parity g.val = 1 from g.property, parity_s, one_mul]

end TopologyByExample.TriangleGroups.Reflected
