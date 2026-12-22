/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFan

/-!
# Symmetries of the cone and suspension

Homeomorphisms of the two factors descend provided the transformation
of heights respects the collapsed levels. Flipping all bits while
reversing heights acts freely on the suspension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

variable (J : Type) (s : Bool)

/-- One transformation of the cube and one of the heights preserving
the set of collapsed levels. -/
structure Change where
  /-- The map on the Cantor cube. -/
  bits : (J → Bool) ≃ₜ (J → Bool)
  /-- The map on the height interval. -/
  level : I ≃ₜ I
  compatible : ∀ t, width s (level t) = 0 ↔ width s t = 0

namespace Change

variable {J s} (a : Change J s)

/-- The inverse transformations again respect the collapsed levels. -/
def reverse : Change J s where
  bits := a.bits.symm
  level := a.level.symm
  compatible t := by rw [← a.compatible (a.level.symm t), Homeomorph.apply_symm_apply]

/-- Descend the product action to the image. -/
def move (x : Space J s) : Space J s :=
  let p := Classical.choose (surjective J s x)
  join J s (a.bits p.1, a.level p.2)

theorem move_join (b : J → Bool) (t : I) :
    a.move (join J s (b, t)) = join J s (a.bits b, a.level t) := by
  let p := Classical.choose (surjective J s (join J s (b, t)))
  have he : join J s p = join J s (b, t) :=
    Classical.choose_spec (surjective J s (join J s (b, t)))
  have ht : p.2 = t := congrArg (height J s) he
  change join J s (a.bits p.1, a.level p.2) = _
  rw [ht]
  by_cases hw : width s t = 0
  · exact collapse J s _ _ ((a.compatible t).mpr hw)
  have hb : p.1 = b := slice_injective J s hw
    ((congrArg (fun r ↦ join J s (p.1, r)) ht.symm).trans he)
  rw [hb]

theorem continuous_move : Continuous a.move := by
  rw [(quotient J s).continuous_iff]
  exact ((continuous_join J s).comp (a.bits.continuous.prodMap a.level.continuous)).congr
    fun p ↦ (a.move_join p.1 p.2).symm

theorem inverse : LeftInverse a.reverse.move a.move := by
  intro x
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
  rw [a.move_join, a.reverse.move_join]
  simp [reverse]

/-- The induced homeomorphism of the compact image. -/
def act : Space J s ≃ₜ Space J s where
  toFun := a.move
  invFun := a.reverse.move
  left_inv := a.inverse
  right_inv := a.reverse.inverse
  continuous_toFun := a.continuous_move
  continuous_invFun := a.reverse.continuous_move

theorem act_join (b : J → Bool) (t : I) :
    a.act (join J s (b, t)) = join J s (a.bits b, a.level t) := a.move_join b t

end Change

/-- Flip the bits selected by the binary function b. -/
def flips (b : J → Bool) : (J → Bool) ≃ₜ (J → Bool) :=
  Homeomorph.piCongrRight fun i ↦
    (swap false (b i)).toHomeomorphOfDiscrete

theorem flips_origin (b : J → Bool) : flips J b (fun _ ↦ false) = b := by
  funext i
  exact swap_apply_left false (b i)

/-- The fixed-point-free simultaneous reversal in the suspension. -/
def reversal : Change J true where
  bits := flips J (fun _ ↦ true)
  level := symmHomeomorph
  compatible t := by simp [width_zero, or_comm]

theorem free [Nonempty J] : ¬HomeomorphismFixedPointProperty (Space J true) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (reversal J).act
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J true x
  rw [Change.act_join] at hx
  have ht : σ t = t := congrArg (height J true) hx
  have hw : width true t ≠ 0 := by
    intro hw
    rcases (width_zero _ _).mp hw with rfl | ⟨-, rfl⟩ <;> simp at ht
  change join J true (flips J (fun _ ↦ true) b, σ t) = _ at hx
  rw [ht] at hx
  obtain ⟨i⟩ := ‹Nonempty J›
  have hb : swap false true (b i) = b i :=
    congrFun (slice_injective J true hw hx) i
  cases hi : b i <;> simp [hi] at hb

end TopologyByExample.CantorFan
