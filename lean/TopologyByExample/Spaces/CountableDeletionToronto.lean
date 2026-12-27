/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionTorontoLocal
public import TopologyByExample.Cardinals.CountableExtent
import Mathlib.Tactic.TypeStar

/-!
# The Toronto space with countable deletions

The deletion bound is countable, giving local Lindelöfness and countable
extent alongside uncountable cellularity in every neighbourhood of the pivot.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

open Cardinals

/-- Use countable deletions on the initial ordinal of cardinality aleph two. -/
abbrev First := Space ℵ₀

private theorem bound_zero : bound ℵ₀ = ℵ₀ := max_self _

private theorem width_zero : width ℵ₀ = ℵ₁ := by
  rw [width, bound_zero, succ_aleph0]

private theorem step_zero : Order.succ (width ℵ₀) = aleph 2 := by
  rw [width_zero, succ_aleph, one_add_one_eq_two]

theorem first_size : #First = aleph 2 := (size _).trans step_zero

/-- The power of the continuum is at least the successor of the first uncountable cardinal. -/
theorem first_size_le_power : #First ≤ 2 ^ 𝔠 := by
  rw [first_size, ← one_add_one_eq_two, ← succ_aleph, Order.succ_le_iff]
  exact aleph_one_le_continuum.trans_lt (cantor _)

theorem first_extent : extent First = ℵ₀ := (extent_eq _).trans bound_zero

theorem first_cellularity : cellularity First = ℵ₁ := (cellularity_eq _).trans width_zero

theorem first_density : density First = ℵ₁ := (density_eq _).trans width_zero

theorem first_hd : hereditaryDensity First = ℵ₁ := (hd_eq _).trans width_zero

theorem first_spread : spread First = ℵ₁ := (spread_eq _).trans width_zero

theorem first_lindelof : lindelofDegree First = aleph 2 := (lindelof_eq _).trans step_zero

theorem first_hl : hereditaryLindelof First = aleph 2 := (hl_eq _).trans step_zero

theorem first_network : networkWeight First = aleph 2 := (network_eq _).trans step_zero

theorem first_countable_extent : ∀ s : Set First, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  extent_eq_aleph0_iff.mp first_extent

theorem first_local : LocallyLindelofSpace First := (local_iff _).mpr bound_zero.le

theorem first_images : FunctionallyCountable First :=
  (functionally_countable_iff _).mpr bound_zero.le

end

end TopologyByExample.DeletionToronto
