/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Character
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three-torsion in the covering determined by a letter

Two elements with equal cubes but different phases have distinct
abelianizations whose difference has order three. The degree-one
Hurewicz isomorphism transports this class to integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

theorem letterClass {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (x : X) (e : Letter ≃* FundamentalGroup X x) :
    ∃ z : SingularHomology ℤ X 1, z ≠ 0 ∧ (3 : ℤ) • z = 0 := by
  obtain ⟨s, t, hst, he⟩ := detected
  let h := Group.Abelianization.of.comp e.toMonoidHom
  have hn : h s ≠ h t := by
    intro hf
    let χ := character.comp e.symm.toMonoidHom
    have hc := congrArg (Group.Abelianization.lift χ) hf
    change Group.Abelianization.lift χ (Group.Abelianization.of (e s)) =
      Group.Abelianization.lift χ (Group.Abelianization.of (e t)) at hc
    rw [Group.Abelianization.lift_apply_of, Group.Abelianization.lift_apply_of] at hc
    exact hst (((congrArg character (e.symm_apply_apply s)).symm.trans hc).trans
      (congrArg character (e.symm_apply_apply t)))
  have hi := congrArg h he
  rw [map_pow, map_pow] at hi
  let y := hurewiczH1 x (h s / h t)
  have hy : y ^ 3 = 1 := by
    rw [← map_pow, div_pow, hi, div_self', map_one]
  refine ⟨y.toAdd, ?_, ?_⟩
  · intro h₀
    apply hn
    apply div_eq_one.mp
    apply (hurewiczH1 x).injective
    rw [map_one]
    exact congrArg Multiplicative.ofAdd h₀
  have hc := congrArg Multiplicative.toAdd hy
  rw [toAdd_pow, toAdd_one] at hc
  change ((3 : ℕ) : ℤ) • _ = _
  rw [natCast_zsmul]
  exact hc

assert_standard_axioms letterClass

end TopologyByExample.TriangleGroups.Reflected
