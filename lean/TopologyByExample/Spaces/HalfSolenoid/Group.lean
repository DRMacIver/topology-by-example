/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Angle
public import TopologyByExample.Spaces.IndecomposableExamples

/-!
# Turns and coordinate projections in the dyadic solenoid

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

open SequentialInverseLimit

/-- The base solenoid. -/
abbrev S := DyadicSolenoid.Space

/-- Its coordinate characters. -/
abbrev charAt (n : ℕ) : C(S, Circle) :=
  projection (X := fun _ ↦ Circle) (fun _ ↦ DyadicSolenoid.square) n

theorem char_onto (n) : Surjective (charAt n) := DyadicSolenoid.surjective_projection n

theorem char_mul (n) (s t : S) : charAt n (s * t) = charAt n s * charAt n t := rfl

theorem char_div (n) (s t : S) : charAt n (s / t) = charAt n s / charAt n t := rfl

theorem char_pow (s : S) (k n : ℕ) :
    charAt (k + n) s ^ (2 ^ n) = charAt k s := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', ← Nat.add_assoc, pow_mul,
      show charAt (k + n + 1) s ^ 2 = charAt (k + n) s from s.property _, ih]

/-- Translation along the path component of the identity by a given number of turns. -/
def turn (r : ℝ) : S :=
  ⟨fun n ↦ angle (r / 2 ^ n), fun n ↦ by
    change angle (r / 2 ^ (n + 1)) ^ 2 = angle (r / 2 ^ n)
    rw [angle_pow, Nat.cast_ofNat, pow_succ]
    congr 1
    ring⟩

@[fun_prop]
theorem continuous_turn : Continuous turn :=
  (continuous_pi fun n ↦ continuous_angle.comp
    (continuous_id.div_const ((2 : ℝ) ^ n))).subtype_mk _

theorem char_turn (n) (r : ℝ) : charAt n (turn r) = angle (r / 2 ^ n) := rfl

@[simp]
theorem turn_zero : turn 0 = 1 := by
  apply Subtype.ext
  funext n
  change angle (0 / 2 ^ n) = 1
  simp

@[simp]
theorem char_zero_turn (r) : charAt 0 (turn r) = angle r := by simp [char_turn]

theorem turn_neg (r) : turn (-r) = (turn r)⁻¹ := by
  apply Subtype.ext
  funext n
  change angle (-r / 2 ^ n) = (angle (r / 2 ^ n))⁻¹
  rw [neg_div, ← zero_sub, angle_sub, angle_zero, one_div]

theorem char_zero_inj {K : Set S} (hp : IsPreconnected K) (hm : 1 ∉ charAt 0 '' K) :
    InjOn (charAt 0) K := by
  apply injOn_projection_of_injOn_bonding (X := fun _ ↦ Circle)
    (fun _ ↦ DyadicSolenoid.square)
  intro m hm'
  apply DyadicSolenoid.injOn_square_of_image_ne_univ
    (hp.image _ (charAt (m + 1)).continuous.continuousOn)
  intro h
  apply DyadicSolenoid.projection_ne_univ_of_le hm' (K := K)
    (fun he ↦ hm (he.symm ▸ mem_univ _))
  exact (bonding_image_projection (X := fun _ ↦ Circle)
    (fun _ ↦ DyadicSolenoid.square) K m).symm.trans h

end TopologyByExample.HalfSolenoid
