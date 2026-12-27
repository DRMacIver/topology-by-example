/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinSigned
public import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Signed words over the old subgroup

A step uses one occurrence of the prospective generator, followed by an old motion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Every old motion either scales or varies on the hyperplane. -/
def Admissible (G : Subgroup Motion) : Prop := ∀ a ∈ G, Vertical a ∨ Varies a

/-- Lists in the order of traversal, with old motions after every variable step. -/
abbrev Steps (G : Subgroup Motion) := List (Bool × G)

variable {G : Subgroup Motion}

/-- The next step cannot cancel the preceding one. -/
def Compatible (b : Bool) (a : G) : Steps G → Prop
  | [] => True
  | (d, _) :: _ => b = d ∨ a.val ≠ 1

/-- No immediate cancellation. -/
def Reduced : Steps G → Prop
  | [] => True
  | (b, a) :: w => Compatible b a w ∧ Reduced w

/-- Traverse from the first letter on the left. -/
noncomputable def run (f : Motion) : Steps G → Motion
  | [] => 1
  | (b, a) :: w => run f w * (a.val * act b f)

/-- Include the initial old motion. -/
noncomputable def word (a : G) (w : Steps G) (f : Motion) : Motion := run f w * a.val

@[simp] theorem word_nil (a : G) (f : Motion) : word a [] f = a.val := by
  rw [word, run, one_mul]

theorem word_cons (a g : G) (w : Steps G) (b : Bool) (f : Motion) :
    word a ((b, g) :: w) f = word g w f * (act b f * a.val) := by
  simp [word, run, mul_assoc]

theorem continuous_word (a : G) (w : Steps G) : Continuous (word a w) := by
  induction w generalizing a with
  | nil =>
    rw [show word a [] = (fun _ : Motion ↦ a.val) from funext (word_nil a)]
    exact continuous_const
  | cons letter w ih =>
    obtain ⟨b, g⟩ := letter
    have e : word a ((b, g) :: w) = fun f ↦ word g w f * (act b f * a.val) :=
      funext (word_cons _ _ _ _)
    rw [e]
    exact (ih g).mul ((continuous_act b).mul continuous_const)

/-- Reduced representations at the given generator. -/
def Express (G : Subgroup Motion) (f y : Motion) : Prop :=
  ∃ (a : G) (w : Steps G), Reduced w ∧ word a w f = y

/-- The subgroup obtained by adjoining the new generator. -/
noncomputable def enlarged (G : Subgroup Motion) (f : Motion) : Subgroup Motion :=
  Subgroup.closure (insert f (G : Set Motion))

end TopologyByExample.VerticalBernstein
