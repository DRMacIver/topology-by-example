/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Mazur

/-!
# Spheres, balls, and coordinate subspaces of ℓᵖ sums

The unnormalised Mazur map restricts to corresponding coordinate subspaces.
Adjusting the radial parameter gives a norm-preserving homeomorphism, hence
homeomorphisms of all centred spheres and balls of matching radii.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric
open scoped ENNReal

namespace TopologyByExample.Banach

section Norm

variable {V W : Type*} [NormedAddCommGroup V] [NormedAddCommGroup W]
  (e : V ≃ₜ W) (h : ∀ v, ‖e v‖ = ‖v‖) (r : ℝ)

/-- Restriction of a norm-preserving homeomorphism to corresponding spheres. -/
def sphereOfNorm : sphere (0 : V) r ≃ₜ sphere (0 : W) r :=
  e.subtype fun x ↦ by simp only [mem_sphere, dist_zero_right, h]

/-- Restriction of a norm-preserving homeomorphism to corresponding closed balls. -/
def closedBallOfNorm : closedBall (0 : V) r ≃ₜ closedBall (0 : W) r :=
  e.subtype fun x ↦ by simp only [mem_closedBall, dist_zero_right, h]

/-- Restriction of a norm-preserving homeomorphism to corresponding open balls. -/
def ballOfNorm : ball (0 : V) r ≃ₜ ball (0 : W) r :=
  e.subtype fun x ↦ by simp only [mem_ball, dist_zero_right, h]

end Norm

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]
  (hp : p ≠ ∞) (hq : q ≠ ∞)

/-- The Mazur map normalised so that all norms, including zero, are preserved. -/
def normPreservingMazur : lp E p ≃ₜ lp E q :=
  (mazur hp hq).trans (radialPowerHomeomorph
    (div_pos (toReal_pos_of_ne_top hq) (toReal_pos_of_ne_top hp)))

@[simp]
theorem norm_normPreservingMazur (x : lp E p) : ‖normPreservingMazur hp hq x‖ = ‖x‖ := by
  have hp' := toReal_pos_of_ne_top hp
  have hq' := toReal_pos_of_ne_top hq
  change ‖radialPower _ (mazur hp hq x)‖ = _
  rw [norm_radialPower (div_pos hq' hp'), norm_mazur, ← Real.rpow_mul (norm_nonneg _),
    div_mul_div_cancel₀ hq'.ne', div_self hp'.ne', Real.rpow_one]

/-- Corresponding spheres in any two finite-exponent ℓᵖ sums are homeomorphic. -/
def mazurSphere (r : ℝ) :
    sphere (0 : lp E p) r ≃ₜ sphere (0 : lp E q) r :=
  sphereOfNorm (normPreservingMazur hp hq) (norm_normPreservingMazur hp hq) r

/-- Corresponding closed balls in any two finite-exponent ℓᵖ sums are homeomorphic. -/
def mazurClosedBall (r : ℝ) :
    closedBall (0 : lp E p) r ≃ₜ closedBall (0 : lp E q) r :=
  closedBallOfNorm (normPreservingMazur hp hq) (norm_normPreservingMazur hp hq) r

/-- Corresponding open balls in any two finite-exponent ℓᵖ sums are homeomorphic. -/
def mazurBall (r : ℝ) :
    ball (0 : lp E p) r ≃ₜ ball (0 : lp E q) r :=
  ballOfNorm (normPreservingMazur hp hq) (norm_normPreservingMazur hp hq) r

/-- The Mazur homeomorphism preserves each zero-coordinate hyperplane. -/
theorem mazur_apply_eq_zero_iff (x : lp E p) (i : ι) :
    mazur hp hq x i = 0 ↔ x i = 0 := by
  let e : E i ≃ₜ E i :=
    radialPowerHomeomorph (div_pos (toReal_pos_of_ne_top hp) (toReal_pos_of_ne_top hq))
  change e (x i) = 0 ↔ x i = 0
  rw [← e.injective.eq_iff (a := x i) (b := 0),
    show e (0 : E i) = 0 from radialPower_zero _]

/-- A change of exponent gives a homeomorphism whenever the allowed coordinate
sets correspond under the coordinate maps. -/
def mazurCoordinates (s t : ∀ i, Set (E i))
    (h : ∀ i v, v ∈ s i ↔ radialPower (p.toReal / q.toReal) v ∈ t i) :
    {x : lp E p // ∀ i, x i ∈ s i} ≃ₜ {x : lp E q // ∀ i, x i ∈ t i} :=
  (mazur hp hq).subtype fun x ↦ forall_congr' fun i ↦ h i (x i)

/-- Any condition on the support transports across the Mazur homeomorphism. -/
def mazurSupport (P : Set ι → Prop) :
    {x : lp E p // P {i | x i ≠ 0}} ≃ₜ {x : lp E q // P {i | x i ≠ 0}} :=
  (mazur hp hq).subtype fun x ↦ by simp only [Ne, mazur_apply_eq_zero_iff]

/-- In particular, the subspaces of finitely supported vectors are homeomorphic
in the subspace topologies inherited from any two finite-exponent sums. -/
def mazurFiniteSupport :
    {x : lp E p // {i | x i ≠ 0}.Finite} ≃ₜ {x : lp E q // {i | x i ≠ 0}.Finite} :=
  mazurSupport hp hq Set.Finite

end TopologyByExample.Banach
