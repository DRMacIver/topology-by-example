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
# The Toronto space with up to aleph one deletions

Uncountably many isolated points can now form a closed subset in
each neighbourhood of the first nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

open Cardinals

/-- Use deletions of size at most aleph one on the initial ordinal of size aleph three. -/
abbrev Second := Space ℵ₁

private theorem bound_one : bound ℵ₁ = ℵ₁ := max_eq_right aleph0_lt_aleph_one.le

private theorem width_one : width ℵ₁ = aleph 2 := by
  rw [width, bound_one, succ_aleph, one_add_one_eq_two]

private theorem large_one : ¬ bound ℵ₁ ≤ ℵ₀ := by
  rw [bound_one]
  exact aleph0_lt_aleph_one.not_ge

theorem second_size : #Second = aleph 3 := by
  rw [size, width_one, succ_aleph]
  rfl

theorem second_extent : extent Second = ℵ₁ := (extent_eq _).trans bound_one

theorem second_cellularity : cellularity Second = aleph 2 := (cellularity_eq _).trans width_one

theorem second_density : density Second = aleph 2 := (density_eq _).trans width_one

theorem second_hd : hereditaryDensity Second = aleph 2 := (hd_eq _).trans width_one

theorem second_spread : spread Second = aleph 2 := (spread_eq _).trans width_one

theorem second_lindelof : lindelofDegree Second = #Second := (lindelof_eq _).trans (size _).symm

theorem second_hl : hereditaryLindelof Second = #Second := (hl_eq _).trans (size _).symm

theorem second_network : networkWeight Second = #Second := (network_eq _).trans (size _).symm

theorem second_countable_extent : ¬ ∀ s : Set Second, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rw [← extent_eq_aleph0_iff, second_extent]
  exact aleph0_lt_aleph_one.ne'

theorem second_local : ¬ LocallyLindelofSpace Second := mt (local_iff _).mp large_one

theorem second_images : ¬ FunctionallyCountable Second :=
  mt (functionally_countable_iff _).mp large_one

end

end TopologyByExample.DeletionToronto
