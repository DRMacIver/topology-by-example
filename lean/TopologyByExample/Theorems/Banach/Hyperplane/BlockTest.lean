/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Coefficients
public import TopologyByExample.Theorems.Banach.Selection.Equations.KernelNorm
public import TopologyByExample.Theorems.Banach.Selection.Equations.Quotients

/-!
# Spherical tests in countably many c₀ coordinates

The compact obstruction by odd-dimensional quotients can be
realized by equations of norm zero or one whose absolute values
are upper semicontinuous. At any finite level all the equations
are supported on a common finite initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped ZeroAtInfty OnePoint

namespace TopologyByExample.Banach

open BanachCK

/-- The coordinate vectors of c₀ are total for the dual. -/
theorem weakDual_eq_zero_of_c0Unit {I : Type*} [TopologicalSpace I] [DiscreteTopology I]
    (L : WeakDual ℝ C₀(I, ℝ)) (h : ∀ i, L (c0Unit i) = 0) : L = 0 := by
  apply WeakDual.toStrongDual.injective
  rw [map_zero]
  apply ContinuousLinearMap.ext
  intro x
  let U := {y | L.toStrongDual y = 0}
  have hc : IsClosed U := isClosed_eq L.toStrongDual.continuous continuous_const
  apply hc.closure_subset
  refine Metric.mem_closure_iff.mpr fun ε hp ↦ ?_
  obtain ⟨s, hs⟩ := exists_c0Sum_close x hp
  refine ⟨_, ?_, (dist_eq_norm x (c0Sum s x)).trans_lt hs⟩
  change L.toStrongDual (∑ i ∈ s, x i • c0Unit i) = 0
  rw [map_sum]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  rw [map_smul, show L.toStrongDual (c0Unit i) = 0 from h i, smul_zero]

namespace Hyperplane

open EquationField

/-- Compact space of simultaneous sphere tests and their limit data. -/
abbrev TestSpace := Parameter Tests ℕ

/-- Projection onto the first odd block. -/
def project (n : ℕ) : C₀(ℕ, ℝ) →L[ℝ] Block n := quotientMap C0.eval n

theorem project_surjective (n) : Function.Surjective (project n) :=
  quotientMap_surjective (x := c0Unit) c0Unit_self (fun _ _ h ↦ c0Unit_other h) n

theorem equations_unit_zero (n j : ℕ) (hj : 2 * n + 1 ≤ j) (t : Tests) :
    equations project n t (c0Unit j) = 0 := by
  have he : project n (c0Unit j) = 0 := by
    apply PiLp.ext
    intro i
    exact c0Unit_other (show i.val ≠ j by omega)
  change ‖(innerSL ℝ (t n).val).comp (project n)‖⁻¹ *
    inner ℝ (t n).val (project n (c0Unit j)) = 0
  rw [he, inner_zero_right, mul_zero]

/-- A compact obstruction, in a form permitting extension by zero
to a varying set of coordinates. -/
theorem exists_tests :
    ∃ L : TestSpace → StrongDual ℝ C₀(ℕ, ℝ),
      (∀ t, L t = 0 ∨ ‖L t‖ = 1) ∧
      (∀ y, UpperSemicontinuous fun t ↦ |L t y|) ∧
      (∀ t, ∀ n : ℕ, t.1 = (n : OnePoint ℕ) → ∀ j, 2 * n + 1 ≤ j → L t (c0Unit j) = 0) ∧
      ∀ f : TestSpace → C₀(ℕ, ℝ), Continuous f → (∀ t, L t (f t) = 0) → ∃ t, f t = 0 := by
  have heq (i) : Continuous (equations project i) :=
    (continuous_sphericalEquation (project_surjective i)).comp (continuous_apply i)
  have hn (i t) : ‖equations project i t‖ = 1 :=
    norm_sphericalEquation (project_surjective i) _
  have hs := weakDual_eq_zero_of_c0Unit (I := ℕ)
  choose L hL hk using hasUnitEquation_extension hs hn
  have hl (t) : L t = 0 ∨ ‖L t‖ = 1 := (hL t).imp_right And.left
  refine ⟨L, hl, (lowerHemicontinuous_ker_iff hl).mp ?_, ?_, ?_⟩
  · simp_rw [← hk]
    exact lowerHemicontinuous_extension hs heq hn
  · intro t n ht j hj
    rcases hL t with h | ⟨_, h⟩
    · rw [h]
      rfl
    · change StrongDual.toWeakDual (L t) (c0Unit j) = _
      rw [h.2 n ht]
      exact equations_unit_zero n j hj _
  · intro f hf hm
    have ht (y : C₀(ℕ, ℝ)) (hy : ∀ i, C0.eval i y = 0) : y = 0 :=
      ZeroAtInftyContinuousMap.ext hy
    refine exists_zero_of_selection c0Unit project_surjective (quotientMap_antitone C0.eval)
      (quotientMap_total ht) hf fun t ↦ ?_
    rw [hk]
    exact hm t

end Hyperplane

end TopologyByExample.Banach
