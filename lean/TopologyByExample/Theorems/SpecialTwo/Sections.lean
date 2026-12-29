/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Rays

/-!
# Sections for the action on the unit sphere

For unit vectors u and x a rank-one correction of the identity sends
u to x. The denominator is nonzero away from u, and the operator is
invertible there because its restriction to the line of u − x has
trivial kernel. A sign change gives the section at the opposite pole.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo.General

open NormedSpace Metric CWGBundle

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

theorem pole_pair {u x : S E} (h : x ≠ u) : inner ℂ (u.val - x.val) u.val ≠ 0 := by
  intro he
  have hm (y : S E) : inner ℂ y.val y.val = 1 := by
    rw [inner_self_eq_norm_sq_to_K, mem_sphere_zero_iff_norm.mp y.property]
    simp
  have hx := he
  rw [inner_sub_left, hm, sub_eq_zero, eq_comm] at hx
  have hy : inner ℂ u.val x.val = 1 := by rw [← inner_conj_symm, hx, map_one]
  have hz : inner ℂ (u.val - x.val) (u.val - x.val) = 0 := by
    rw [inner_sub_right, he, inner_sub_left, hy, hm, sub_self, sub_self]
  exact h (Subtype.ext (sub_eq_zero.mp (inner_self_eq_zero.mp hz)).symm)

/-- A linear transformation sending one unit vector to another. -/
def move (u x : S E) : E →ₗ[ℂ] E where
  toFun y := y - (inner ℂ (u.val - x.val) y / inner ℂ (u.val - x.val) u.val) • (u.val - x.val)
  map_add' y z := by rw [inner_add_right, add_div, add_smul]; abel
  map_smul' z y := by
    rw [inner_smul_right, mul_div_assoc, RingHom.id_apply, smul_sub z, smul_smul]

theorem move_apply (u x : S E) (y : E) :
    move u x y =
      y - (inner ℂ (u.val - x.val) y / inner ℂ (u.val - x.val) u.val) • (u.val - x.val) := rfl

theorem move_pole (u x : S E) : move u x u.val = x.val := by
  by_cases h : x = u
  · simp [h, move_apply]
  rw [move_apply, div_self (pole_pair h), one_smul, sub_sub_cancel]

theorem move_injective (u x : S E) : Function.Injective (move u x) := by
  by_cases h : x = u
  · intro y z he
    simpa [h, move_apply] using he
  have hn : u.val - x.val ≠ 0 := sub_ne_zero.mpr (fun e ↦ h (Subtype.ext e.symm))
  have he : move u x (u.val - x.val) ≠ 0 := by
    intro hz
    rw [move_apply, sub_eq_zero] at hz
    have hc := smul_left_injective ℂ hn (hz.symm.trans (one_smul ℂ _).symm)
    rw [div_eq_one_iff_eq (pole_pair h), inner_sub_right, sub_eq_self] at hc
    have hp := pole_pair (Ne.symm h)
    rw [← neg_sub, inner_neg_left, hc, neg_zero] at hp
    exact hp rfl
  apply (injective_iff_map_eq_zero _).mpr
  intro y hy
  have hv := hy
  rw [move_apply, sub_eq_zero] at hv
  rw [hv, map_smul] at hy
  exact hv.trans (by rw [(smul_eq_zero.mp hy).resolve_right he, zero_smul])

variable [FiniteDimensional ℂ E]

/-- A section away from its starting pole. -/
def liftPole (u x : S E) : General E := ofLinear (move u x) (move_injective u x)

theorem liftPole_apply (u x : S E) (y : E) : (liftPole u x).val y = move u x y := rfl

theorem continuous_liftPole (u : S E) : ContinuousOn (liftPole u) {u}ᶜ := by
  refine continuousOn_iff.mpr fun y ↦ ?_
  simp only [liftPole_apply, move_apply]
  have h : ContinuousOn (fun x : S E ↦ u.val - x.val) {u}ᶜ :=
    (continuous_const.sub continuous_subtypeVal).continuousOn
  exact continuousOn_const.sub (((h.inner (𝕜 := ℂ) continuousOn_const).div
    (h.inner (𝕜 := ℂ) continuousOn_const) (fun _ hx ↦ pole_pair hx)).smul h)

variable [InnerProductSpace ℝ E] [IsScalarTower ℝ ℂ E]

attribute [local instance] rays

theorem liftPole_smul (u x : S E) : liftPole u x • u = x := by
  apply Subtype.ext
  rw [rays_apply, liftPole_apply, move_pole,
    normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp x.property)]

/-- The two lifts exhibit the general linear group as a bundle over the sphere. -/
def rayBundle (u : S E) : Data (General E) E where
  pole := u
  north x := liftPole (-u) x * (-1)
  south := liftPole u
  continuous_north := (continuous_liftPole (-u)).mul continuousOn_const
  continuous_south := continuous_liftPole u
  north_spec x _ := by
    rw [mul_smul]
    have he : (-1 : General E) • u = -u := by
      apply Subtype.ext
      rw [rays_apply]
      change normalize (-u.val) = -u.val
      rw [normalize_neg, normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp u.property)]
    rw [he, liftPole_smul]
  south_spec x _ := liftPole_smul _ _

end TopologyByExample.SpecialTwo.General
