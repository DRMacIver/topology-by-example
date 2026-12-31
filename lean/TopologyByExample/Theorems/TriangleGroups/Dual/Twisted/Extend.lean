/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Orb
public import Mathlib.Algebra.BigOperators.Finprod

/-!
# Extending a map on individual orbits

A compatible rule on pairs consisting of a lift and a coefficient
extends uniquely to a linear map on orbit chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S A B : Type} [Group G] [MulAction G S] [AddCommGroup A] [AddCommGroup B]

/-- Extend by summing over representatives. -/
def extend (G : Type) [Group G] [MulAction G S] (f : S → A →ₗ[ℤ] B) :
    Orb G S A →ₗ[ℤ] B :=
  ∑ᶠ i : Orbits G S, (f i.out).comp (LinearMap.proj i)

theorem extend_apply [Fintype (Orbits G S)] (f : S → A →ₗ[ℤ] B) (x) :
    extend G f x = ∑ i : Orbits G S, f i.out (x i) := by
  rw [extend, finsum_eq_sum_of_fintype, LinearMap.sum_apply]
  rfl

variable [Finite (Orbits G S)] (a : Rep G A)

theorem extend_single {f : S → A →ₗ[ℤ] B}
    (h : ∀ (g : G) s x, f (g • s) x = f s (a g⁻¹ x)) (s x) :
    extend G f (single a s x) = f s x := by
  classical
  let _ := Fintype.ofFinite (Orbits G S)
  rw [extend_apply, Finset.sum_eq_single_of_mem (orbitOf G s) (Finset.mem_univ _)]
  · rw [single_apply, ← h, transport_apply]
  intro j _ hj
  rw [single_other _ _ _ hj, map_zero]

variable [IsCancelSMul G S]

omit [Finite (Orbits G S)] in
theorem decompose [Fintype (Orbits G S)] (x : Orb G S A) :
    (∑ i : Orbits G S, single a i.out (x i)) = x := by
  classical
  funext j
  rw [Finset.sum_apply, Finset.sum_eq_single_of_mem j (Finset.mem_univ _), single_out]
  intro i _ hi
  exact single_other _ _ _ (by rw [orbit_out]; exact Ne.symm hi)

theorem ext_single {f g : Orb G S A →ₗ[ℤ] B}
    (h : ∀ s x, f (single a s x) = g (single a s x)) : f = g := by
  let _ := Fintype.ofFinite (Orbits G S)
  apply LinearMap.ext
  intro x
  rw [← decompose a x, map_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ ↦ h _ _

end TopologyByExample.TriangleGroups.Dual.Twisted
