/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Separable
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Finite sums in arbitrary exponents

On a finite family of normed spaces the ℓᵖ topology is the product
topology, including at infinity. No restriction on the dimension or
completeness of the coefficient spaces is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open scoped ENNReal lp

universe u v w z

open Module

/-- The coordinate map from a finite sum to the Cartesian product. -/
def finiteLpEquiv {I : Type*} [Finite I] (Y : I → Type*) [∀ i, NormedAddCommGroup (Y i)]
    [∀ i, NormedSpace ℝ (Y i)] (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    lp Y p ≃L[ℝ] (∀ i, Y i) where
  toFun x := x
  invFun f := ⟨f, Memℓp.all f⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  continuous_toFun := lp.uniformContinuous_coe.continuous
  continuous_invFun := by
    classical
    let := Fintype.ofFinite I
    let g (f : ∀ i, Y i) := ∑ i, lp.single (E := Y) p i (f i)
    have h : Continuous g := continuous_finsetSum _ fun i _ ↦
      (lp.isometry_single (E := Y) (p := p) i).continuous.comp (continuous_apply i)
    apply h.congr
    intro f
    ext i
    change g f i = f i
    simp only [g, lp.coeFn_sum, Finset.sum_apply, lp.single_apply, Finset.sum_pi_single]
    simp

variable (I : Type u) (p : ℝ≥0∞) [Fact (1 ≤ p)]

/-- Finite dimensionality of a real scalar sum is decided by the index. -/
theorem finiteDimensional_real_lp_iff : FiniteDimensional ℝ ℓ^p(I, ℝ) ↔ Finite I := by
  refine ⟨fun h ↦ not_infinite_iff_finite.mp fun _ ↦ infiniteDimensional_lp h, fun _ ↦ ?_⟩
  let e := finiteLpEquiv (fun _ : I ↦ ℝ) p
  exact FiniteDimensional.of_injective e.toLinearMap e.injective

/-- The real finrank counts the coordinates, with both sides zero for
an infinite index. -/
theorem finrank_real_lp : finrank ℝ ℓ^p(I, ℝ) = Nat.card I := by
  cases finite_or_infinite I
  · let e := finiteLpEquiv (fun _ : I ↦ ℝ) p
    let := Fintype.ofFinite I
    rw [e.toLinearEquiv.finrank_eq, finrank_pi, Nat.card_eq_fintype_card]
  rw [finrank_of_not_finite infiniteDimensional_lp, Nat.card_eq_zero_of_infinite]

end TopologyByExample.Banach
