/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Detected
public import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Two-torsion in the seventeen-sheeted cover

The detected element maps nontrivially to the abelianization. There
it agrees with its own inverse. The degree-one Hurewicz isomorphism
gives a nonzero element of order two in integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

theorem letterClass {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (x : X) (e : K ≃* FundamentalGroup X x) :
    ∃ z : SingularHomology ℤ X 1, z ≠ 0 ∧ (2 : ℤ) • z = 0 := by
  obtain ⟨t, s, ht, hs⟩ := detected
  let h := Group.Abelianization.of.comp e.toMonoidHom
  have hn : h t ≠ 1 := by
    intro he
    let χ := character.comp e.symm.toMonoidHom
    have hc := congrArg (Group.Abelianization.lift χ) he
    change Group.Abelianization.lift χ (Group.Abelianization.of (e t)) = _ at hc
    rw [Group.Abelianization.lift_apply_of, map_one] at hc
    exact ht ((congrArg character (e.symm_apply_apply t)).symm.trans hc)
  have hi := congrArg h hs
  rw [map_mul, map_mul, map_inv, map_inv, mul_comm (h s), mul_inv_cancel_right] at hi
  let y := hurewiczH1 x (h t)
  have hy : y * y = 1 := by
    rw [← map_mul, eq_inv_iff_mul_eq_one.mp hi, map_one]
  refine ⟨y.toAdd, ?_, ?_⟩
  · intro h₀
    apply hn
    apply (hurewiczH1 x).injective
    rw [map_one]
    exact congrArg Multiplicative.ofAdd h₀
  · rw [two_zsmul]
    exact congrArg Multiplicative.toAdd hy

end PermutedPower

end TopologyByExample.TriangleGroups
