/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKleinCover
public import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Equiv.Opposite
import Mathlib.Analysis.Convex.Contractible

/-!
# The fundamental group and first homology of the Klein bottle

The horizontal translation is conjugate to its inverse. Its class in the
abelianization has order two, as the parity of horizontal translation gives
a homomorphism to the cyclic group of order two detecting this class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWKleinBottle

open CWComplexes

/-- Inverting the monodromy action identifies the fundamental group with the
deck group, using the origin as the chosen lift. -/
def fundamentalGroupEquiv : FundamentalGroup CWKleinBottle (q 0) ≃* Deck :=
  (cover.fundamentalGroupEquiv (⟨0, rfl⟩ : ↥(q ⁻¹' {q 0}))).trans (MulEquiv.inv' Deck).symm

theorem aspherical : AsphericalSpace CWKleinBottle := by
  have := contractible_aspherical (X := ℝ × ℝ)
  exact isCoveringMap_aspherical_of_aspherical cover.isCoveringMap cover.surjective

theorem infinite_pi : ¬FiniteFundamentalGroupSpace CWKleinBottle := by
  intro h
  have := h.out (q 0)
  have : Finite Deck := Finite.of_equiv _ fundamentalGroupEquiv.toEquiv
  have : Finite ℤ := Finite.of_surjective Deck.y fun n ↦ ⟨⟨0, n⟩, rfl⟩
  exact not_finite ℤ

private def a : Deck := ⟨1,0⟩
private def b : Deck := ⟨0,1⟩

theorem nonabelian : ¬AbelianFundamentalGroupSpace CWKleinBottle := by
  intro h
  have he := congrArg fundamentalGroupEquiv
    (h.out _ (fundamentalGroupEquiv.symm a) (fundamentalGroupEquiv.symm b))
  rw [map_mul, map_mul, MulEquiv.apply_symm_apply, MulEquiv.apply_symm_apply] at he
  have hx := congrArg Deck.x he
  norm_num [a, b] at hx

private def parity : Deck →* Multiplicative (ZMod 2) where
  toFun g := Multiplicative.ofAdd (g.x : ZMod 2)
  map_one' := by
    change Multiplicative.ofAdd (((1 : Deck).x : ℤ) : ZMod 2) = Multiplicative.ofAdd 0
    simp
  map_mul' g h := by
    have hs : (σ g.y : ZMod 2) = 1 := by
      rcases σ_cases g.y with he | he <;> rw [he] <;> decide
    change Multiplicative.ofAdd (((g*h).x : ℤ) : ZMod 2) =
      Multiplicative.ofAdd ((g.x : ZMod 2) + h.x)
    simp [hs]

private theorem translation_square {A : Type*} [CommGroup A] (f : Deck →* A) :
    f a ^ 2 = 1 := by
  have he : b * a = a⁻¹ * b := by ext <;> norm_num [a, b]
  have hh := congrArg f he
  rw [map_mul, map_mul, map_inv, mul_comm (f b), mul_left_inj] at hh
  rw [sq]
  exact (congrArg (fun x ↦ x * f a) hh).trans (inv_mul_cancel _)

/-- First integral homology contains a nonzero element killed by two. -/
theorem first_homology_torsion : ∃ x : SingularHomology ℤ CWKleinBottle 1, x ≠ 0 ∧ 2 • x = 0 := by
  let e := fundamentalGroupEquiv
  let f := Group.Abelianization.of.comp e.symm.toMonoidHom
  let h := hurewiczH1 (q 0)
  have hn : f a ≠ 1 := by
    let p := parity.comp e.toMonoidHom
    intro he
    have hx := congrArg (Group.Abelianization.lift p) he
    change Group.Abelianization.lift p (Group.Abelianization.of (e.symm a)) = _ at hx
    rw [Group.Abelianization.lift_apply_of, map_one] at hx
    change parity (e (e.symm a)) = 1 at hx
    rw [MulEquiv.apply_symm_apply] at hx
    have hy : ((1 : ℤ) : ZMod 2) = 0 := congrArg Multiplicative.toAdd hx
    simp at hy
  have hne : h (f a) ≠ 1 := fun he ↦ hn (h.injective (he.trans h.map_one.symm))
  refine ⟨(h (f a)).toAdd, fun he ↦ hne (congrArg Multiplicative.ofAdd he), ?_⟩
  have hp := congrArg h (translation_square f)
  rw [map_pow, map_one] at hp
  exact congrArg Multiplicative.toAdd hp

theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace CWKleinBottle := by
  obtain ⟨x, hx, h⟩ := first_homology_torsion
  exact fun ht ↦ hx (ht.out 1 x 2 (by decide) h)

end TopologyByExample.CWKleinBottle
