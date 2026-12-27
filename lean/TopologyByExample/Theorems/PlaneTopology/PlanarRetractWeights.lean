/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractTransitions
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.RingTheory.Finiteness.Basic

/-!
# Finite families of independent circle-valued maps

Suppose a compact locally connected metric space has common argument
neighbourhoods. A family of circle-valued maps is finite if no nontrivial
finite product of integer powers admits a continuous argument.

Indeed each map gives a vector of integer differences on a finite cover.
An integral relation on these vectors would allow the corresponding
linear combination of local arguments to glue to a global argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Real Set Topology

namespace TopologyByExample

variable {X I ι : Type*}

/-- The exponential on the circle carries sums of arguments to products. -/
theorem circle_exp_sum (s : Finset ι) (v : ι → ℝ) :
    Circle.exp (∑ i ∈ s, v i) = ∏ i ∈ s, Circle.exp (v i) :=
  (congrArg Additive.toMul (map_sum Circle.expHom v s)).trans
    (toMul_sum s (fun i ↦ Circle.expHom (v i)))

/-- An integer relation between transition vectors gives a global
argument for the corresponding product of powers. -/
theorem exists_argument_prod_of_sum_transitions_eq_zero [TopologicalSpace X]
    (V : I → Set X) (hv : ∀ x, ∃ j, V j ∈ 𝓝 x)
    (f : ι → C(X, Circle)) (L : ι → ∀ j, C(V j, ℝ)) (N : ι → I × I → ℤ)
    (hl : ∀ i j (x : V j), Circle.exp (L i j x) = f i x)
    (hn : ∀ i j k x (hj : x ∈ V j) (hk : x ∈ V k),
      L i j ⟨x, hj⟩ - L i k ⟨x, hk⟩ = N i (j, k) * (2 * π))
    (s : Finset ι) (a : ι → ℤ) (he : ∑ i ∈ s, a i • N i = 0) :
    ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = ∏ i ∈ s, (f i x) ^ (a i) := by
  let w (j : I) : C(V j, ℝ) :=
    ⟨fun x ↦ ∑ i ∈ s, (a i : ℝ) * L i j x,
      continuous_finsetSum s fun i _ ↦ continuous_const.mul (L i j).continuous⟩
  have hmatch (j k : I) (x : X) (hj : x ∈ V j) (hk : x ∈ V k) :
      w j ⟨x, hj⟩ = w k ⟨x, hk⟩ := by
    have hzero : ∑ i ∈ s, a i * N i (j, k) = (0 : ℤ) := by
      have hh := congrFun he (j, k)
      simp only [Finset.sum_apply, Pi.smul_apply, Pi.zero_apply] at hh
      simpa only [zsmul_eq_mul, Int.cast_id] using hh
    apply sub_eq_zero.mp
    change (∑ i ∈ s, (a i : ℝ) * L i j ⟨x, hj⟩) -
      (∑ i ∈ s, (a i : ℝ) * L i k ⟨x, hk⟩) = 0
    rw [← Finset.sum_sub_distrib]
    calc
      _ = ∑ i ∈ s, ((a i * N i (j, k) : ℤ) : ℝ) * (2 * π) := by
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [← mul_sub, hn, Int.cast_mul, mul_assoc]
      _ = 0 := by rw [← Finset.sum_mul, ← Int.cast_sum, hzero, Int.cast_zero, zero_mul]
  refine ⟨ContinuousMap.liftCover V w hmatch hv, fun x ↦ ?_⟩
  obtain ⟨j, hj⟩ := hv x
  let z : V j := ⟨x, mem_of_mem_nhds hj⟩
  have hw : ContinuousMap.liftCover V w hmatch hv x = w j z :=
    ContinuousMap.liftCover_coe z
  rw [hw]
  change Circle.exp (∑ i ∈ s, (a i : ℝ) * L i j z) = _
  rw [circle_exp_sum]
  exact Finset.prod_congr rfl fun i _ ↦
    (Circle.exp_intCast_mul _ _).trans (congrArg (· ^ (a i)) (hl i j z))

/-- A family of circle-valued maps which is independent modulo maps
admitting a continuous argument is finite. -/
theorem HasLocalArguments.finite_of_no_integer_relations
    [PseudoMetricSpace X] [CompactSpace X] [LocallyConnectedSpace X]
    (h : HasLocalArguments X) (f : ι → C(X, Circle))
    (hi : ∀ (s : Finset ι) (a : ι → ℤ),
      (∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = ∏ i ∈ s, (f i x) ^ (a i)) →
      ∀ i ∈ s, a i = 0) : Finite ι := by
  obtain ⟨I, hI, V, hv, ho⟩ := h.exists_finite_cover
  choose L N hl hn using fun i ↦ ho (f i)
  have hind : LinearIndependent ℤ N := by
    rw [linearIndependent_iff']
    intro s a he
    exact hi s a (exists_argument_prod_of_sum_transitions_eq_zero V hv f L N hl hn s a he)
  exact hind.finite

end TopologyByExample
