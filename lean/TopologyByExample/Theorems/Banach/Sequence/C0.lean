/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Embedding
public import TopologyByExample.Theorems.Banach.Sequence.C0Finite
public import TopologyByExample.Theorems.Banach.Sequence.Slices

/-!
# Homeomorphisms between ℓᵖ sums and c₀ sums

For any real normed space and discrete index set, all its finite-exponent
ℓᵖ sums are homeomorphic to its c₀ sum. The homeomorphism preserves the norm
and the direction of each coordinate, including the zero direction.
It therefore restricts to a homeomorphism on spheres, balls, finitely
supported vectors or prescribed orthants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric NormedSpace
open scoped lp ZeroAtInfty ENNReal

namespace TopologyByExample.Banach

variable {ι V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A radial power preserves directions, including at zero. -/
@[simp]
theorem normalize_radialPower (a : ℝ) (v : V) :
    normalize (radialPower a v) = normalize v := by
  by_cases hv : v = 0
  · rw [hv, radialPower_zero]
  exact normalize_smul_of_pos (Real.rpow_pos_of_pos (norm_pos_iff.mpr hv) _) _

/-- The normalised Mazur map preserves the direction of every coordinate. -/
@[simp]
theorem normalize_normPreservingMazur_apply {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
    [∀ i, NormedSpace ℝ (E i)] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (hp : p ≠ ∞) (hq : q ≠ ∞) (x : lp E p) (i : ι) :
    normalize (normPreservingMazur hp hq x i) = normalize (x i) := by
  change normalize ((‖mazur hp hq x‖ ^ (q.toReal / p.toReal - 1)) • mazur hp hq x i) = _
  by_cases h : mazur hp hq x = 0
  · have hi := (mazur_apply_eq_zero_iff hp hq x i).mp (by rw [h]; rfl)
    rw [h, hi]
    exact congrArg NormedSpace.normalize (smul_zero _)
  rw [normalize_smul_of_pos (Real.rpow_pos_of_pos (norm_pos_iff.mpr h) _),
    mazur_apply, normalize_radialPower]

variable [TopologicalSpace ι] [DiscreteTopology ι]

/-- The range of the mass map is closed and dense. -/
theorem surjective_massMap : Function.Surjective (massMap (ι := ι) (V := V)) := by
  intro y
  have hy := denseRange_massMap y
  rwa [isClosedEmbedding_massMap.isClosed_range.closure_eq] at hy

/-- The mass map as a homeomorphism between ℓ¹ and c₀. -/
def massHomeomorph : ℓ¹(ι, V) ≃ₜ C₀(ι, V) :=
  isClosedEmbedding_massMap.isEmbedding.toHomeomorphOfSurjective surjective_massMap

/-- Evaluation of the mass homeomorphism. -/
theorem massHomeomorph_apply (x : ℓ¹(ι, V)) : massHomeomorph x = massMap x := rfl

variable {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)

/-- A norm-preserving homeomorphism from any finite-exponent ℓᵖ sum onto the c₀ sum. -/
def lpC0 : ℓ^p(ι, V) ≃ₜ C₀(ι, V) :=
  (normPreservingMazur hp ENNReal.one_ne_top).trans massHomeomorph

@[simp]
theorem norm_lpC0 (x : ℓ^p(ι, V)) : ‖lpC0 hp x‖ = ‖x‖ := by
  rw [lpC0, Homeomorph.trans_apply, massHomeomorph_apply, norm_massMap, norm_normPreservingMazur]

@[simp]
theorem normalize_lpC0_apply (x : ℓ^p(ι, V)) (i : ι) :
    normalize (lpC0 hp x i) = normalize (x i) := by
  rw [lpC0, Homeomorph.trans_apply, massHomeomorph_apply, normalize_massMap_apply,
    normalize_normPreservingMazur_apply]

@[simp]
theorem lpC0_apply_eq_zero_iff (x : ℓ^p(ι, V)) (i : ι) : lpC0 hp x i = 0 ↔ x i = 0 := by
  rw [← normalize_eq_zero_iff (lpC0 hp x i), normalize_lpC0_apply, normalize_eq_zero_iff]

/-- Conditions on the norm and all coordinate directions transport together. -/
def lpC0Directions (P : ℝ → (ι → V) → Prop) :
    {x : ℓ^p(ι, V) // P ‖x‖ (fun i ↦ normalize (x i))} ≃ₜ
      {x : C₀(ι, V) // P ‖x‖ (fun i ↦ normalize (x i))} :=
  (lpC0 hp).subtype fun x ↦ by simp only [norm_lpC0, normalize_lpC0_apply]

/-- The same construction restricted by any condition on the support. -/
def lpC0Support (P : Set ι → Prop) :
    {x : ℓ^p(ι, V) // P {i | x i ≠ 0}} ≃ₜ {x : C₀(ι, V) // P {i | x i ≠ 0}} :=
  (lpC0 hp).subtype fun x ↦ by simp only [Ne, lpC0_apply_eq_zero_iff]

/-- The finitely supported subspaces with their inherited topologies are homeomorphic. -/
def lpC0FiniteSupport :
    {x : ℓ^p(ι, V) // {i | x i ≠ 0}.Finite} ≃ₜ {x : C₀(ι, V) // {i | x i ≠ 0}.Finite} :=
  lpC0Support hp Set.Finite

/-- Matching spheres in an ℓᵖ sum and the c₀ sum are homeomorphic. -/
def lpC0Sphere (r : ℝ) : sphere (0 : ℓ^p(ι, V)) r ≃ₜ sphere (0 : C₀(ι, V)) r :=
  sphereOfNorm (lpC0 hp) (norm_lpC0 hp) r

/-- Matching closed balls in an ℓᵖ sum and the c₀ sum are homeomorphic. -/
def lpC0ClosedBall (r : ℝ) : closedBall (0 : ℓ^p(ι, V)) r ≃ₜ closedBall (0 : C₀(ι, V)) r :=
  closedBallOfNorm (lpC0 hp) (norm_lpC0 hp) r

/-- Matching open balls in an ℓᵖ sum and the c₀ sum are homeomorphic. -/
def lpC0Ball (r : ℝ) : ball (0 : ℓ^p(ι, V)) r ≃ₜ ball (0 : C₀(ι, V)) r :=
  ballOfNorm (lpC0 hp) (norm_lpC0 hp) r

end TopologyByExample.Banach
