/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Radial
import TopologyByExample.Theorems.Banach.RadialNormalization

/-!
# Homogeneity of the Mazur and mass constructions

Radial powers change scalar multiplication by the same radial power on
the real line. The normalized Mazur map cancels this change, and the
mass map is homogeneous because every truncated mass scales like a norm.
Consequently the norm-preserving homeomorphisms between finite-exponent
ℓᵖ sums and c₀ sums commute with all real scalars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open NormedSpace
open scoped ENNReal lp ZeroAtInfty

namespace TopologyByExample.Banach

variable {ι V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hp : p ≠ ∞) (hq : q ≠ ∞)

/-- A radial power sends each scalar to its radial power on the real line. -/
theorem radialPower_smul (a r : ℝ) (x : V) :
    radialPower a (r • x) = radialPower a r • radialPower a x := by
  rw [radialPower, radialPower, radialPower, norm_smul,
    Real.mul_rpow (norm_nonneg _) (norm_nonneg _), mul_smul, smul_eq_mul, mul_smul,
    smul_comm r]

section

variable {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]

/-- Scalar change under the original Mazur map. -/
theorem mazur_smul (r : ℝ) (x : lp E p) :
    mazur hp hq (r • x) = radialPower (p.toReal / q.toReal) r • mazur hp hq x := by
  apply lp.ext
  funext i
  exact radialPower_smul (p.toReal / q.toReal) r (x i)

/-- Normalizing the Mazur map makes it homogeneous over the reals. -/
theorem normPreservingMazur_smul (r : ℝ) (x : lp E p) :
    normPreservingMazur hp hq (r • x) = r • normPreservingMazur hp hq x := by
  have hp' := toReal_pos_of_ne_top hp
  have hq' := toReal_pos_of_ne_top hq
  change radialPower _ (mazur hp hq (r • x)) = r • radialPower _ (mazur hp hq x)
  rw [mazur_smul, radialPower_smul, radialPower_radialPower (div_pos hp' hq'),
    div_mul_div_cancel₀ hq'.ne', div_self hp'.ne', radialPower_one]

end

/-- A coordinate level mass scales by the norm of the scalar. -/
theorem levelMass_smul (r : ℝ) (x : ℓ¹(ι, V)) (i : ι) :
    levelMass (r • x) i = ‖r‖ * levelMass x i := by
  rw [levelMass, levelMass, truncatedMass, truncatedMass, ← tsum_mul_left]
  refine tsum_congr fun j ↦ ?_
  change min |‖r • x i‖| ‖r • x j‖ = _
  rw [abs_norm, abs_norm, norm_smul, norm_smul, mul_min_of_nonneg _ _ (norm_nonneg _)]

variable [TopologicalSpace ι] [DiscreteTopology ι]

/-- The mass map commutes with real scalar multiplication. -/
theorem massMap_smul (r : ℝ) (x : ℓ¹(ι, V)) : massMap (r • x) = r • massMap x := by
  refine ZeroAtInftyContinuousMap.ext fun i ↦ ?_
  change levelMass (r • x) i • normalize (r • x i) = r • levelMass x i • normalize (x i)
  rw [levelMass_smul]
  rcases lt_trichotomy 0 r with h | rfl | h
  · rw [Real.norm_of_nonneg h.le, normalize_smul_of_pos h, mul_smul]
  · rw [norm_zero, zero_mul, zero_smul, zero_smul]
  rw [Real.norm_of_nonpos h.le, normalize_smul_of_neg h, mul_smul, neg_smul, smul_neg,
    smul_neg, neg_neg]

/-- The norm-preserving homeomorphism onto the c₀ sum is homogeneous. -/
theorem lpC0_smul (r : ℝ) (x : ℓ^p(ι, V)) : lpC0 hp (r • x) = r • lpC0 hp x := by
  rw [lpC0, Homeomorph.trans_apply, Homeomorph.trans_apply, normPreservingMazur_smul,
    massHomeomorph_apply, massHomeomorph_apply, massMap_smul]

/-- Its inverse is homogeneous as well. -/
theorem lpC0_symm_smul (r : ℝ) (x : C₀(ι, V)) :
    (lpC0 hp).symm (r • x) = r • (lpC0 hp).symm x := by
  apply (lpC0 (V := V) (ι := ι) hp).injective
  rw [Homeomorph.apply_symm_apply, lpC0_smul, Homeomorph.apply_symm_apply]

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Radial normalization of a linear equivalence is homogeneous. -/
theorem radialLinear_smul (e : V ≃L[ℝ] W) (r : ℝ) (x : V) :
    radialLinear e (r • x) = r • radialLinear e x :=
  radialHomeomorph_smul e.toHomeomorph (fun a y ↦ map_smul e a y) r x

/-- The ℓᵖ model obtained from a linear isomorphism onto c₀ is homogeneous. -/
theorem lpOfC0Equiv_smul (e : V ≃L[ℝ] C₀(ι, W)) (r : ℝ) (x : V) :
    lpOfC0Equiv hp e (r • x) = r • lpOfC0Equiv hp e x := by
  rw [lpOfC0Equiv, Homeomorph.trans_apply, Homeomorph.trans_apply, radialLinear_smul,
    lpC0_symm_smul]

end TopologyByExample.Banach
