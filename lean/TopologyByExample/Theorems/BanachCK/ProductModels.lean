/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ProductMiljutin
public import TopologyByExample.Theorems.Banach.Sequence.Homogeneity

/-!
# Homogeneous ℓᵖ models for products with compact metrizable factors

Radially normalizing the linear isomorphisms onto c₀ sums and applying
the homogeneous c₀ to ℓᵖ homeomorphism yields models for every finite
exponent p ≥ 1. The second factor can be any compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace
open scoped ENNReal lp ZeroAtInfty

namespace TopologyByExample.BanachCK

open Banach

variable {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)
  (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K : Type*} [TopologicalSpace K] [CompactSpace K] (X : Type*) [TopologicalSpace X]

include hp

/-- Continuous functions on an uncountable compact metrizable space are
homogeneously homeomorphic to each finite-exponent ℓᵖ sum of copies. -/
theorem exists_selfLp_nat_of_uncountable [MetrizableSpace K] (hK : ¬ Countable K) :
    ∃ e : C(K, E) ≃ₜ ℓ^p(ℕ, C(K, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  obtain ⟨a⟩ := nonempty_vector_equiv_selfC0_of_uncountable E hK
  exact ⟨lpOfC0Equiv hp a, lpOfC0Equiv_smul hp a, norm_lpOfC0Equiv hp a⟩

/-- Homogeneous absorption of an ℓᵖ sum after taking an arbitrary product. -/
theorem exists_c0_prod_selfLp_of_uncountable [MetrizableSpace K] (hK : ¬ Countable K) :
    ∃ e : C₀(K × X, E) ≃ₜ ℓ^p(ℕ, C₀(K × X, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  obtain ⟨a⟩ := nonempty_vector_c0_prod_equiv_selfC0_of_uncountable E X hK
  exact ⟨lpOfC0Equiv hp a, lpOfC0Equiv_smul hp a, norm_lpOfC0Equiv hp a⟩

/-- Compact-product form of homogeneous ℓᵖ absorption. -/
theorem exists_prod_selfLp_of_uncountable [CompactSpace X] [MetrizableSpace K]
    (hK : ¬ Countable K) :
    ∃ e : C(K × X, E) ≃ₜ ℓ^p(ℕ, C(K × X, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  obtain ⟨a⟩ := nonempty_vector_prod_equiv_selfC0_of_uncountable E X hK
  exact ⟨lpOfC0Equiv hp a, lpOfC0Equiv_smul hp a, norm_lpOfC0Equiv hp a⟩

variable (K) [T2Space K] [FiniteCantorBendixsonRankSpace K] [Countable K] [Infinite K]

/-- An ℓᵖ sum of C₀ functions on the second factor when the first is
countably infinite of finite rank. -/
theorem exists_c0_prod_lp_of_finiteRank :
    ∃ e : C₀(K × X, E) ≃ₜ ℓ^p(ℕ, C₀(X, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  obtain ⟨a⟩ := nonempty_vector_c0_prod_equiv_c0_of_finiteRank E K X
  exact ⟨lpOfC0Equiv hp a, lpOfC0Equiv_smul hp a, norm_lpOfC0Equiv hp a⟩

/-- Compact-product form of the finite-rank ℓᵖ model. -/
theorem exists_prod_lp_of_finiteRank [CompactSpace X] :
    ∃ e : C(K × X, E) ≃ₜ ℓ^p(ℕ, C(X, E)), (∀ (r : ℝ) f, e (r • f) = r • e f) ∧
      ∀ f, ‖e f‖ = ‖f‖ := by
  obtain ⟨a⟩ := nonempty_vector_prod_equiv_c0_of_finiteRank E K X
  exact ⟨lpOfC0Equiv hp a, lpOfC0Equiv_smul hp a, norm_lpOfC0Equiv hp a⟩

end TopologyByExample.BanachCK
