/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Pieces
public import TopologyByExample.Theorems.PL.Motion.Flow

/-!
# Reparametrizing chains in an arbitrary order

Replacing the cumulative masses along a chain by their images under
an increasing map changes neither the support nor its order. The formula
agrees with the finite reparametrization on every finite suborder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.OrderSpace

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]

open Classical in
/-- Mass strictly below a given label. This is a finite sum even when
the lower interval is infinite. -/
def belowMass (x : OrderSpace P) (i : P) : ℝ :=
  ∑ j ∈ x.support.filter (· < i), x.weight j

/-- Increment of the new cumulative mass at a label. -/
def stepWeight (f : ℝ → ℝ) (x : OrderSpace P) (i : P) : ℝ :=
  f (belowMass x i + x.weight i) - f (belowMass x i)

variable [Fintype Q] (e : Q ↪o P)

/-- The cumulative mass is unchanged on passing to a larger poset. -/
theorem belowMass_place (x : McCord.Realization Q) (i : Q) :
    belowMass (place e x) (e i) = prior x.weight i := by
  classical
  let y := (finiteHomeomorph Q).symm x
  have he : (place e x).support = y.support.map e.toEmbedding := support_map e y
  rw [belowMass, he, Finset.sum_filter, Finset.sum_map]
  simp only [RelEmbedding.coe_toEmbedding, OrderEmbedding.lt_iff_lt, place_weight]
  rw [prior, lower, Finset.sum_filter]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have hz : x.weight j = 0 := by
    simpa only [WeakRealization.mem_support, finiteHomeomorph_symm_weight,
      not_not, y] using hj
  simp [hz]

variable (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1)

theorem stepWeight_place (x : McCord.Realization Q) (i : P) :
    stepWeight f (place e x) i = (place e (reparametrize f h₀ h₁ x)).weight i := by
  by_cases hi : i ∈ range e
  · obtain ⟨j, rfl⟩ := hi
    rw [stepWeight, belowMass_place, place_weight, place_weight, reparametrize_weight, increment]
  rw [stepWeight, place_weight_off _ _ hi, place_weight_off _ _ hi, add_zero, sub_self]

include h₀ h₁ in
/-- The new weights belong to the order complex. -/
theorem exists_reparametrization (x : OrderSpace P) :
    ∃ y : OrderSpace P, y.weight = stepWeight f x := by
  obtain ⟨u, h⟩ := exists_place x
  exact ⟨place (suborder x.support) (reparametrize f h₀ h₁ u), funext fun i ↦ by
    rw [← stepWeight_place, h]⟩

end TopologyByExample.PL.OrderSpace
