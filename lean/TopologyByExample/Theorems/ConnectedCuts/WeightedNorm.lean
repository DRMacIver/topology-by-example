/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Moments
public import TopologyByExample.Theorems.ConnectedCuts.IndependentNorms

/-!
# Multiplying by one coordinate

A linear form vanishing on a subspace is constant on each coset, so
multiplying by that form preserves the zero norm. Resolve a coordinate
into terms from the chosen projections and a remainder vanishing on
all of their subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- Coordinate projection as a linear functional. -/
def coord (a : ℕ) : V →ₗ[Scalar] Scalar := Finsupp.lapply a

/-- Weight the binary function by a linear functional. -/
def weight (f : Full) : (V →ₗ[Scalar] Scalar) →+ Full where
  toFun r x := f x * r x
  map_zero' := funext fun _ ↦ mul_zero _
  map_add' := fun _ _ ↦ funext fun _ ↦ mul_add _ _ _

theorem weighted_norm {f : Full} {W : Window} {r : V →ₗ[Scalar] Scalar}
    (hf : W.norm f = 0) (hr : ∀ x ∈ W.val, r x = 0) : W.norm (weight f r) = 0 := by
  funext a
  have he : W.norm (weight f r) a = W.norm f a * r a := by
    rw [Window.norm_apply, Window.norm_apply, Finset.sum_mul]
    refine Finset.sum_congr rfl fun w hw ↦ ?_
    change f (a + w) * r (a + w) = _
    rw [map_add, hr w (W.property.mem_toFinset.mp hw), add_zero]
  rw [he, hf, Pi.zero_apply, zero_mul]

theorem sumOn_insert {s : Finset ℕ} {a : ℕ} (ha : a ∉ s) (U : Window) (f : Full) :
    sumOn U (insert a s) f = sumOn U s (weight f (coord a)) := by
  rw [sumOn_apply, sumOn_apply]
  refine Finset.sum_congr rfl fun x _ ↦ ?_
  rw [mono_insert ha, ← mul_assoc]
  rfl

variable {s : Finset ℕ} {W : ℕ → Window} {p : ℕ → V →ₗ[Scalar] V}

theorem projected_zero (hp : Splits s W p) {i : ℕ} (hi : i ∈ s)
    {j : ℕ} (hj : j ∈ s.erase i) (a : ℕ) (x : V) (hx : x ∈ (W j).val) :
    ((coord a).comp (p i)) x = 0 := by
  obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hj
  rw [LinearMap.comp_apply, hp j hm x hx i hi, ite_eq_right hne.symm, map_zero]

theorem remainder_zero (hp : Splits s W p) (a : ℕ)
    {j : ℕ} (hj : j ∈ s) (x : V) (hx : x ∈ (W j).val) :
    (coord a - ∑ i ∈ s, (coord a).comp (p i)) x = 0 := by
  rw [LinearMap.sub_apply, LinearMap.sum_apply, Finset.sum_eq_single_of_mem j hj]
  · rw [LinearMap.comp_apply, hp j hj x hx j hj, ite_eq_left (rfl : j = j), sub_self]
  · intro i hi hne
    rw [LinearMap.comp_apply, hp j hj x hx i hi, ite_eq_right hne, map_zero]

end Moment

end TopologyByExample.ConnectedCuts.Boolean
