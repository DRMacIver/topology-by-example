/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Count
public import TopologyByExample.Theorems.OrbitLefschetz.Formula
import Mathlib.Tactic.Ring

/-!
# Euler numbers from counts of orbit generators

The Lefschetz formula on the identity computes the alternating
count of basis orbits. On a base of dimension four the convolution
with the three vertical dimensions gives the product of Euler numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz CWComplexes

variable {G : Type} [Group G]

theorem alternating_id (R : Resolution G) [∀ n, Finite (R.C n)] (N) :
    alternating (Lift.identity R).down N =
      ∑ n ∈ Finset.range (N + 1), (-1 : ℚ) ^ n * Nat.card (R.C n) := by
  apply Finset.sum_congr rfl
  intro n _
  let _ := Fintype.ofFinite (R.C n)
  rw [Lift.down_id, LinearMap.trace_id, Nat.card_eq_fintype_card]
  exact congrArg (_ * ·) (congrArg Nat.cast (Module.finrank_finsupp_self ℚ))

theorem chi {X U : Type} [TopologicalSpace X] [TopologicalSpace U]
    [MulAction G U] [ContinuousConstSMul G U] [ContractibleSpace U]
    [CompactSpace X] [CWComplexSpace X] {p : U → X}
    (hp : IsQuotientCoveringMap p G) (R : Resolution G) (hf : ∀ n, Finite (R.C n))
    (N) (hb : ∀ n, N < n → IsEmpty (R.C n)) :
    Lefschetz.number (ContinuousMap.id X) =
      ∑ n ∈ Finset.range (N + 1), (-1 : ℚ) ^ n * Nat.card (R.C n) := by
  have : ∀ n, Finite (R.C n) := hf
  rw [← alternating_id]
  exact formula hp (ContinuousMap.id U) (fun _ _ ↦ rfl) _ (fun _ ↦ rfl)
    R (Lift.identity R) N hb

theorem trace_card (G S : Type) [Group G] [MulAction G S] [Finite (Orbits G S)] :
    traceOrbit G (S := S) LinearMap.id = (Nat.card (Orbits G S) : ℤ) := by
  let _ := Fintype.ofFinite (Orbits G S)
  unfold traceOrbit
  rw [finsum_eq_sum_of_fintype]
  have eq (x : Orbits G S) : descend G (atom x.out) x = 1 := by
    rw [descend, push_atom, show orbitOf G x.out = x from Quotient.out_eq x]
    exact Finsupp.single_eq_same
  simp only [LinearMap.id_apply, eq, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    mul_one, Nat.card_eq_fintype_card]

theorem convolution (a : ℕ → ℚ) (b c d : ℚ) (h₀ : a 0 = 0) (h₁ : a 1 = 0)
    (h₇ : a 7 = 0) (h₈ : a 8 = 0) :
    (∑ n ∈ Finset.range (6 + 1), (-1 : ℚ) ^ n *
      (a (n + 2) * b + (a (n + 1) * c + a n * d))) =
      (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * a (n + 2)) * (b - c + d) := by
  norm_num [Finset.sum_range_succ, h₀, h₁, h₇, h₈]
  ring

end TopologyByExample.TriangleGroups.Dual.Extension
