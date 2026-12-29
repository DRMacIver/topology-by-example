/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldIntegralTop
public import TopologyByExample.Theorems.SparseTwin030
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Trivial first homology in dimensions two and three

In dimension at most three the first and last two positive
degrees account for all potentially nonzero groups. The Euler
characteristic then determines the rational second Betti number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Module

namespace TopologyByExample.LocalModels.Fundamental

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [PathConnectedSpace X] [TrivialFirstHomologySpace X] [CWComplexSpace X] {n : ℕ}

/-- In dimension two or three trivial first homology excludes all integral torsion. -/
theorem low_torsionFree (hn : 1 ≤ n) (hn' : n ≤ 2)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) : TorsionFreeHomologySpace X := by
  constructor
  intro j x k hk hx
  by_cases h₁ : j = 1
  · subst j; exact TrivialFirstHomologySpace.out.elim x 0
  by_cases h₀ : j = 0
  · subst j; exact singularHomology_zero_torsionFree x k hk hx
  by_cases h₂ : j = n
  · subst j; exact below_top_torsionFree hn h x k hk hx
  by_cases h₃ : j = n + 1
  · subst j; exact top_torsionFree hn h x k hk hx
  exact (above_dimension_integral hn h (show n + 1 < j by omega)).elim x 0

omit [PathConnectedSpace X] [TrivialFirstHomologySpace X] in
private theorem euler_of_bound (hn : 1 ≤ n) (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    HasEulerOver ℚ X (partialEuler ℚ X (n + 1)) := by
  obtain ⟨_, he⟩ := cw_compact_hasEuler_all X
  refine { he ℚ with value := (eventually_ge_atTop (n + 1)).mono ?_ }
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => rfl
  | succ k hle ih =>
    have := above_dimension ℚ hn h (show n + 1 < k + 1 by omega)
    rw [partialEuler, Finset.sum_range_succ, finrank_zero_of_subsingleton,
      Nat.cast_zero, mul_zero, add_zero]
    exact ih

omit [T2Space X] [CompactSpace X] [PathConnectedSpace X] [CWComplexSpace X] in
private theorem first_rank :
    finrank ℚ (SingularHomology ℚ X 1) = 0 := by
  have := TrivialFirstHomologySpace.out (X := X)
  exact (finrank_rational_eq_integral X 0).trans finrank_zero_of_subsingleton

/-- A closed surface with trivial first integral homology has Euler characteristic two. -/
theorem euler_two (h : ∀ x : X, At x (Fin 2 → ℝ)) : HasEulerOver ℚ X 2 := by
  obtain ⟨e⟩ := line_of_trivialFirstHomology ℚ (n := 1) le_rfl h
  have zero := (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq
  have two : finrank ℚ (SingularHomology ℚ X 2) = 1 := e.finrank_eq.trans (finrank_self ℚ)
  have he : partialEuler ℚ X 2 = 2 := by
    norm_num [partialEuler, Finset.sum_range_succ, zero, first_rank, two]
  exact he ▸ euler_of_bound (n := 1) le_rfl h

/-- A closed three-manifold with trivial first homology and zero Euler characteristic
has vanishing second rational homology. -/
theorem three_second (h : ∀ x : X, At x (Fin 3 → ℝ)) (hχ : EulerCharacteristicZeroSpace X) :
    Subsingleton (SingularHomology ℚ X 2) := by
  obtain ⟨e⟩ := line_of_trivialFirstHomology ℚ (n := 2) (by omega) h
  have zero := (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq
  have three : finrank ℚ (SingularHomology ℚ X 3) = 1 := e.finrank_eq.trans (finrank_self ℚ)
  have he := euler_of_bound (n := 2) (by omega) h
  have := he.finite 2
  have hz : partialEuler ℚ X 3 = 0 := he.zero_iff.mp hχ
  norm_num [partialEuler, Finset.sum_range_succ, zero, first_rank, three] at hz
  exact finrank_zero_iff.mp (by omega)

assert_standard_axioms low_torsionFree
assert_standard_axioms euler_two
assert_standard_axioms three_second

end TopologyByExample.LocalModels.Fundamental
