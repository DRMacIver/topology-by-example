/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Orders

/-!
# Generation by the two pairs and obstruction to inversion

Short words detect the orientation of each generating pair using only
the order of a product. We use the tests in the permutation group itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

/-- The first pair generates the alternating group. -/
theorem first_generates {H : Subgroup (Perm (Fin 17))} (ha : a ∈ H) (hb : b ∈ H) :
    G ≤ H := by
  refine generates ?_ ?_
  · have h : b ^ 4 = next := by apply Equiv.ext; decide +kernel
    exact h ▸ H.pow_mem hb 4
  · have h : ((b ^ 4)⁻¹ * a) ^ 20 = turn 0 1 2 := by apply Equiv.ext; decide +kernel
    exact h ▸ H.pow_mem (H.mul_mem (H.inv_mem (H.pow_mem hb 4)) ha) 20

/-- The second pair also generates the alternating group. -/
theorem second_generates {H : Subgroup (Perm (Fin 17))} (hc : c ∈ H) (hd : d ∈ H) :
    G ≤ H := by
  refine generates ?_ ?_
  · have h : (c * d * c * d * c⁻¹ * d) ^ 5 = next := by apply Equiv.ext; decide +kernel
    rw [← h]
    apply H.pow_mem
    repeat' first | assumption | apply H.mul_mem | apply H.inv_mem
  · have h : (d * c * d * c⁻¹) ^ 13 = turn 0 1 2 := by apply Equiv.ext; decide +kernel
    rw [← h]
    apply H.pow_mem
    repeat' first | assumption | apply H.mul_mem | apply H.inv_mem

variable {E : Type*} [Group E]

/-- The relator distinguishing the first pair from the reversed pair. -/
theorem first_test : (a * b * a * b * b * a * b⁻¹) ^ 39 = 1 := by
  apply Equiv.ext
  decide +kernel

/-- Inverting the second generator breaks the relator. -/
theorem first_reversed : (a * b⁻¹ * a * b⁻¹ * b⁻¹ * a * (b⁻¹)⁻¹) ^ 39 ≠ 1 := by
  intro he
  exact (by decide +kernel : ((a * b⁻¹ * a * b⁻¹ * b⁻¹ * a * (b⁻¹)⁻¹) ^ 39) 0 ≠ 0)
    (by rw [he]; rfl)

/-- The analogous test for the second pair. -/
theorem second_test : (c * d * c⁻¹ * d * d) ^ 15 = 1 := by
  apply Equiv.ext
  decide +kernel

/-- Simultaneous inversion of both generators breaks the second test. -/
theorem second_reversed : (c⁻¹ * d⁻¹ * (c⁻¹)⁻¹ * d⁻¹ * d⁻¹) ^ 15 ≠ 1 := by
  intro he
  exact (by decide +kernel : ((c⁻¹ * d⁻¹ * (c⁻¹)⁻¹ * d⁻¹ * d⁻¹) ^ 15) 1 ≠ 1)
    (by rw [he]; rfl)

/-- Inverting just the first generator changes the order of the product. -/
theorem mixed_first : (c⁻¹ * d) ^ 13 ≠ 1 := by
  intro he
  exact (by decide +kernel : ((c⁻¹ * d) ^ 13) 0 ≠ 0) (by rw [he]; rfl)

/-- Inverting just the second generator changes the order of the product. -/
theorem mixed_second : (c * d⁻¹) ^ 13 ≠ 1 := by
  intro he
  exact (by decide +kernel : ((c * d⁻¹) ^ 13) 0 ≠ 0) (by rw [he]; rfl)

end Letters

end TopologyByExample.TriangleGroups
