/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Radial
public import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Sequence space models of spaces of continuous functions

The linear c₀ decompositions of `C(K)` give norm-preserving homeomorphisms
onto ℓᵖ sums, for each finite exponent. On a product with a convergent
sequence the distinguished coordinate detects vanishing on the limit
slice, and the other coordinates detect equality with that slice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace
open scoped lp ZeroAtInfty ENNReal OnePoint

namespace TopologyByExample.Banach

open BanachCK

variable {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤)
  (K : Type*) [TopologicalSpace K] [CompactSpace K]

section Product

variable [LocallyCompactSpace K]

/-- A norm-preserving homeomorphism from the continuous functions on
the product with a convergent sequence to an ℓᵖ sum. -/
def onePointProdLp : C(OnePoint ℕ × K, ℝ) ≃ₜ ℓ^p(ℕ, C(K, ℝ)) :=
  lpOfC0Equiv hp (onePointProdEquivC0 K)

variable {K}

@[simp]
theorem norm_onePointProdLp (f : C(OnePoint ℕ × K, ℝ)) :
    ‖onePointProdLp hp K f‖ = ‖f‖ := norm_lpOfC0Equiv hp _ _

/-- The initial coordinate detects vanishing on the limit slice. -/
theorem onePointProdLp_zero_iff (f : C(OnePoint ℕ × K, ℝ)) :
    onePointProdLp hp K f 0 = 0 ↔ f.curry ∞ = 0 :=
  lpOfC0Equiv_apply_eq_zero_iff hp (onePointProdEquivC0 K) f 0

/-- The remaining coordinates detect equality with the limit slice. -/
theorem onePointProdLp_succ_iff (f : C(OnePoint ℕ × K, ℝ)) (n : ℕ) :
    onePointProdLp hp K f (n + 1) = 0 ↔ f.curry (n : OnePoint ℕ) = f.curry ∞ := by
  rw [onePointProdLp, lpOfC0Equiv_apply_eq_zero_iff]
  exact sub_eq_zero

end Product

/-- A compact metrizable space of finite Cantor–Bendixson rank gives
a norm-preserving ℓᵖ model indexed by its points with the discrete topology. -/
def continuousMapLpOfFiniteRank [MetrizableSpace K] [FiniteCantorBendixsonRankSpace K] :
    C(K, ℝ) ≃ₜ ℓ^p(WithDiscreteTopology K, ℝ) :=
  lpOfC0Equiv hp (nonempty_equiv_c0_of_finiteRank K).some

@[simp]
theorem norm_continuousMapLpOfFiniteRank [MetrizableSpace K]
    [FiniteCantorBendixsonRankSpace K] (f : C(K, ℝ)) :
    ‖continuousMapLpOfFiniteRank hp K f‖ = ‖f‖ := norm_lpOfC0Equiv hp _ _

section Countable

variable [T2Space K] [Countable K] [Infinite K] [FiniteCantorBendixsonRankSpace K]

/-- In the countably infinite finite-rank case the model is classical ℓᵖ. -/
def continuousMapLpOfCountableFiniteRank : C(K, ℝ) ≃ₜ ℓ^p(ℕ, ℝ) :=
  lpOfC0Equiv hp (nonempty_equiv_c0_nat_of_finiteRank K).some

@[simp]
theorem norm_continuousMapLpOfCountableFiniteRank (f : C(K, ℝ)) :
    ‖continuousMapLpOfCountableFiniteRank hp K f‖ = ‖f‖ := norm_lpOfC0Equiv hp _ _

/-- The continuous functions on a countably infinite compact Hausdorff space
of finite rank are homeomorphic to their own ℓᵖ sum. -/
def continuousMapSelfLpOfCountableFiniteRank : C(K, ℝ) ≃ₜ ℓ^p(ℕ, C(K, ℝ)) :=
  lpOfC0Equiv hp (nonempty_equiv_selfC0_of_countable_finiteRank K).some

@[simp]
theorem norm_continuousMapSelfLpOfCountableFiniteRank (f : C(K, ℝ)) :
    ‖continuousMapSelfLpOfCountableFiniteRank hp K f‖ = ‖f‖ := norm_lpOfC0Equiv hp _ _

end Countable

variable {K} [MetrizableSpace K] {L : Type*} [TopologicalSpace L] [CompactSpace L]
  [MetrizableSpace L]

/-- For uncountable compact metrizable `K` and `L`, the real continuous
functions on `K` are homeomorphic to the countable ℓᵖ sum of those on `L`. -/
def continuousMapLpOfUncountable (hK : ¬ Countable K) (hL : ¬ Countable L) :
    C(K, ℝ) ≃ₜ ℓ^p(ℕ, C(L, ℝ)) :=
  lpOfC0Equiv hp ((nonempty_continuousLinearEquiv_cc_of_uncountable hK hL).some.trans
    (nonempty_equiv_selfC0_of_uncountable hL).some)

@[simp]
theorem norm_continuousMapLpOfUncountable (hK : ¬ Countable K) (hL : ¬ Countable L)
    (f : C(K, ℝ)) : ‖continuousMapLpOfUncountable hp hK hL f‖ = ‖f‖ :=
  norm_lpOfC0Equiv hp _ _

end TopologyByExample.Banach
