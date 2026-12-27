/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Products

/-!
# Cubes and squares of sequence spaces

For an infinite index set, finite Cartesian powers, squares of mixed
exponents and many iterated sums collapse to the original space.
The iterated sums may have an outer index of any nonzero countable
cardinality, or the same index set as the inner sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp ZeroAtInfty ENNReal Cardinal

namespace TopologyByExample.Banach

open BanachCK Cardinal

universe u v

variable {ι : Type u} {κ : Type v} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {p q r : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] [Fact (1 ≤ r)]
  (hp : p ≠ ∞) (hq : q ≠ ∞) (hr : r ≠ ∞)

/-- Change both the index and the exponent of an ℓᵖ sum. -/
def lpReindexHomeomorph (e : ι ≃ κ) : ℓ^p(ι, V) ≃ₜ ℓ^q(κ, V) := by
  letI : TopologicalSpace ι := ⊥
  letI : TopologicalSpace κ := ⊥
  haveI := discreteTopology_bot ι
  haveI := discreteTopology_bot κ
  exact ((lpC0 hp).trans (C0.reindex (𝕜 := ℝ) (E := V) e).toHomeomorph).trans
    (lpC0 hq).symm

/-- Changing the order of summation, even for unequal finite exponents. -/
def lpComm : ℓ^p(ι, ℓ^q(κ, V)) ≃ₜ ℓ^q(κ, ℓ^p(ι, V)) :=
  ((iteratedLp hp hq hp).trans (lpReindexHomeomorph hp hq (Equiv.prodComm _ _))).trans
    (iteratedLp hq hp hq).symm

variable [Infinite ι]

/-- Any positive countable number of copies of an infinite index set
can be put in bijection with it. -/
theorem nonempty_prod_equiv_of_countable [Countable κ] [Nonempty κ] :
    Nonempty (κ × ι ≃ ι) := by
  rw [← lift_mk_eq', mk_prod, lift_mul, lift_lift, lift_lift, lift_umax.{u, v}]
  have hι : ℵ₀ ≤ lift.{v} #ι := aleph0_le_lift.mpr (aleph0_le_mk ι)
  exact mul_eq_right hι ((lift_le.mpr mk_le_aleph0).trans (lift_aleph0.trans_le hι))
    (by simp)

/-- Every nonempty finite power of a c₀ sum over an infinite set
is homeomorphic to the sum itself. -/
def c0Cube [TopologicalSpace ι] [DiscreteTopology ι] [Finite κ] [Nonempty κ] :
    (κ → C₀(ι, V)) ≃ₜ C₀(ι, V) := by
  letI : TopologicalSpace κ := ⊥
  haveI := discreteTopology_bot κ
  let e : κ × ι ≃ ι := Classical.choice nonempty_prod_equiv_of_countable
  exact c0Power.trans (C0.reindex (𝕜 := ℝ) (E := V) e).toHomeomorph

/-- Every nonempty finite power of an ℓᵖ sum over an infinite set is
homeomorphic to the sum itself. -/
def lpCube [Finite κ] [Nonempty κ] : (κ → ℓ^p(ι, V)) ≃ₜ ℓ^p(ι, V) :=
  (lpPower hp hp).trans
    (lpReindexHomeomorph hp hp (Classical.choice nonempty_prod_equiv_of_countable))

/-- A product of two infinite-index sums, even with different finite
exponents, is homeomorphic to a single sum over the same index. -/
def lpMixedSquare : (ℓ^p(ι, V) × ℓ^q(ι, V)) ≃ₜ ℓ^r(ι, V) :=
  (lpProd hp hq hr).trans
    (lpReindexHomeomorph hr hr (Cardinal.eq.mp (add_eq_self (aleph0_le_mk ι))).some)

/-- In particular, every infinite-index ℓᵖ sum is homeomorphic to its square. -/
def lpSquare : (ℓ^p(ι, V) × ℓ^p(ι, V)) ≃ₜ ℓ^p(ι, V) := lpMixedSquare hp hp hp

/-- Collapse an iterated sum over the same infinite index set. -/
def lpSelf : ℓ^p(ι, ℓ^q(ι, V)) ≃ₜ ℓ^r(ι, V) :=
  (iteratedLp hp hq hr).trans
    (lpReindexHomeomorph hr hr (Cardinal.eq.mp (mul_eq_self (aleph0_le_mk ι))).some)

/-- Collapse a normed sum of a nonzero countable number of copies. -/
def lpCountable [Countable κ] [Nonempty κ] : ℓ^p(κ, ℓ^q(ι, V)) ≃ₜ ℓ^r(ι, V) :=
  (iteratedLp hp hq hr).trans
    (lpReindexHomeomorph hr hr (Classical.choice nonempty_prod_equiv_of_countable))

end TopologyByExample.Banach
