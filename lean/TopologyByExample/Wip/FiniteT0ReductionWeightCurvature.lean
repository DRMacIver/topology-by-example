/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-!
# Corner weights and Euler characteristic

A face with `k` corners allows total weight at most `k - 2`, and a vertex requires
weight at least two. Since each edge accounts for two corners in a closed cellular
diagram, these bounds force the Euler characteristic to be nonpositive. This is
the finite double count used in the Gersten weight test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open scoped BigOperators

namespace TopologyByExample

/-- The vertex and face weight inequalities force nonpositive Euler characteristic. -/
theorem euler_nonpos_of_corner_weights
    {V E F C : Type*} [Fintype V] [Fintype E] [Fintype F] [Fintype C]
    [DecidableEq V] [DecidableEq F] (vertex : C → V) (face : C → F) (weight : C → ℚ)
    (hC : Fintype.card C = 2 * Fintype.card E)
    (hV : ∀ v : V, 2 ≤ ∑ c ∈ Finset.univ.filter (fun c ↦ vertex c = v), weight c)
    (hF : ∀ f : F, (∑ c ∈ Finset.univ.filter (fun c ↦ face c = f), weight c) ≤
      ((Finset.univ.filter fun c ↦ face c = f).card : ℚ) - 2) :
    (Fintype.card V : ℚ) - Fintype.card E + Fintype.card F ≤ 0 := by
  have hv : (Fintype.card V : ℚ) * 2 ≤ ∑ c, weight c := by
    simpa only [Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
      Finset.sum_fiberwise Finset.univ vertex] using
      Finset.sum_le_sum (s := Finset.univ) (fun v _ ↦ hV v)
  have hsum : (∑ f : F, ((Finset.univ.filter fun c ↦ face c = f).card : ℚ)) =
      Fintype.card C := by
    simpa only [Finset.sum_const, nsmul_eq_mul, mul_one, Finset.card_univ] using
      Finset.sum_fiberwise Finset.univ face (fun _ ↦ (1 : ℚ))
  have hf : (∑ c, weight c) ≤ (Fintype.card C : ℚ) - (Fintype.card F : ℚ) * 2 := by
    simpa only [Finset.sum_sub_distrib, hsum, Finset.sum_const, nsmul_eq_mul,
      Finset.card_univ, Finset.sum_fiberwise Finset.univ face] using
      Finset.sum_le_sum (s := Finset.univ) (fun f _ ↦ hF f)
  have hc : (Fintype.card C : ℚ) = 2 * Fintype.card E := by exact_mod_cast hC
  linarith

assert_standard_axioms euler_nonpos_of_corner_weights

end TopologyByExample
