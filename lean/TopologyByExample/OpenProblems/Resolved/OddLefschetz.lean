/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.LinearAlgebra.Trace
import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Homeomorphisms of a complex with one-dimensional homology in degrees one and two

Let a connected finite complex have rational homology of dimension one in degrees one and two
and zero in higher degrees. A homeomorphism acts on the two lines by nonzero numbers `a` and
`b`. If neither it nor its inverse had a fixed point, then `1 - a + b = 0` and
`1 - 1 / a + 1 / b = 0` by the Lefschetz theorem, so that `a ^ 2 - a + 1 = 0`, which has no
rational solution. Hence every homeomorphism has a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OddCube

/-- On a line the traces of two maps which are inverse to each other are inverse numbers. -/
theorem trace_mul_trace {E : Type*} [AddCommGroup E] [Module ℚ E] (h : Module.finrank ℚ E = 1)
    (f g : E →ₗ[ℚ] E) (hfg : ∀ x, f (g x) = x) :
    LinearMap.trace ℚ E f * LinearMap.trace ℚ E g = 1 := by
  have := Module.finite_of_finrank_eq_succ h
  obtain ⟨v, h0, hv⟩ := finrank_eq_one_iff'.mp h
  have key (f : E →ₗ[ℚ] E) : ∃ c : ℚ, LinearMap.trace ℚ E f = c ∧ f v = c • v := by
    obtain ⟨c, hc⟩ := hv (f v)
    refine ⟨c, ?_, hc.symm⟩
    have : f = c • LinearMap.id := by
      ext x
      obtain ⟨d, rfl⟩ := hv x
      rw [map_smul, ← hc, LinearMap.smul_apply, LinearMap.id_apply, smul_comm]
    rw [this, map_smul, LinearMap.trace_id, h, Nat.cast_one, smul_eq_mul, mul_one]
  obtain ⟨a, ha, ha'⟩ := key f
  obtain ⟨b, hb, hb'⟩ := key g
  have h1 := hfg v
  rw [hb', map_smul, ha', smul_smul] at h1
  have h2 : (b * a - 1) • v = 0 := by rw [sub_smul, h1, one_smul, sub_self]
  rw [ha, hb, mul_comm]
  exact sub_eq_zero.mp ((smul_eq_zero.mp h2).resolve_right h0)

variable {X : Type} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [PathConnectedSpace X]

/-- Every homeomorphism of such a complex has a fixed point. -/
theorem homeomorph_fixed (h1 : Module.finrank ℚ (SingularHomology ℚ X 1) = 1)
    (h2 : Module.finrank ℚ (SingularHomology ℚ X 2) = 1)
    (h3 : ∀ n, 2 < n → Subsingleton (SingularHomology ℚ X n)) :
    HomeomorphismFixedPointProperty X where
  out h := by
    by_contra! hc
    let f : C(X, X) := ⟨h, h.continuous⟩
    let g : C(X, X) := ⟨h.symm, h.symm.continuous⟩
    have hz : Lefschetz.number f = 0 := by
      by_contra hn
      obtain ⟨x, hx⟩ := Lefschetz.lefschetz f hn
      exact hc x hx
    have hz' : Lefschetz.number g = 0 := by
      by_contra hn
      obtain ⟨x, hx⟩ := Lefschetz.lefschetz g hn
      exact hc x ((congrArg h hx).symm.trans (h.apply_symm_apply x))
    have h0 (k : C(X, X)) : LinearMap.trace ℚ (SingularHomology ℚ X 0)
        (singularHomologyMap ℚ k 0).hom = 1 := by
      let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
      have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
      have h₀ : (singularHomologyMap ℚ k 0).hom = LinearMap.id :=
        LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ k x)
      rw [h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one]
    have hfg (n : ℕ) (x : SingularHomology ℚ X n) :
        (singularHomologyMap ℚ f n).hom ((singularHomologyMap ℚ g n).hom x) = x := by
      have e := singularHomologyMap_comp ℚ f g n
      have e' : f.comp g = ContinuousMap.id X := ContinuousMap.ext h.apply_symm_apply
      rw [e', singularHomologyMap_id] at e
      exact (congrArg (fun k ↦ k.hom x) e).symm
    have t1 := trace_mul_trace h1 _ _ (hfg 1)
    have t2 := trace_mul_trace h2 _ _ (hfg 2)
    rw [Lefschetz.number_eq_sum f 2 h3] at hz
    rw [Lefschetz.number_eq_sum g 2 h3] at hz'
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, h0] at hz hz'
    generalize LinearMap.trace ℚ _ (singularHomologyMap ℚ f 1).hom = a at *
    generalize LinearMap.trace ℚ _ (singularHomologyMap ℚ g 1).hom = a' at *
    generalize LinearMap.trace ℚ _ (singularHomologyMap ℚ f 2).hom = b at *
    generalize LinearMap.trace ℚ _ (singularHomologyMap ℚ g 2).hom = b' at *
    have e1 : b = a - 1 := by linear_combination hz
    have e2 : b' = a' - 1 := by linear_combination hz'
    subst e1 e2
    have e3 : a' = 1 - a := by linear_combination t1 - t2
    subst e3
    nlinarith [sq_nonneg (2 * a - 1)]

end TopologyByExample.OpenProblems.Resolved.OddCube
