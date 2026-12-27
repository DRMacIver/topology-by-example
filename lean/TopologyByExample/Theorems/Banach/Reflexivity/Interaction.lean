/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Stable
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Linarith

/-!
# Stability in terms of the interaction of two vectors

Subtracting the squared norms of the two vectors leaves a term bounded
by twice the product of their norms. Its iterated ultralimits commute
exactly when those of the squared norm of the sum do.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Banach.HasStableNorm

universe u

variable {E I J : Type u} [NormedAddCommGroup E]

/-- The contribution involving both vectors in the squared norm of a sum. -/
noncomputable def interaction (x y : E) : ℝ := ‖x + y‖ ^ 2 - (‖x‖ ^ 2 + ‖y‖ ^ 2)

/-- Symmetry of the interaction. -/
theorem interaction_comm (x y : E) : interaction x y = interaction y x := by
  simp only [interaction, add_comm]

/-- Product majorant from the two triangle inequalities. -/
theorem abs_interaction_le (x y : E) : |interaction x y| ≤ 2 * ‖x‖ * ‖y‖ := by
  have hlo := abs_norm_sub_norm_le x (-y)
  rw [norm_neg, sub_neg_eq_add] at hlo
  have hhi := pow_le_pow_left₀ (norm_nonneg _) (norm_add_le x y) 2
  have hs := pow_le_pow_left₀ (abs_nonneg _) hlo 2
  rw [sq_abs] at hs
  unfold interaction
  exact abs_le.mpr ⟨by linarith, by linarith⟩

variable {x : I → E} {y : J → E} {C D : ℝ}

private theorem tendsto_sq (p : Ultrafilter I) (hx : ∀ i, ‖x i‖ ≤ C) :
    Tendsto (fun i ↦ ‖x i‖ ^ 2) p (𝓝 (limUnder p fun i ↦ ‖x i‖ ^ 2)) := by
  refine tendsto_ultralimit_of_abs_le p (C := C ^ 2) fun i ↦ ?_
  rw [abs_of_nonneg (sq_nonneg _)]
  exact pow_le_pow_left₀ (norm_nonneg _) (hx i) 2

private theorem iterated_interaction (p : Ultrafilter I) (q : Ultrafilter J)
    (hx : ∀ i, ‖x i‖ ≤ C) (hy : ∀ j, ‖y j‖ ≤ D) :
    limUnder p (fun i ↦ limUnder q fun j ↦ interaction (x i) (y j)) =
      limUnder p (fun i ↦ limUnder q fun j ↦ ‖x i + y j‖ ^ 2) -
        (limUnder p (fun i ↦ ‖x i‖ ^ 2) + limUnder q (fun j ↦ ‖y j‖ ^ 2)) := by
  have ht (i : I) := ((tendsto_sq_add q (x i) hy).sub
    ((tendsto_sq q hy).const_add (‖x i‖ ^ 2))).limUnder_eq
  simp only [interaction, ht]
  exact ((tendsto_iterated p q hx hy).sub ((tendsto_sq p hx).add_const _)).limUnder_eq

/-- Stability can be tested on the interaction term alone. -/
theorem iff_interaction :
    HasStableNorm E ↔
    ∀ ⦃I J : Type u⦄ (p : Ultrafilter I) (q : Ultrafilter J)
      (x : I → E) (y : J → E) ⦃C D : ℝ⦄,
      (∀ i, ‖x i‖ ≤ C) → (∀ j, ‖y j‖ ≤ D) →
      limUnder p (fun i ↦ limUnder q fun j ↦ interaction (x i) (y j)) =
        limUnder q (fun j ↦ limUnder p fun i ↦ interaction (y j) (x i)) := by
  unfold HasStableNorm
  repeat' refine forall_congr' fun _ ↦ ?_
  rename_i I J p q x y C D hx hy
  rw [iterated_interaction p q hx hy, iterated_interaction q p hy hx,
    add_comm (limUnder q (fun j ↦ ‖y j‖ ^ 2)), sub_left_inj]
  simp only [add_comm]

end TopologyByExample.Banach.HasStableNorm
