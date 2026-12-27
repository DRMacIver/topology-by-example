/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Action

/-!
# A semidirect product of complete Boolean groups

Use the product uniformity and twist the group multiplication by the
isometric action on vertical bits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- The semidirect product with the product uniformity. -/
def G (B : Base) : Type := EventGroup B.extend × Controls B

namespace G

variable {B : Base}

instance : UniformSpace (G B) := inferInstanceAs (UniformSpace (EventGroup B.extend × Controls B))
instance : T2Space (G B) := inferInstanceAs (T2Space (EventGroup B.extend × Controls B))

/-- The event coordinate. -/
def left (x : G B) : EventGroup B.extend := (show EventGroup B.extend × Controls B from x).1

/-- The control coordinate. -/
def right (x : G B) : Controls B := (show EventGroup B.extend × Controls B from x).2

/-- Pair the two coordinates. -/
def pair (x : EventGroup B.extend) (b : Controls B) : G B := (x, b)

@[ext]
theorem ext {x y : G B} (hl : x.left = y.left) (hr : x.right = y.right) :
    x = y := Prod.ext hl hr

instance : Group (G B) where
  one := pair 0 0
  mul x y := pair (x.left + act x.right y.left) (x.right + y.right)
  inv x := pair (act x.right x.left) x.right
  one_mul x := by
    apply ext
    · change 0 + act (0 : Controls B) x.left = x.left
      rw [zero_act, zero_add]
    · exact zero_add _
  mul_one x := by
    apply ext
    · change x.left + act x.right 0 = x.left
      rw [act_zero, add_zero]
    · exact add_zero _
  mul_assoc x y z := by
    apply ext
    · change x.left + act x.right y.left + act (x.right + y.right) z.left =
        x.left + act x.right (y.left + act y.right z.left)
      rw [act_add, act_sum, add_assoc]
    · exact add_assoc _ _ _
  inv_mul_cancel x := by
    apply ext
    · change act x.right x.left + act x.right x.left = 0
      simpa only [EventGroup.neg_eq] using neg_add_cancel (act x.right x.left)
    · exact (show x.right + x.right = 0 from by
        simpa only [controls_neg] using neg_add_cancel x.right)

theorem left_mul (x y : G B) : (x * y).left = x.left + act x.right y.left := rfl

theorem right_mul (x y : G B) : (x * y).right = x.right + y.right := rfl

theorem left_inv (x : G B) : (x⁻¹).left = act x.right x.left := rfl

theorem right_inv (x : G B) : (x⁻¹).right = x.right := rfl

theorem left_one : (1 : G B).left = 0 := rfl

theorem right_one : (1 : G B).right = 0 := rfl

end G
end
end TopologyByExample.InjectiveGroup
